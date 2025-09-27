with AUnit;
with AUnit.Simple_Test_Cases;

package money_test is
   type Money_Comparison_Test is new AUnit.Simple_Test_Cases.Test_Case with null record;

   function Name (T : Money_Comparison_Test) return AUnit.Message_String;
   procedure Run_Test (T : in out Money_Comparison_Test);

private
 
Procedure Money_Comparison;

end money_test;