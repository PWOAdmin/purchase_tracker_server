with Service;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;
with AWS.Config;
with AWS.Response;
with AWS.Services.Dispatchers.URI;
with AWS.Status;
package Service.Company_Service is
   use AWS;

   type Company_Rest_Service is new Service.Service_Type with null record;

   procedure Create_Service (Web_Config : in Config.Object; Hdr : in out Services.Dispatchers.URI.Handler);

   type Create_Company_Dispatcher is new Services.Dispatchers.URI.Handler with private;
   overriding function Dispatch
     (Dispatcher : in Create_Company_Dispatcher; Request : in Status.Data) return Response.Data;

private

   type Create_Company_Dispatcher is new Services.Dispatchers.URI.Handler with null record;

end Service.Company_Service;
