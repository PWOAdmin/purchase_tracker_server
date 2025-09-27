package body Commodity Is

procedure Set_Name (Self: out Commodity_Type'Class; Name: String) is
begin
   Self.Name:=Ada.Strings.Unbounded.To_Unbounded_String(Name);

end Set_Name;

procedure Set_Id (Self: out Commodity_Type'Class; Id: Integer)
is
begin
Self.Id:=Id;
end Set_Id;

function Get_Name (Self: Commodity_Type'Class) return String 
is
begin
return To_String (Self.Name);
end Get_Name;

function Get_Id (Self: Commodity_Type'class) return Integer
is
begin
return Self.Id;
end Get_Id;


end Commodity;