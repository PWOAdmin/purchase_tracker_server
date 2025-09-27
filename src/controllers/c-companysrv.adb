with Ada.Text_IO;
with AWS.Messages;
with AWS.MIME;
with AWS.Templates;
with AWS.Services.Dispatchers.URI;
with work.punks.Company_Types; use work.punks;
use Ada.Text_IO;
package body Service.Company_Service is
   Web_Root         : Unbounded_String;
   createDispatcher : Create_Company_Dispatcher;

   procedure Create_Service (Web_Config : in Config.Object; Hdr : in out Services.Dispatchers.URI.Handler) is
   begin
      Web_Root := To_Unbounded_String (Config.WWW_Root (Web_Config));
      Services.Dispatchers.URI.Register (Hdr, URI => "/company", Action => createDispatcher, Prefix => True);
   end Create_Service;

   -- POST --
   -- Register a company --
   overriding function Dispatch
     (Dispatcher : in Create_Company_Dispatcher; Request : in Status.Data) return Response.Data
   is
      use Status;
      pragma Unreferenced (Dispatcher);
      URI : constant String := Status.URI (Request);

   begin
      if Status.Method (Request) = Status.POST then
         Put_Line (To_String (Status.Binary_Data (Request)));
         return Response.Acknowledge (Messages.S200);
      else
         return Response.Acknowledge (Messages.S405);
      end if;

   end Dispatch;

end Service.Company_Service;
