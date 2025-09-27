with Ada.Strings.Fixed;  use Ada.Strings.Fixed;

package Currency is
   subtype ISO_Code is String (1 .. 3);  -- 'USD', 'EUR', ...

   type Minor_Digits is range 0 .. 3;

   type Currency_Type is record
      Code         : ISO_Code;
      Minor_Units  : Minor_Digits; 
   end record;

   function Make (Code : String; Minor : Minor_Digits := 2) return Currency_Type;
end Currency;