with AUnit;
with AUnit.Simple_Test_Cases;

package company_repository_test is
   type Example_Test is new AUnit.Simple_Test_Cases.Test_Case with null record;

   function Name (T : Example_Test) return AUnit.Message_String;
   procedure Run_Test (T : in out Example_Test);

private
   -- private helpers (процедуры/функции для шага Arrange/Act/Assert)

end company_repository_test;