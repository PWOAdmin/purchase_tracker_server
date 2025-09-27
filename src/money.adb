package body Money is

function Same_Currency (L, R:Money) return Boolean
is
begin
return L.Currency = R.Currency;

end Same_Currency;

 function "+" (L, R : Money) return Money is
   begin
      if not Same_Currency (L, R) then
         raise Constraint_Error with "Currency mismatch";
      end if;
      return (Amount => L.Amount + R.Amount, Currency => L.Currency);
   end;

   function "-" (L, R : Money) return Money is
   begin
      if not Same_Currency (L, R) then
         raise Constraint_Error with "Currency mismatch";
      end if;
      return (Amount => L.Amount - R.Amount, Currency => L.Currency);
   end;

function "=" (L,R:Money) return Boolean 
is
begin
return L.Amount = R.Amount and L.Currency = R.Currency;
end;

end Money;