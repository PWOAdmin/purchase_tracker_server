with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;

package Service is

   type Service_Type is abstract tagged record
      Name : Unbounded_String;
   end record;

end Service;
