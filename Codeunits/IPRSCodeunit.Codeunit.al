// #pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
// Codeunit 51532056 "IPRS Codeunit"
// {
//     Permissions = TableData "Sales Invoice Header"=rimd,
//                   TableData TempBlob=rimd;

//     trigger OnRun()
//     begin

//         Message(GetResponse('4'));
//         //MESSAGE(iprsPayLoadBody('35989255'));
//         //MESSAGE(GenerateToken());
//     end;

//     var
//         HttpWebRequest: dotnet HttpWebRequest;
//         TempBlob: Record TempBlob;
//         PayloadError: label 'Error in the payload';
//         TXT50001: label 'Something went wrong. Contact the Administrator';
//         RootURL: label 'https://api.metropol.co.ke:5558/api/v1';
//         CompanyInfo: Record "Company Information";
//         Docno: Text;
//         SalesHeader: Record "Sales Invoice Header";
//         PermissionSet: Record "Sales Line";
//         responseee1: Text;
//         responseee2: Text;
//         statusText: Text;
//         searchResultText: Text;
//         IPRSAPICalls: Record "IPRS API Calls";
//         resultOStream: OutStream;


//     procedure InitializeJSON()
//     var
//         StringBuilder: dotnet StringBuilder;
//         StringWriter: dotnet StringWriter;
//         StringReader: dotnet StringReader;
//         JsonTextWriter: dotnet JsonTextWriter;
//         HttpWebResponse: dotnet HttpWebResponse;
//         StreamReader: dotnet StreamReader;
//         ApiResponseText: Text[200];
//     begin
//         StringBuilder := StringBuilder.StringBuilder;
//         StringWriter := StringWriter.StringWriter(StringBuilder);
//         JsonTextWriter := JsonTextWriter.JsonTextWriter (StringWriter);
//         HttpWebRequest:=HttpWebRequest.HttpWebRequest;
//         HttpWebResponse:= HttpWebResponse.HttpWebResponse;
//     end;


//     procedure InitializeWebRequest2(var HttpWebRequestMgt: Codeunit "Http Web Request Mgt.";ApiUrl: Text[200])
//     var
//         SecurityProtocolType: dotnet SecurityProtocolType;
//         ServicePointManager: dotnet ServicePointManager;
//         UserToken: Text[1024];
//     begin
//         InitializeJSON;
//         UserToken:=GenerateToken();
//         //UserToken:='ZxZoaZMUQbUJDljA7kTExQ==';
//         HttpWebRequestMgt.Initialize(ApiUrl);
//         HttpWebRequestMgt.SetMethod('POST');
//         HttpWebRequestMgt.SetContentType('application/json');
//         HttpWebRequestMgt.SetReturnType('application/json');
//         HttpWebRequestMgt.AddHeader('cache-control','no-cache');
//         //HttpWebRequestMgt.AddHeader('Authorization', 'Bearer '+UserToken);
//         HttpWebRequestMgt.AddHeader('Authorization', 'Bearer '+UserToken);

//         //For secure connection
//         ServicePointManager.SecurityProtocol := SecurityProtocolType.Tls12;
//     end;


//     procedure GetResponse(DocumentNo: Text[1024]) Response: Text
//     var
//         ApiUrl: Text[1024];
//         HttpWebRequestMgt: Codeunit "Http Web Request Mgt.";
//         Payload: Text;
//         ResponseInStream: InStream;
//         HttpStatusCode: dotnet HttpStatusCode;
//         ResponseHeaders: dotnet NameValueCollection;
//         ApiResponseText: Text[1024];
//         ApiResponseObject: dotnet JObject;
//         OutStream: OutStream;
//         FaultResponse: Text;
//         WebRequestHelper: Codeunit "Web Request Helper";
//         WebException: dotnet WebException;
//     begin
//         //Generate Token

//         ApiUrl:= 'https://cloud.coretec.co.ke:2020/IPRS/api/kyc';//https://cloud.coretec.co.ke:2020/IPRS/kyc/';//http://197.156.145.139:8084/api/sign?invoice+1';//http://197.248.179.158:8084/api/sign?invoice+2';

//         InitializeWebRequest2(HttpWebRequestMgt,'https://7d90-41-139-135-171.ngrok-free.app/receive-json');
//         //ApiUrl:='https://7d90-41-139-135-171.ngrok-free.app/receive-json';

//         TempBlob.DeleteAll;

//         TempBlob.Init;
//         TempBlob.Blob.CreateOutstream(OutStream);
//         OutStream.WriteText(iprsPayLoadBody(DocumentNo));
//         TempBlob.Insert;
//         Commit;

//         TempBlob.CalcFields(Blob);
//         HttpWebRequestMgt.AddBodyBlob(TempBlob);

//         TempBlob.Init;
//         TempBlob.Blob.CreateInstream(ResponseInStream);

//         if HttpWebRequestMgt.GetResponse(ResponseInStream,HttpStatusCode,ResponseHeaders) then begin
//          ApiResponseText := TempBlob.ReadAsText('',Textencoding::UTF8);

