with AWS.Config.Set;
with AWS.Services.Dispatchers.URI;
with AWS.Server;
With Service;
with database_config;
with Purchase;

procedure PTracker.Main is
   use AWS;
   use Service;
   Web_Server     : Server.HTTP;
   Web_Config     : Config.Object;
   Web_Dispatcher : Services.Dispatchers.URI.Handler;
    Parameters_File : constant String := "/home/sergei/ptracker.json";

begin
   database_config.Session_Init (Parameters_File);

   Config.Set.Server_Host (Web_Config, Host);
   Config.Set.Server_Port (Web_Config, Port);
   Config.Set.HTTP2_Activated (Web_Config, true);

   --  Start the server

   Server.Start (Web_Server, Web_Dispatcher, Web_Config);

   --  Wait for the Q key

   Server.Wait (Server.Q_Key_Pressed);

   --  Stop the server

   Server.Shutdown (Web_Server);

end PTracker.Main;
