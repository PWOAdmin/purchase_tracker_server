with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with GNATCOLL.SQL.Exec;
with GNATCOLL.SQL.Sessions;
with GNATCOLL.SQL.Postgres;
package database_config is



   type Db_Parameters is private;

   function Get_Connection return Gnatcoll.SQL.Exec.Database_Connection;
   procedure Session_Init (Parameters_File: String);
private

   procedure Read_Parameters (params : in out Db_Parameters; Parameters_File: String);
   procedure Set_User_Name (Params : out Db_Parameters; User_Name : in String);
   procedure Set_Port (Params : out Db_Parameters; Port : in Integer);
   procedure Set_Host (Params : out Db_Parameters; Host : in String);
   procedure Set_Database (Params : out Db_Parameters; Database : in String);
   procedure Set_Password (Params : out Db_Parameters; Password : in String);

   function Get_Host (params : Db_Parameters) return String;
   function Get_User (params : Db_Parameters) return String;
   function Get_Database (params : Db_Parameters) return String;
   function get_password (params : Db_Parameters) return String;
   function Get_Port (params : Db_Parameters) return Integer;
   type Db_Parameters is record
      Host     : Unbounded_String;
      Port     : Integer;
      User     : Unbounded_String;
      Password : Unbounded_String;
      Database : Unbounded_String;
   end record;

end database_config;
