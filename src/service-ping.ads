with Service;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with AWS.Config;
with AWS.Response;
with AWS.Services.Dispatchers.URI;
with AWS.Status;
with Entity.Health_Message; use Entity;
package Service.Ping is
   use AWS;
   type Ping_Service is new Service.Service_Type with null record;

   procedure Create_Service (Web_Config : in Config.Object; Hdr : in out Services.Dispatchers.URI.Handler);

   type Ping_Dispatcher is new Services.Dispatchers.URI.Handler with private;
   overriding function Dispatch (Dispatcher : in Ping_Dispatcher; Request : in Status.Data) return Response.Data;

private

   type Ping_Dispatcher is new Services.Dispatchers.URI.Handler with null record;
end Service.Ping;
