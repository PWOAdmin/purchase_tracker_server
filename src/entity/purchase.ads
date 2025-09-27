With Purchase_Item;
package Purchase is 

type Purchase_Type is tagged private;


private type Purchase_Type is tagged record
Item: Purchase_Item.Holders.Holder;
end record;

end Purchase;