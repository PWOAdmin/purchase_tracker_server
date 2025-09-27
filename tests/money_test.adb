with AUnit;
with AUnit.Simple_Test_Cases;
with currency;
with Money;
use Money;
with Ada.Text_IO; use Ada.Text_IO;
with AUnit.Assertions;     use AUnit.Assertions;
package body money_test is

   function Name (T : Money_Comparison_Test) return AUnit.Message_String is
begin
return AUnit.Format ("User JSON: Read User From JSON text");
end Name;
   procedure Run_Test (T : in out Money_Comparison_Test) is
begin
Money_Comparison;
end Run_Test;

procedure Money_Comparison is
M: Money.Money;
M2:Money.Money;
M3: Money.Money;
M4: Money.Money;
begin
M.Currency:=Currency.Make ("RSD");
M.Amount:=120.4;
M2.Currency:=Currency.Make ("RSD");
M2.Amount:=120.5;
M3:= M2+M;
M4.Currency:= Currency.Make("RSD");
M4.Amount:=240.9;

Assert (M2 /= M, "Money comparison");
Assert (M3 = M4, "Money Addition");

end Money_Comparison;
end money_test;