//           if ApiResponseText <> '' then begin
//             ApiResponseObject := ApiResponseObject.Parse(ApiResponseText);
//             if ApiResponseObject.HasValues then begin
//               responseee1:=Format(ApiResponseObject.SelectToken('statustxt'));
//               responseee2:=Format(ApiResponseObject.SelectToken('Requested_ID_Nuber'));
//               statusText:=Format(ApiResponseObject.SelectToken('status_Message'));
//               searchResultText:=Format(ApiResponseObject.SelectToken('search_Result'));

//                 IPRSAPICalls.Init();
//                 //IPRSAPICalls."Entry No." := 0;
//                 IPRSAPICalls."Request Status" := statusText;
//                 IPRSAPICalls."Request ID No." := DocumentNo;
//                 IPRSAPICalls."Response Data".CreateOutstream(OutStream);
//                 OutStream.WriteText(ApiResponseText);
//                 IPRSAPICalls."Search Result".CreateOutstream(resultOStream);
//                 resultOStream.WriteText(searchResultText);
//                 IPRSAPICalls.Insert(true);

//             Response:= responseee1+responseee2+statusText+searchResultText;
//             Message(Response);
//             end else
//               Error(PayloadError);
//           end;
//         end else begin
//           //Return status if Get Response returns empty
//           FaultResponse := WebRequestHelper.GetWebResponseError(WebException, ApiUrl);
//           Error(FaultResponse);
//         end;
//         exit(Response);
//         //MESSAGE(Response);
//     end;


//     procedure InitializeWebRequest(var HttpWebRequestMgt: Codeunit "Http Web Request Mgt.";ApiUrl: Text[200])
//     var
//         ServicePointManager: dotnet ServicePointManager;
//         SecurityProtocolType: dotnet SecurityProtocolType;
//     begin
//         InitializeJSON;

//         HttpWebRequestMgt.Initialize(ApiUrl);
//         HttpWebRequestMgt.SetMethod('POST');
//         HttpWebRequestMgt.SetContentType('application/json');
//         HttpWebRequestMgt.SetReturnType('application/json');
//         HttpWebRequestMgt.AddHeader('cache-control','no-cache');

//         //For secure connection
//         ServicePointManager.SecurityProtocol := SecurityProtocolType.Tls12;
//     end;


//     procedure iprsPayLoadBody(DocumentNo: Text) Response: Text
//     var
//         RequestBody: Text[1024];
//         RequestBody2: Text[1024];
//         SalesLine: Record "Sales Invoice Header";
//     begin
//         RequestBody+='{';
//             RequestBody += StrSubstNo('"iD_Number" :"%1" ', DocumentNo);
//         RequestBody2+='}';

//         Response:=CopyStr(RequestBody,1,1024)+CopyStr(RequestBody2,1,1024);
//     end;


//     procedure GenerateToken() AccessToken: Text
//     var
//         ApiUrl: Text[1024];
//         HttpWebRequestMgt: Codeunit "Http Web Request Mgt.";
//         Payload: Text;
//         ResponseInStream: InStream;
//         HttpStatusCode: dotnet HttpStatusCode;
//         ResponseHeaders: dotnet NameValueCollection;
//         ApiResponseText: Text[1024];
//         ApiResponseObject: dotnet JObject;
//         OutStream: OutStream;
//         FaultResponse: Text;
//         WebRequestHelper: Codeunit "Web Request Helper";
//         WebException: dotnet WebException;
//     begin
//         //Generate Token
//         ApiUrl:= 'https://cloud.coretec.co.ke:2020/IPRS/api/kyc/token';//https://imarika.mzawadi.com/api/token';https://cloud.coretec.co.ke:2020/IPRS/api/kyc/token

//         InitializeWebRequest(HttpWebRequestMgt,ApiUrl);
//         Payload := '{ "username": "Waumini", "password": "531d38d37777c5ff8888e1c86d8af4e83533995e9d2710ad98ba3f7b276d35d4" }';

//         TempBlob.DeleteAll;

//         TempBlob.LockTable;
//         TempBlob.Init;
//         TempBlob.Blob.CreateOutstream(OutStream);
//         OutStream.WriteText(Payload);
//         TempBlob.Insert;
//         Commit;
//         TempBlob.CalcFields(Blob);

//         HttpWebRequestMgt.AddBodyBlob(TempBlob);
//         TempBlob.Init;
//         TempBlob.Blob.CreateInstream(ResponseInStream);

//         if HttpWebRequestMgt.GetResponse(ResponseInStream,HttpStatusCode,ResponseHeaders) then begin
//           ApiResponseText := TempBlob.ReadAsText('',Textencoding::UTF8);
//           if ApiResponseText <> '' then begin
//             ApiResponseObject := ApiResponseObject.Parse(ApiResponseText);
//             if ApiResponseObject.HasValues then begin
//             AccessToken:= Format(ApiResponseObject.SelectToken('token'));
//           // MESSAGE(AccessToken);
//             end else
//               Message(PayloadError);
//           end;
//         end else begin
//           //Return status if Get Response returns empty
//           FaultResponse := WebRequestHelper.GetWebResponseError(WebException, ApiUrl);
//           Message(FaultResponse);
//         end;
//         //MESSAGE(AccessToken);
//         exit(AccessToken);
//     end;
// }
