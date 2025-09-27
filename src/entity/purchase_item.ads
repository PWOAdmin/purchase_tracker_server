with Ada.Containers.Indefinite_Holders;

package Purchase_Item is


  type Purchase_Item_Type is interface;
  package Holders is new Ada.Containers.Indefinite_Holders( Purchase_Item_Type'Class);
  -- Public methods:
  function Get_Name (Self :Purchase_Item_Type'class) return string is abstract;

end Purchase_Item;