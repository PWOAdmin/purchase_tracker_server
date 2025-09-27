package body currency is

function Make (Code : String; Minor : Minor_Digits := 2) return Currency_Type
is
Result: Currency_Type;
begin
Result.Code:=Code;
Result.Minor_Units:= Minor;

return Result;
end Make;
end currency;