with GNATCOLL.JSON;
with gnatcoll.SQL; use GNATCOLL;
with Ada.Text_IO;  use Ada.Text_IO;
package body database_config is
   DB_Descr  : GNATCOLL.SQL.Exec.Database_Description;
   Db_Config : Db_Parameters;
   procedure Session_Init (Parameters_File: String) is
   begin
      Read_Parameters (Db_Config, Parameters_File);
      DB_Descr :=
        GNATCOLL.SQL.Postgres.Setup
          (Database => Get_Database (Db_Config), User => Get_User (Db_Config), Password => get_password (Db_Config),
           Host     => Get_Host (Db_Config), Port => Get_Port (Db_Config));
      GNATCOLL.SQL.Sessions.Setup (Descr => DB_Descr, Max_Sessions => 10);
      Put_Line ("DB Connection initialized: Host: " & To_String (Db_Config.Host));
   end Session_Init;

   function Get_Connection return Gnatcoll.SQL.Exec.Database_Connection is

      Sess : SQL.Sessions.Session_Type := SQL.Sessions.Get_New_Session;

   begin
      return SQL.Sessions.DB (Sess);
   end Get_Connection;

   procedure Set_User_Name (Params : out Db_Parameters; User_Name : in String) is
   begin
      Params.User := To_Unbounded_String (User_Name);
   end Set_User_Name;

   procedure Set_Port (Params : out Db_Parameters; Port : in Integer) is
   begin
      Params.Port := Port;
   end Set_Port;

   procedure Set_Host (Params : out Db_Parameters; Host : in String) is
   begin
      Params.Host := To_Unbounded_String (Host);
   end Set_Host;

   procedure Set_Database (Params : out DB_Parameters; Database : in String) is
   begin
      Params.Database := To_Unbounded_String (Database);
   end Set_Database;

   procedure Set_Password (Params : out Db_Parameters; Password : in STRING) is
   begin
      Params.Password := To_Unbounded_String (Password);
   end Set_Password;

   function Get_Host (params : Db_Parameters) return String is
   begin
      return To_String (params.Host);
   end Get_Host;

   function Get_User (params : db_parameters) return String is
   begin
      return To_String (params.User);
   end Get_User;

   function Get_Database (params : Db_Parameters) return String is
   begin
      return To_String (params.Database);
   end Get_Database;

   function get_password (params : db_parameters) return String is
   begin
      return to_String (params.Password);
   end get_password;

   function Get_Port (params : db_parameters) return integer is
   begin
      return params.Port;
   end Get_Port;

   procedure Read_Parameters (params : in out Db_Parameters; Parameters_File: String) is
      use GNATCOLL.JSON;

      result : Read_Result := Read_File (Parameters_File);

   begin
      if not result.Success then
         raise Program_Error;
      end if;

      declare
         Value    : JSON_Value       := result.Value;
         Hostname : constant String  := Value.Get ("Hostname");
         User     : constant String  := Value.Get ("User");
         Password : constant String  := Value.get ("Password");
         Database : constant String  := Value.Get ("Database");
         Port     : constant integer := Value.Get ("Port");

      begin
         Set_User_Name (params, User);
         Set_Host (params, Hostname);
         Set_Database (params, Database);
         Set_Port (params, Port);
         Set_Password (params, Password);
      end;

   end Read_Parameters;

end database_config;
