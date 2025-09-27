with Ada.Strings.Unbounded;
Use Ada.Strings.Unbounded;
with Purchase_Item;
 with Ada.Containers.Indefinite_Holders;
 
package Commodity is
--pragma SPARK_Mode (On);
--
-- class Commodity
-- 

  type Commodity_Type is new Purchase_Item.Purchase_Item_Type with private;

  procedure Set_Name (Self: out Commodity_Type'Class; Name: String);
  procedure Set_Id (Self: out Commodity_Type'class; Id: Integer);
  function Get_Name (Self: Commodity_Type'Class) return String;
  function Get_Id (Self: Commodity_Type'class) return Integer;

private

  type Commodity_Type is new Purchase_Item.Purchase_Item_Type with record
    Id: Integer;
    Name: Unbounded_String;
  end record;


end Commodity;
