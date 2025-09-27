with AUnit.Reporter.Text;
with AUnit.Run;
with Test_Lib; use Test_Lib;
use AUnit;
With Database_Config;
with Currency;
with Money;
procedure Test_Driver is
   procedure Runner is new AUnit.Run.Test_Runner (Suite);
   Reporter : AUnit.Reporter.Text.Text_Reporter;
    Parameters_File : constant String := "/home/sergei/dbparams.json";
    T:Currency.Currency_Type:=Currency.Make ("RSD", 2);
begin
Database_Config.Session_Init (Parameters_File);

   Runner (Reporter);
end Test_Driver;
