with Ada.Text_IO;
with AWS.Messages;
with AWS.MIME;
with AWS.Templates;
with AWS.Services.Dispatchers.URI;
package body Service.Ping is
   Web_Root : Unbounded_String;
   Dsp      : Ping_Dispatcher;
   procedure Create_Service (Web_Config : in Config.Object; Hdr : in out Services.Dispatchers.URI.Handler) is

   begin
      Web_Root := To_Unbounded_String (Config.WWW_Root (Web_Config));
      Services.Dispatchers.URI.Register (Hdr, URI => "/healthcheck", Action => Dsp, Prefix => True);
   end Create_Service;

   overriding function Dispatch (Dispatcher : in Ping_Dispatcher; Request : in Status.Data) return Response.Data is
      use Status;
      pragma Unreferenced (Dispatcher);
      URI : constant String := Status.URI (Request);

   begin
      if Status.Method (Request) = Status.GET then
         return Response.Build (Content_Type => "application/json", Message_Body => Health_Message.Health_Good);
      else
         return Response.Acknowledge (Messages.S405);
      end if;

   end Dispatch;

end Service.Ping;
