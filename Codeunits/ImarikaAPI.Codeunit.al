// #pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
// Codeunit 51532064 "Imarika API"
// {
//     // Create this codeunit in job queue
//     // after the bulk service has been created comment the postrewards single
//     // and uncomment the triggerrewards bulk


//     trigger OnRun()
//     var
//         MZawadiRewards: Record "Agent Transactions Charged";
//     begin
//         Message(GenerateToken);
//         //SubmitData(Loans,TRUE
//         //MZawadiRewards.PostRewardsSingle();
//         //TriggerRewardsBulk()
//     end;

//     var
//         PayloadError: label 'MZAWADI did not complete. \ Error in the payload';
//         TXT50001: label 'Something went wrong. Contact the Administrator';
//         RootURL: label 'https://api.metropol.co.ke:5558/api/v1';
//         HttpWebRequest: dotnet HttpWebRequest;
//         CompanyInfo: Record "Company Information";
//         TempBlob: Record TempBlob;
//         Members: Record Members;
//         Loans: Record Loans;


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
//         JsonTextWriter := JsonTextWriter.JsonTextWriter(StringWriter);
//         HttpWebRequest := HttpWebRequest.HttpWebRequest;
//         HttpWebResponse := HttpWebResponse.HttpWebResponse;
//     end;


//     procedure InitializeWebRequest2(var HttpWebRequestMgt: Codeunit "Http Web Request Mgt."; ApiUrl: Text[200]; UserToken: Text[1024])
//     var
//         SecurityProtocolType: dotnet SecurityProtocolType;
//         ServicePointManager: dotnet ServicePointManager;
//     begin
//         InitializeJSON;

//         HttpWebRequestMgt.Initialize(ApiUrl);
//         HttpWebRequestMgt.SetMethod('POST');
//         HttpWebRequestMgt.SetContentType('application/json');
//         HttpWebRequestMgt.SetReturnType('application/json');
//         HttpWebRequestMgt.AddHeader('cache-control', 'no-cache');
//         HttpWebRequestMgt.AddHeader('Authorization', 'Bearer ' + UserToken);

//         //For secure connection
//         ServicePointManager.SecurityProtocol := SecurityProtocolType.Tls12;
//     end;


//     procedure InitializeWebRequest3(var HttpWebRequestMgt: Codeunit "Http Web Request Mgt."; ApiUrl: Text[200]; UserToken: Text[1024])
//     var
//         SecurityProtocolType: dotnet SecurityProtocolType;
//         ServicePointManager: dotnet ServicePointManager;
//     begin
//         InitializeJSON;

//         HttpWebRequestMgt.Initialize(ApiUrl);
//         HttpWebRequestMgt.SetMethod('GET');
//         HttpWebRequestMgt.SetContentType('application/json');
//         HttpWebRequestMgt.SetReturnType('application/json');
//         HttpWebRequestMgt.AddHeader('cache-control', 'no-cache');
//         HttpWebRequestMgt.AddHeader('Authorization', 'Bearer ' + UserToken);

//         //For secure connection
//         ServicePointManager.SecurityProtocol := SecurityProtocolType.Tls12;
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

//         ApiUrl := 'https://cloud.coretec.co.ke:2020/IPRS/api/kyc/token';//https://imarika.mzawadi.com/api/token';https://cloud.coretec.co.ke:2020/IPRS/api/kyc/token

//         InitializeWebRequest(HttpWebRequestMgt, ApiUrl);
//         Payload := '{ "username": "Lainisha", "password": "d5785a361e0fbf76f3e53e92e513543c2b665dbd7d47c0ffefcfba862dbb105e" }';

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

//         if HttpWebRequestMgt.GetResponse(ResponseInStream, HttpStatusCode, ResponseHeaders) then begin
//             ApiResponseText := TempBlob.ReadAsText('', Textencoding::UTF8);
//             if ApiResponseText <> '' then begin
//                 ApiResponseObject := ApiResponseObject.Parse(ApiResponseText);
//                 if ApiResponseObject.HasValues then begin
//                     AccessToken := Format(ApiResponseObject.SelectToken('token'));
//                     // MESSAGE(AccessToken);
//                 end else
//                     Message(PayloadError);
//             end;
//         end else begin
//             //Return status if Get Response returns empty
//             FaultResponse := WebRequestHelper.GetWebResponseError(WebException, ApiUrl);
//             // IF NOT ISNULL(WebException.Response) THEN BEGIN
//             //ResponseInStream := WebException.Response.GetResponseStream;
//             //StreamToLog(Instr,"Function" + ' Response');
//             //END;
//             Message(FaultResponse);
//         end;

//         exit(AccessToken);
//     end;


//     procedure InitializeWebRequest(var HttpWebRequestMgt: Codeunit "Http Web Request Mgt."; ApiUrl: Text[200])
//     var
//         ServicePointManager: dotnet ServicePointManager;
//         SecurityProtocolType: dotnet SecurityProtocolType;
//     begin
//         InitializeJSON;

//         HttpWebRequestMgt.Initialize(ApiUrl);
//         HttpWebRequestMgt.SetMethod('POST');
//         HttpWebRequestMgt.SetContentType('application/json');
//         HttpWebRequestMgt.SetReturnType('application/json');
//         HttpWebRequestMgt.AddHeader('cache-control', 'no-cache');

//         //For secure connection
//         ServicePointManager.SecurityProtocol := SecurityProtocolType.Tls12;
//     end;


//     procedure RefreshToken() AccessToken: Text
//     var
//         ApiUrl: Text[1024];
//         HttpWebRequestMgt: Codeunit "Http Web Request Mgt.";
//         Payload: Text;
//         OutStream: OutStream;
//         ResponseInStream: InStream;
//         HttpStatusCode: dotnet HttpStatusCode;
//         ResponseHeaders: dotnet NameValueCollection;
//         ApiResponseText: Text[1024];
//         ApiResponseObject: dotnet JObject;
//         RequestBody: Text[1024];
//     begin
//         //Refresh Token

//         ApiUrl := 'https://imarika.mzawadi.com/api/refresh_token';

//         InitializeWebRequest2(HttpWebRequestMgt, ApiUrl, GenerateToken);

//         RequestBody += '{';
//         RequestBody += StrSubstNo('"token":"%1",', GenerateToken);
//         RequestBody := DelChr(RequestBody, '>', ',');
//         RequestBody += '},';


//         Error(RequestBody);

//         TempBlob.DeleteAll;
//         TempBlob.LockTable;
//         TempBlob.Init;
//         TempBlob.Blob.CreateOutstream(OutStream);
//         OutStream.WriteText(RequestBody);
//         TempBlob.Insert;
//         Commit;
//         TempBlob.CalcFields(Blob);

//         HttpWebRequestMgt.AddBodyBlob(TempBlob);
//         TempBlob.Init;
//         TempBlob.Blob.CreateInstream(ResponseInStream);
//         if HttpWebRequestMgt.GetResponse(ResponseInStream, HttpStatusCode, ResponseHeaders) then begin
//             ApiResponseText := TempBlob.ReadAsText('', Textencoding::UTF8);
//             if ApiResponseText <> '' then begin
//                 ApiResponseObject := ApiResponseObject.Parse(ApiResponseText);
//                 if ApiResponseObject.HasValues then begin
//                     AccessToken := Format(ApiResponseObject.SelectToken('token'));
//                     Message('Success %1', ApiResponseObject);
//                 end else
//                     Message(PayloadError);
//             end;
//         end else
//             Message(TXT50001, HttpStatusCode);
//     end;


//     procedure EnrollClient(MemberApplication: Record "Member Application"; Referred: Boolean) Msg: Text
//     var
//         ApiUrl: Text[1024];
//         HttpWebRequestMgt: Codeunit "Http Web Request Mgt.";
//         Payload: Text;
//         OutStream: OutStream;
//         ResponseInStream: InStream;
//         HttpStatusCode: dotnet HttpStatusCode;
//         ResponseHeaders: dotnet NameValueCollection;
//         ApiResponseText: Text[1024];
//         ApiResponseObject: dotnet JObject;
//         RequestBody: Text[1024];
//         FaultResponse: Text;
//         WebRequestHelper: Codeunit "Web Request Helper";
//         WebException: dotnet WebException;
//         result: Text[1024];
//         Mmbr: Record Members;
//         CommandId: Option alternative_channel,transaction,upward_share_variation,upward_savings_variation,ontime_loan_repayment,cross_product,loan_repayment,capitalization_of_dividends,change_of_paypoint,domant_account;
//     begin
//         ApiUrl := 'https://imarika.mzawadi.com/api/enroll_client';

//         InitializeWebRequest2(HttpWebRequestMgt, ApiUrl, GenerateToken);

//         //Reward referrer
//         if (MemberApplication."Recruited by Type" = MemberApplication."recruited by type"::Others) then
//             if MemberApplication."Recruited By" <> '' then begin
//                 Referred := true;
//                 if Mmbr.Get(MemberApplication."Recruited By") then
//                     TriggerReward(Mmbr."No.", Commandid::alternative_channel, 'Referrer', '', 3800);
//             end;
//         //End

//         RequestBody += '{';
//         RequestBody += StrSubstNo('"client_name":"%1",', MemberApplication.Name);
//         RequestBody += StrSubstNo('"client_phone":"%1",', MemberApplication."Phone No.");
//         RequestBody += StrSubstNo('"client_code":"%1",', MemberApplication."No.");
//         RequestBody += StrSubstNo('"email":"%1",', MemberApplication."E-Mail");
//         RequestBody += StrSubstNo('"referred":"%1",', Referred);
//         RequestBody += StrSubstNo('"referrer_code":"%1",', MemberApplication."Recruited By");
//         RequestBody := DelChr(RequestBody, '>', ',');
//         RequestBody += '}';



//         TempBlob.DeleteAll;
//         TempBlob.LockTable;
//         TempBlob.Init;
//         TempBlob.Blob.CreateOutstream(OutStream);
//         OutStream.WriteText(RequestBody);
//         TempBlob.Insert;
//         Commit;
//         TempBlob.CalcFields(Blob);

//         HttpWebRequestMgt.AddBodyBlob(TempBlob);
//         TempBlob.Init;
//         TempBlob.Blob.CreateInstream(ResponseInStream);
//         if HttpWebRequestMgt.GetResponse(ResponseInStream, HttpStatusCode, ResponseHeaders) then begin
//             ApiResponseText := TempBlob.ReadAsText('', Textencoding::UTF8);
//             if ApiResponseText <> '' then begin
//                 ApiResponseObject := ApiResponseObject.Parse(ApiResponseText);
//                 if ApiResponseObject.HasValues then begin
//                     result := Format(ApiResponseObject.SelectToken('result'));

//                     if result = 'ok' then begin
//                         Msg := Format(ApiResponseObject.SelectToken('message'));
//                         //MESSAGE(Msg);
//                     end else begin
//                         Msg := Format(ApiResponseObject.SelectToken('message'));
//                         //  MESSAGE(Msg);
//                     end;

//                 end else
//                     Message(PayloadError);
//             end;
//         end else begin
//             //Return status if Get Response returns empty
//             FaultResponse := WebRequestHelper.GetWebResponseError(WebException, ApiUrl);
//             //MESSAGE(FaultResponse);
//         end;



//         exit(Msg);
//     end;


//     procedure TriggerReward(ClientCode: Text; CommandId: Option alternative_channel,transaction,upward_share_variation,upward_savings_variation,ontime_loan_repayment,cross_product,loan_repayment,capitalization_of_dividends,change_of_paypoint,domant_account,fixed_deposit,member_referral; TransactionType: Text; Channel: Text; Amount: Decimal)
//     var
//         ApiUrl: Text[1024];
//         HttpWebRequestMgt: Codeunit "Http Web Request Mgt.";
//         Payload: Text;
//         OutStream: OutStream;
//         ResponseInStream: InStream;
//         HttpStatusCode: dotnet HttpStatusCode;
//         ResponseHeaders: dotnet NameValueCollection;
//         ApiResponseText: Text[1024];
//         ApiResponseObject: dotnet JObject;
//         RequestBody: Text[1024];
//         FaultResponse: Text;
//         WebRequestHelper: Codeunit "Web Request Helper";
//         WebException: dotnet WebException;
//         result: Text[1024];
//         MZawadiRewards: Record "Agent Transactions Charged";
//     begin
//         ApiUrl := 'https://imarika.mzawadi.com/api/initate_reward';

//         //InitializeWebRequest2(HttpWebRequestMgt,ApiUrl,GenerateToken);

//         /*RequestBody+='{';
//           RequestBody += STRSUBSTNO('"client_code":"%1",',ClientCode);
//           RequestBody += STRSUBSTNO('"command_id":"%1",',CommandId);
//           RequestBody += STRSUBSTNO('"transaction_type":"%1",',TransactionType);
//           RequestBody += STRSUBSTNO('"channel":"%1",',Channel);
//           RequestBody += STRSUBSTNO('"transaction_amount":"%1",',Amount);
//           RequestBody := DELCHR(RequestBody,'>',',');
//         RequestBody += '}';

//         */

//         MZawadiRewards.Init;
//         MZawadiRewards."Entry No" := 0;
//         MZawadiRewards."Document No" := ClientCode;
//         MZawadiRewards."Total Commission" := CommandId;
//         //MZawadiRewards."Sacco Commission" := TransactionType;
//         //MZawadiRewards."Agent Comission" := Channel;
//         MZawadiRewards."Vendor Commission" := Amount;
//         //MZawadiRewards."Date Logged":= FALSE;
//         MZawadiRewards.Insert(true);
//         //Msg := 'Rewarding in progress';

//     end;


//     procedure BasicAuthHeader(PubKey: Text; SecKey: Text) AuthToken: Text
//     var
//         TempBlob: Record TempBlob;
//         AuthToken1: Text;
//         OutStream: OutStream;
//         Convert: dotnet Convert;
//         InStream: InStream;
//     begin
//         AuthToken := StrSubstNo('%1:%2', PubKey, SecKey);

//         TempBlob.DeleteAll;
//         TempBlob.LockTable;
//         TempBlob.Init;
//         TempBlob.Blob.CreateOutstream(OutStream);
//         OutStream.WriteText(AuthToken);
//         TempBlob.Insert;
//         Commit;
//         TempBlob.CalcFields(Blob);

//         TempBlob.CalcFields(Blob);
//         TempBlob.Blob.CreateInstream(InStream);

//         AuthToken := StrSubstNo('Basic %1', ToBase64String(InStream));
//     end;


//     procedure ToBase64String(IStream: InStream): Text
//     var
//         MemoryStream: JsonArray;
//         Base64String: Text;
//         Convert: dotnet Convert;
//     begin
//         MemoryStream := MemoryStream.MemoryStream;
//         CopyStream(MemoryStream, IStream);
//         Base64String := Convert.ToBase64String(MemoryStream.ToArray);
//         MemoryStream.Close;
//         exit(Base64String);
//     end;


//     procedure GetAuthorizedToken() BearerToken: Text
//     var
//         ApiUrl: Text;
//         AuthToken: Text;
//         HttpWebRequestMgt: Codeunit "Http Web Request Mgt.";
//         Payload: Text;
//         TempBlob: Record TempBlob;
//         OutStream: OutStream;
//         ResponseInStream: InStream;
//         HttpStatusCode: dotnet HttpStatusCode;
//         ResponseHeaders: dotnet NameValueCollection;
//         ApiResponseObject: dotnet JObject;
//         result: Text;
//         FaultResponse: Text;
//         WebRequestHelper: Codeunit "Web Request Helper";
//         WebException: dotnet WebException;
//     begin

//         ApiUrl := 'https://cloud.coretec.co.ke:2020/IPRS/api/kyc/token'/*RootURL+'/datasubmission/authenticate?grant_type=client_credentials'*/;
//         AuthToken := BasicAuthHeader('UzkRNTKMnoSBGWKpFsqXEInTYBTlBrhpCCdWrlGZzqZlMzDMITZnZHMjGYGH', 'xQuWvQocpCYqnFbVMqtoBBUAxQyVmh');
//         InitializeWebRequest2(HttpWebRequestMgt, ApiUrl, GetAuthorizedToken);
//         //Payload := '{ "username": "Waumini", "password": "531d38d37777c5ff8888e1c86d8af4e83533995e9d2710ad98ba3f7b276d35d4" }';
//         //InitializeWebRequestForDataSubmit(HttpWebRequestMgt,ApiUrl, AuthToken);


//         Payload := '{ "grant_type": "client_credentials" }';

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
//         if HttpWebRequestMgt.GetResponse(ResponseInStream, HttpStatusCode, ResponseHeaders) then begin
//             if TempBlob.ReadAsText('', Textencoding::UTF8) <> '' then begin
//                 ApiResponseObject := ApiResponseObject.Parse(TempBlob.ReadAsText('', Textencoding::UTF8));
//                 if ApiResponseObject.HasValues then begin
//                     exit(StrSubstNo(Format(ApiResponseObject.SelectToken('access_token'))));
//                 end else
//                     Message(PayloadError);
//             end;
//         end else begin
//             FaultResponse := WebRequestHelper.GetWebResponseError(WebException, ApiUrl);
//             if not IsNull(WebException.Response) then begin
//                 ResponseInStream := WebException.Response.GetResponseStream;
//             end;
//             Message(FaultResponse);
//         end;

//     end;


//     procedure InitializeWebRequestForDataSubmit(var HttpWebRequestMgt: Codeunit "Http Web Request Mgt."; URL: Text; BasicAuth: Text)
//     var
//         UserToken: Text[1024];
//     begin
//         InitializeJSON;
//         HttpWebRequestMgt.Initialize(URL);
//         HttpWebRequestMgt.SetMethod('POST');
//         HttpWebRequestMgt.SetContentType('application/json');
//         HttpWebRequestMgt.SetReturnType('application/json');
//         HttpWebRequestMgt.AddHeader('cache-control', 'no-cache');
//         HttpWebRequestMgt.AddHeader('Authorization', BasicAuth);
//     end;


//     procedure SubmitData(Loan: Record Loans; Monthly: Boolean)
//     var
//         HttpWebRequestMgt: Codeunit "Http Web Request Mgt.";
//         ApiUrl: Text;
//         AuthToken: Text;
//         TempBlob: Record TempBlob;
//         OutStream: OutStream;
//         ResponseInStream: InStream;
//         HttpStatusCode: dotnet HttpStatusCode;
//         ResponseHeaders: dotnet NameValueCollection;
//         ApiResponseObject: dotnet JObject;
//         result: Text;
//         FaultResponse: Text;
//         WebRequestHelper: Codeunit "Web Request Helper";
//         WebException: dotnet WebException;
//     begin
//         ApiUrl := RootURL + '/datasubmission/submit/data';

//         InitializeWebRequest2(HttpWebRequestMgt, ApiUrl, GetAuthorizedToken);

//         TempBlob.DeleteAll;

//         TempBlob.Init;
//         TempBlob.Blob.CreateOutstream(OutStream);

//         if Monthly then
//             OutStream.WriteText(IndividualConsumer(Loan, RootURL + '/datasubmission/upload/requests'))
//         else
//             OutStream.WriteText(DailyPayment(Loan, RootURL + '/datasubmission/upload/requests'));

//         TempBlob.Insert;
//         TempBlob.CalcFields(Blob);
//         HttpWebRequestMgt.AddBodyBlob(TempBlob);
//         TempBlob.Init;
//         TempBlob.Blob.CreateInstream(ResponseInStream);
//         if HttpWebRequestMgt.GetResponse(ResponseInStream, HttpStatusCode, ResponseHeaders) then begin
//             if TempBlob.ReadAsText('', Textencoding::UTF8) <> '' then begin
//                 ApiResponseObject := ApiResponseObject.Parse(TempBlob.ReadAsText('', Textencoding::UTF8));
//                 if ApiResponseObject.HasValues then begin
//                     // result:= FORMAT(ApiResponseObject.SelectToken('api_code_description'));
//                     result := Format(ApiResponseObject.SelectToken(''));
//                     Message(result);
//                 end else
//                     Message(PayloadError);
//             end;
//         end else begin
//             FaultResponse := WebRequestHelper.GetWebResponseError(WebException, ApiUrl);
//             if not IsNull(WebException.Response) then begin
//                 ResponseInStream := WebException.Response.GetResponseStream;
//             end;
//             Message(FaultResponse);
//         end;
//     end;


//     procedure GetSubmittedFiles()
//     var
//         HttpWebRequestMgt: Codeunit "Http Web Request Mgt.";
//         ApiUrl: Text;
//         AuthToken: Text;
//         TempBlob: Record TempBlob;
//         OutStream: OutStream;
//         ResponseInStream: InStream;
//         HttpStatusCode: dotnet HttpStatusCode;
//         ResponseHeaders: dotnet NameValueCollection;
//         ApiResponseObject: dotnet JObject;
//         result: Text;
//         FaultResponse: Text;
//         WebRequestHelper: Codeunit "Web Request Helper";
//         WebException: dotnet WebException;
//     begin
//         ApiUrl := RootURL + '/datasubmission/upload/requests';

//         InitializeWebRequest3(HttpWebRequestMgt, ApiUrl, GetAuthorizedToken);

//         TempBlob.DeleteAll;

//         TempBlob.Init;
//         TempBlob.Blob.CreateOutstream(OutStream);


//         OutStream.WriteText(GetFilesRequest('KQCU-EJTG-20231005', '', '1', ''));


//         TempBlob.Insert;
//         TempBlob.CalcFields(Blob);
//         HttpWebRequestMgt.AddBodyBlob(TempBlob);
//         TempBlob.Init;
//         TempBlob.Blob.CreateInstream(ResponseInStream);
//         if HttpWebRequestMgt.GetResponse(ResponseInStream, HttpStatusCode, ResponseHeaders) then begin
//             if TempBlob.ReadAsText('', Textencoding::UTF8) <> '' then begin
//                 ApiResponseObject := ApiResponseObject.Parse(TempBlob.ReadAsText('', Textencoding::UTF8));
//                 if ApiResponseObject.HasValues then begin
//                     // result:= FORMAT(ApiResponseObject.SelectToken('api_code_description'));
//                     result := Format(ApiResponseObject.SelectToken(''));
//                     Message(result);
//                 end else
//                     Message(PayloadError);
//             end;
//         end else begin
//             FaultResponse := WebRequestHelper.GetWebResponseError(WebException, ApiUrl);
//             if not IsNull(WebException.Response) then begin
//                 ResponseInStream := WebException.Response.GetResponseStream;
//             end;
//             Message(FaultResponse);
//         end;
//     end;


//     procedure GetValidationStatus(): Text
//     var
//         HttpWebRequestMgt: Codeunit "Http Web Request Mgt.";
//         ApiUrl: Text;
//         AuthToken: Text;
//         TempBlob: Record TempBlob;
//         OutStream: OutStream;
//         ResponseInStream: InStream;
//         HttpStatusCode: dotnet HttpStatusCode;
//         ResponseHeaders: dotnet NameValueCollection;
//         ApiResponseObject: dotnet JObject;
//         result: Text;
//         FaultResponse: Text;
//         WebRequestHelper: Codeunit "Web Request Helper";
//         WebException: dotnet WebException;
//         Payload: Text[1024];
//     begin

//         ApiUrl := RootURL + '/datasubmission/upload/file?request_code=4PZT-MRPN-20231005';

//         InitializeWebRequest3(HttpWebRequestMgt, ApiUrl, GetAuthorizedToken);

//         TempBlob.DeleteAll;

//         TempBlob.Init;
//         TempBlob.Blob.CreateOutstream(OutStream);
//         //ERROR(GetValidationRequest('9f84e580-637e-11ee-b842-c34f4cece4d4'));
//         OutStream.WriteText('');


//         TempBlob.Insert;
//         TempBlob.CalcFields(Blob);
//         HttpWebRequestMgt.AddBodyBlob(TempBlob);
//         TempBlob.Init;
//         TempBlob.Blob.CreateInstream(ResponseInStream);

//         //ERROR(GetValidationRequest('9f84e580-637e-11ee-b842-c34f4cece4d4'));
//         if HttpWebRequestMgt.GetResponse(ResponseInStream, HttpStatusCode, ResponseHeaders) then begin
//             if TempBlob.ReadAsText('', Textencoding::UTF8) <> '' then begin
//                 ApiResponseObject := ApiResponseObject.Parse(TempBlob.ReadAsText('', Textencoding::UTF8));
//                 if ApiResponseObject.HasValues then begin
//                     // result:= FORMAT(ApiResponseObject.SelectToken('api_code_description'));
//                     result := Format(ApiResponseObject.SelectToken(''));
//                     Message(result);
//                 end else
//                     Message(PayloadError);
//             end;
//         end else begin
//             FaultResponse := WebRequestHelper.GetWebResponseError(WebException, ApiUrl);
//             if not IsNull(WebException.Response) then begin
//                 ResponseInStream := WebException.Response.GetResponseStream;
//             end;
//             Message(FaultResponse);
//         end;
//     end;


//     procedure GetJSONErrorList()
//     var
//         HttpWebRequestMgt: Codeunit "Http Web Request Mgt.";
//         ApiUrl: Text;
//         AuthToken: Text;
//         TempBlob: Record TempBlob;
//         OutStream: OutStream;
//         ResponseInStream: InStream;
//         HttpStatusCode: dotnet HttpStatusCode;
//         ResponseHeaders: dotnet NameValueCollection;
//         ApiResponseObject: dotnet JObject;
//         result: Text;
//         FaultResponse: Text;
//         WebRequestHelper: Codeunit "Web Request Helper";
//         WebException: dotnet WebException;
//         Payload: Text[1024];
//     begin
//         ApiUrl := RootURL + '/datasubmission/error/geterrorlist';

//         InitializeWebRequest3(HttpWebRequestMgt, ApiUrl, GetAuthorizedToken);

//         TempBlob.DeleteAll;

//         TempBlob.Init;
//         TempBlob.Blob.CreateOutstream(OutStream);

//         //ValidateCode - To add

//         OutStream.WriteText(GetValidationRequest('ZZJF-TZK9-20230912'));


//         TempBlob.Insert;
//         TempBlob.CalcFields(Blob);
//         HttpWebRequestMgt.AddBodyBlob(TempBlob);
//         TempBlob.Init;
//         TempBlob.Blob.CreateInstream(ResponseInStream);
//         if HttpWebRequestMgt.GetResponse(ResponseInStream, HttpStatusCode, ResponseHeaders) then begin
//             if TempBlob.ReadAsText('', Textencoding::UTF8) <> '' then begin
//                 ApiResponseObject := ApiResponseObject.Parse(TempBlob.ReadAsText('', Textencoding::UTF8));
//                 if ApiResponseObject.HasValues then begin
//                     // result:= FORMAT(ApiResponseObject.SelectToken('api_code_description'));
//                     result := Format(ApiResponseObject.SelectToken(''));
//                     Message(result);
//                 end else
//                     Message(PayloadError);
//             end;
//         end else begin
//             FaultResponse := WebRequestHelper.GetWebResponseError(WebException, ApiUrl);
//             if not IsNull(WebException.Response) then begin
//                 ResponseInStream := WebException.Response.GetResponseStream;
//             end;
//             Message(FaultResponse);
//         end;
//     end;

//     local procedure PayloadBdy() Response: Text
//     var
//         RequestBody: Text[1024];
//         RequestBody2: Text[1024];
//         RequestBody3: Text[1024];
//         RequestBody4: Text[1024];
//     begin
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"template_version":"%1",', '3');
//         RequestBody += StrSubstNo('"callback_url":"%1",', 'http://yourcallbackurl.com');
//         RequestBody += StrSubstNo('"institution_ref":"%1",', 'B');
//         RequestBody += StrSubstNo('"is_final_submission":"%1",', 'true');
//         RequestBody += StrSubstNo('"submission_date": "%1",', '20181002');
//         RequestBody += StrSubstNo('"submission_type":"%1",', 'M');
//         RequestBody += StrSubstNo('"data_ref":"%1",', 'CI');
//         RequestBody += '"data": [';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"registered_name":"%1",', 'JOHN DOE');
//         RequestBody += StrSubstNo('"trading_name": "%1",', 'JOHN DOE');
//         RequestBody += StrSubstNo('"reg_date": "%1",', '19500101');
//         RequestBody += StrSubstNo('"reg_number":"%1",', '852147654');
//         RequestBody += StrSubstNo('"prev_reg_no":"%1",', '0');
//         RequestBody += StrSubstNo('"nationality":"%1",', 'KE');
//         RequestBody += StrSubstNo('"client_no":"%1",', '121245625');
//         RequestBody += StrSubstNo('"account_no":"%1",', 'X1223456782');
//         RequestBody += StrSubstNo('"old_account_no":"%1",', '');
//         RequestBody += StrSubstNo('"company_type":"%1",', 'K');
//         RequestBody += StrSubstNo('"industry_code":"%1",', '012');
//         RequestBody += StrSubstNo('"annual_turnover":"%1",', '0');
//         RequestBody += StrSubstNo('"pin_no":"%1",', '0');
//         RequestBody += StrSubstNo('"vat_no": "%1",', '0');
//         RequestBody += StrSubstNo('"number_of_shares":"%1",', '1');
//         RequestBody += StrSubstNo('"trading_status":"%1",', '002');
//         RequestBody += StrSubstNo('"trading_status_date": "%1",', '20170119');
//         RequestBody += StrSubstNo('"main_phone": "%1",', '0720123456');
//         RequestBody += StrSubstNo('"other_phone": "%1",', '0721123456');
//         RequestBody += StrSubstNo('"postal_address1":"%1",', 'C/O XYZ');
//         RequestBody += StrSubstNo('"postal_address2":"%1",', 'C/O XYZ');
//         RequestBody += StrSubstNo('"town":"%1",', 'Nairobi');
//         RequestBody += StrSubstNo('"country":"%1",', 'KE');
//         RequestBody += StrSubstNo('"post_code": "%1",', '00100');
//         RequestBody += StrSubstNo('"physical_address1":"%1",', 'NAIROBI');
//         RequestBody += StrSubstNo('"physical_address2": "%1",', 'PO BOX 13456');
//         RequestBody += StrSubstNo('"plot_no": "%1",', '0');
//         RequestBody += StrSubstNo('"physical_location_town":"%1",', 'Nairobi');
//         RequestBody += StrSubstNo('"physical_location_country":"%1",', 'KE');
//         RequestBody += StrSubstNo('"lenders_reg_name":"%1",', 'XYZ BANK');
//         RequestBody += StrSubstNo('"lenders_trading_name":"%1",', 'XYZ BANK');
//         RequestBody += StrSubstNo('"lenders_branch_name":"%1",', 'NAIROBI BRANCH');
//         RequestBody2 += StrSubstNo(' "lenders_branch_code":"%1",', 'B001');
//         RequestBody2 += StrSubstNo('"account_indicator": "%1",', 'J');
//         RequestBody2 += StrSubstNo('"account_holder_type": "%1",', 'A');
//         RequestBody2 += StrSubstNo('"account_product_type":"%1",', 'D');
//         RequestBody2 += StrSubstNo('"date_account_opened":"%1",', '20170119');
//         RequestBody2 += StrSubstNo('"installment_due_date":"%1",', '20180119');
//         RequestBody2 += StrSubstNo('"performing_indicator":"%1",', 'B');
//         RequestBody2 += StrSubstNo('"original_amount":"%1",', '100000000');
//         RequestBody2 += StrSubstNo('"currency_facility":"%1",', 'KES');
//         RequestBody2 += StrSubstNo('"current_balance_kes":"%1",', '100000000');
//         RequestBody2 += StrSubstNo(' "current_balance":"%1",', '9614385');
//         RequestBody2 += StrSubstNo(' "overdue_balance":"%1",', '1053');
//         RequestBody2 += StrSubstNo(' "overdue_date":"%1",', '20171219');
//         RequestBody2 += StrSubstNo(' "days_arrears":"%1",', '224');
//         RequestBody2 += StrSubstNo(' "installment_arrears":"%1",', '7');
//         RequestBody2 += StrSubstNo(' "account_status":"%1",', 'F');
//         RequestBody2 += StrSubstNo(' "account_status_date":"%1",', '20170119');
//         RequestBody2 += StrSubstNo('"account_closure_reason":"%1",', '');
//         RequestBody2 += StrSubstNo('"repayment_period":"%1",', '12');
//         RequestBody2 += StrSubstNo(' "deferred_payment_date":"%1",', '');
//         RequestBody2 += StrSubstNo(' "deferred_payment_amount":"%1",', '0');
//         RequestBody2 += StrSubstNo('"payment_frequency":"%1",', 'M');
//         RequestBody2 += StrSubstNo('"disbursement_date":"%1",', '20170119');
//         RequestBody2 += StrSubstNo(' "next_installment_amount":"%1",', '100');
//         RequestBody2 += StrSubstNo(' "latest_payment_date":"%1",', '20180727');
//         RequestBody2 += StrSubstNo(' "last_payment_amount":"%1",', '4980100');
//         RequestBody2 += StrSubstNo('"security_type":"%1",', 's');
//         RequestBody2 := DelChr(RequestBody2, '>', ',');
//         RequestBody2 += '},';
//         RequestBody2 += '{';
//         RequestBody2 += StrSubstNo('"registered_name":"%1",', 'ABC SERVICE STATION');
//         RequestBody2 += StrSubstNo('"trading_name":"%1",', 'ABC SERVICE STATION');
//         RequestBody2 += StrSubstNo('"reg_date":"%1",', '19940316');
//         RequestBody2 += StrSubstNo('"reg_number":"%1",', '123456');
//         RequestBody3 += StrSubstNo('"prev_reg_no":"%1",', '0');
//         RequestBody3 += StrSubstNo('"nationality":"%1",', 'KE');
//         RequestBody3 += StrSubstNo('"client_no": "%1",', '147852369');
//         RequestBody3 += StrSubstNo(' "account_no":"%1",', '963123456987');
//         RequestBody3 += StrSubstNo('"old_account_no": "%1",', '');
//         RequestBody3 += StrSubstNo(' "company_type":"%1",', 'K');
//         RequestBody3 += StrSubstNo(' "industry_code":"%1",', '012');
//         RequestBody3 += StrSubstNo(' "annual_turnover":"%1",', '0');
//         RequestBody3 += StrSubstNo('"pin_no":"%1",', '0');
//         RequestBody3 += StrSubstNo('"vat_no":"%1",', '0');
//         RequestBody3 += StrSubstNo(' "number_of_shares":"%1",', '1');
//         RequestBody3 += StrSubstNo(' "trading_status":"%1",', '002');
//         RequestBody3 += StrSubstNo('"trading_status_date":"%1",', '20101119');
//         RequestBody3 += StrSubstNo(' "main_phone":"%1",', '25400000');
//         RequestBody3 += StrSubstNo(' "other_phone":"%1",', '25400000');
//         RequestBody3 += StrSubstNo('"postal_address1":"%1",', 'OFF ITEN ROAD');
//         RequestBody3 += StrSubstNo('"postal_address2":"%1",', 'OFF ITEN ROAD');
//         RequestBody3 += StrSubstNo(' "town":"%1",', 'NAIROBI');
//         RequestBody3 += StrSubstNo('"country":"%1",', 'KE');
//         RequestBody3 += StrSubstNo('"post_code":"%1",', '30100');
//         RequestBody3 += StrSubstNo('"physical_address1":"%1",', 'OFF ITEN ROAD');
//         RequestBody3 += StrSubstNo(' "physical_address2": "%1",', '4167');
//         RequestBody3 += StrSubstNo(' "plot_no":"%1",', '0');
//         RequestBody3 += StrSubstNo('"physical_location_town": "%1",', 'NAIROBI');
//         RequestBody3 += StrSubstNo('"physical_location_country":"%1",', 'KE');
//         RequestBody4 += StrSubstNo('"lenders_reg_name":"%1",', 'XYZ BANK');
//         RequestBody4 += StrSubstNo('"lenders_trading_name": "%1",', 'XYZ BANK');
//         RequestBody4 += StrSubstNo('"lenders_branch_name":"%1",', 'XYZ HQ');
//         RequestBody4 += StrSubstNo('"lenders_branch_code":"%1",', 'B003077');
//         RequestBody4 += StrSubstNo('"account_indicator":"%1",', 'J');
//         RequestBody4 += StrSubstNo('"account_holder_type":"%1",', 'A');
//         RequestBody4 += StrSubstNo('"account_product_type":"%1",', 'D');
//         RequestBody4 += StrSubstNo('"date_account_opened":"%1",', '20101119');
//         RequestBody4 += StrSubstNo('"installment_due_date":"%1",', '20131118');
//         RequestBody4 += StrSubstNo('"performing_indicator":"%1",', 'B');
//         RequestBody4 += StrSubstNo('"original_amount":"%1",', '100000000');
//         RequestBody4 += StrSubstNo('"currency_facility":"%1",', 'KES');

//         RequestBody4 += StrSubstNo('"current_balance_kes":"%1",', '100000000');
//         RequestBody4 += StrSubstNo(' "current_balance":"%1",', '237490');
//         RequestBody4 += StrSubstNo(' "overdue_balance":"%1",', '498');
//         RequestBody4 += StrSubstNo('"overdue_date":"%1",', '20130819');
//         RequestBody4 += StrSubstNo(' "days_arrears":"%1",', '1807');
//         RequestBody4 += StrSubstNo(' "installment_arrears":"%1",', '60');
//         RequestBody4 += StrSubstNo('"account_status":"%1",', 'F');
//         RequestBody4 += StrSubstNo('"account_status_date": "%1",', '20101119');
//         RequestBody4 += StrSubstNo('"account_closure_reason": "%1",', '');
//         RequestBody4 += StrSubstNo('"repayment_period":"%1",', '36');
//         RequestBody4 += StrSubstNo('"deferred_payment_date":"%1",', '');
//         RequestBody4 += StrSubstNo('"deferred_payment_amount": "%1",', '0');
//         RequestBody4 += StrSubstNo('"payment_frequency":"%1",', 'M');
//         RequestBody4 += StrSubstNo(' "disbursement_date": "%1",', '20101119');
//         RequestBody4 += StrSubstNo('"next_installment_amount":"%1",', '100');
//         RequestBody4 += StrSubstNo(' "latest_payment_date": "%1",', '20130723');
//         RequestBody4 += StrSubstNo(' "last_payment_amount": "%1",', '14784045');
//         RequestBody4 += StrSubstNo('"security_type":"%1",', 'S');
//         RequestBody4 := DelChr(RequestBody4, '>', ',');
//         RequestBody4 += '}';


//         RequestBody4 += ']';
//         RequestBody4 += '}';

//         Response := CopyStr(RequestBody, 1, 1024) + CopyStr(RequestBody2, 1, 1024) + CopyStr(RequestBody3, 1, 1024) + CopyStr(RequestBody4, 1, 1024);

//         exit(Response);
//     end;


//     procedure IndividualConsumer(Loan: Record Loans; CallbackURL: Text) Response: Text
//     var
//         RequestBody: Text[1024];
//         RequestBody2: Text[1024];
//         RequestBody3: Text[1024];
//         RequestBody4: Text[1024];
//         RequestBody5: Text[1024];
//         Members: Record Members;
//         LoanRepayment: Record "Loan Repayment Schedule";
//         RepayCode1: Integer;
//         CurrCode: Integer;
//         RepaymentDate1: Date;
//         RepaymentDate2: Date;
//         InstallmentArrears: Integer;
//         SaccoTrans: Codeunit "Sacco Transactions";
//         DaysArrears: Integer;
//         NextRepaymentDate: Date;
//         InArrears: Boolean;
//         GenderAcc: Code[10];
//         Mstatus: Code[10];
//         AStatus: Code[10];
//         Frequency: Code[10];
//         IncomeAmount: Decimal;
//         ProductFactory: Record "Product Factory";
//     begin
//         begin
//             Members.Reset;
//             Members.SetRange("No.", Loan."Member No.");
//             if Members.Find('-') then begin

//                 Loan.CalcFields("Outstanding Balance");
//                 CompanyInfo.Get();

//                 if Members.Gender = Members.Gender::Male then GenderAcc := 'M' else GenderAcc := 'F';

//                 if Members."Marital Status" = Members."marital status"::Single then
//                     Mstatus := 'S' else if Members."Marital Status" = Members."marital status"::Married then
//                                        Mstatus := 'M' else if Members."Marital Status" = Members."marital status"::Divorced
// then
//                                                           Mstatus := 'D' else if (Members."Marital Status" = Members."marital status"::Widower) or (Members."Marital Status" = Members."marital status"::Widow) then Mstatus := 'W';

//                 if Members.Status = Members.Status::Active then
//                     AStatus := 'F'
//                 else
//                     if Members.Status = Members.Status::Dormant then
//                         AStatus := 'B'
//                     else
//                         if Members.Status = Members.Status::Frozen then
//                             AStatus := 'K'
//                         else
//                             if Members.Status = Members.Status::"Withdrawal Application" then
//                                 AStatus := 'C'
//                             else
//                                 if Members.Status = Members.Status::Withdrawn then
//                                     AStatus := 'H'
//                                 else
//                                     if Members.Status = Members.Status::Deceased then
//                                         AStatus := 'L'
//                                     else
//                                         if Members.Status = Members.Status::Defaulter then
//                                             AStatus := 'M'
//                                         else
//                                             if Members.Status = Members.Status::Closed then AStatus := 'A';

//                 //Arrears Calculation begin
//                 LoanRepayment.Reset;
//                 LoanRepayment.SetRange("Loan No.", Loan."Loan No.");
//                 LoanRepayment.SetFilter("Repayment Date", '%1..%2', CalcDate('-CM', Today), CalcDate('CM', Today));
//                 if LoanRepayment.Find('-') then begin
//                     Evaluate(RepayCode1, LoanRepayment."Repayment Code");
//                     RepaymentDate1 := LoanRepayment."Repayment Date";
//                 end;

//                 LoanRepayment.Reset;
//                 LoanRepayment.SetRange("Loan No.", Loan."Loan No.");
//                 LoanRepayment.SetFilter("Loan Amount", '>=%1', Loan."Outstanding Balance");
//                 if LoanRepayment.Find('-') then begin
//                     Evaluate(CurrCode, LoanRepayment."Repayment Code");
//                     RepaymentDate2 := LoanRepayment."Repayment Date";
//                 end;

//                 //Installments
//                 if (CurrCode - RepayCode1) < 0 then begin
//                     InstallmentArrears := (CurrCode - RepayCode1) * -1;
//                     //Number of days
//                     // DaysArrears:= SaccoTrans.CalculateDays(RepaymentDate2,TODAY);
//                     //End
//                     InArrears := true;
//                 end else begin
//                     RepaymentDate1 := Today;
//                     //Repayment Frequency
//                     if Loan."Repayment Frequency" = Loan."repayment frequency"::Daily then
//                         NextRepaymentDate := CalcDate('1D', RepaymentDate1)
//                     else if Loan."Repayment Frequency" = Loan."repayment frequency"::Weekly then
//                         NextRepaymentDate := CalcDate('1W', RepaymentDate1)
//                     else if Loan."Repayment Frequency" = Loan."repayment frequency"::Monthly then
//                         NextRepaymentDate := CalcDate('1M+CM', RepaymentDate1)
//                     else if Loan."Repayment Frequency" = Loan."repayment frequency"::Quarterly then
//                         NextRepaymentDate := CalcDate('1Q', RepaymentDate1)
//                     else if Loan."Repayment Frequency" = Loan."repayment frequency"::"Bi-Annual" then
//                         NextRepaymentDate := CalcDate('6M', RepaymentDate1)
//                     else if Loan."Repayment Frequency" = Loan."repayment frequency"::Yearly then
//                         NextRepaymentDate := CalcDate('1Y', RepaymentDate1)
//                 end;


//                 //End Arrears

//                 //Income Amount
//                 IncomeAmount := Loan.Repayment + ((Loan."Approved Amount" * (Loan.Interest / 100)) / 12);
//                 //End

//                 RequestBody += '{';
//                 RequestBody += StrSubstNo('"data_ref": "%1",', 'CE');
//                 RequestBody += StrSubstNo('"institution_ref": "%1",', 'B');
//                 RequestBody += StrSubstNo('"is_final_submission": "%1",', 'true');
//                 RequestBody += StrSubstNo('"submission_date": "%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//                 RequestBody += StrSubstNo('"submission_type":"%1",', 'M');
//                 RequestBody += StrSubstNo('"template_version":"%1",', '4');
//                 RequestBody += StrSubstNo('"callback_url":"%1",', CallbackURL);
//                 RequestBody += '"data": [';
//                 RequestBody += '{';
//                 RequestBody += StrSubstNo('"account_closure_reason": "%1",', '');
//                 if Members."Group Account" then
//                     RequestBody += StrSubstNo('"account_indicator":"%1",', 'J')
//                 else
//                     RequestBody += StrSubstNo('"account_indicator":"%1",', 'S');


//                 RequestBody += StrSubstNo('"account_number":"%1",', Loan."Disbursement Account No");
//                 RequestBody += StrSubstNo('"account_product_type":"%1",', Loan."Loan Product Type");
//                 RequestBody += StrSubstNo('"account_status":"%1",', AStatus);
//                 RequestBody += StrSubstNo('"account_status_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//                 RequestBody += StrSubstNo('"current_balance_kes":"%1",', Loan."Outstanding Balance");
//                 RequestBody += StrSubstNo('"client_number":"%1",', Members."No.");
//                 RequestBody += StrSubstNo('"consumer_email":"%1",', Members."E-Mail");
//                 RequestBody += StrSubstNo('"currency_facility":"%1",', Members."Currency Code");
//                 RequestBody += StrSubstNo('"current_balance":"%1",', Loan."Outstanding Balance");
//                 RequestBody += StrSubstNo('"date_account_opened":"%1",', DelChr(Format(Members."Registration Date", 0, 9), '=', '-'));
//                 RequestBody += StrSubstNo('"days_arrears":"%1",', DaysArrears);
//                 RequestBody += StrSubstNo('"deferred_payment_amount":"%1",', '');
//                 RequestBody += StrSubstNo('"deferred_payment_date":"%1",', '');
//                 RequestBody += StrSubstNo('"disbursement_date":"%1",', DelChr(Format(Loan."Disbursement Date", 0, 9), '=', '-'));
//                 RequestBody += StrSubstNo('"dob":"%1",', DelChr(Format(Members."Date of Birth", 0, 9), '=', '-'));
//                 RequestBody += StrSubstNo('"employer_name":"%1",', Members."Employer Code");
//                 RequestBody += StrSubstNo('"employment_date":"%1",', '');
//                 RequestBody += StrSubstNo('"employment_type":"%1",', '');
//                 RequestBody += StrSubstNo('"forename1":"%1",', Members."First Name");
//                 RequestBody += StrSubstNo('"forename2":"%1",', Members."Last Name");
//                 RequestBody2 += StrSubstNo('"forename3":"%1",', '');
//                 RequestBody2 += StrSubstNo('"gender":"%1",', GenderAcc);
//                 RequestBody2 += StrSubstNo('"group_id":"%1",', Members."Group Account No.");
//                 RequestBody2 += StrSubstNo('"home_telephone_number":"%1",', Members."Phone No.");
//                 RequestBody2 += StrSubstNo('"income_amount":"%1",', IncomeAmount);
//                 RequestBody2 += StrSubstNo('"industry_type":"%1",', Members."Employment / Occupation Detail");
//                 RequestBody2 += StrSubstNo('"installment_amount":"%1",', Loan.Repayment);
//                 RequestBody2 += StrSubstNo('"installment_arrears":"%1",', InstallmentArrears);
//                 RequestBody2 += StrSubstNo('"installment_due_date":"%1",', DelChr(Format(Loan."Expected Date of Completion", 0, 9), '=', '-'));
//                 RequestBody2 += StrSubstNo('"latest_payment_amount":"%1",', '');
//                 RequestBody2 += StrSubstNo('"latest_payment_date":"%1",', DelChr(Format(Loan."Village/Estate", 0, 9), '=', '-'));
//                 RequestBody2 += StrSubstNo('"lenders_branch_code":"%1",', Members."Global Dimension 2 Code");
//                 RequestBody2 += StrSubstNo('"lenders_branch_name":"%1",', Members."Global Dimension 2 Code");
//                 RequestBody2 += StrSubstNo('"lenders_registered_name":"%1",', CompanyInfo.Name);
//                 RequestBody2 += StrSubstNo('"lenders_trading_name":"%1",', CompanyInfo.Name);
//                 RequestBody2 += StrSubstNo('"location_country":"%1",', Members.Nationality);
//                 RequestBody2 += StrSubstNo('"location_town":"%1",', Members.City);
//                 RequestBody2 += StrSubstNo('"marital_status": "%1",', Mstatus);
//                 RequestBody2 += StrSubstNo('"mobile_telephone_number":"%1",', Members."Mobile Phone No");
//                 RequestBody2 += StrSubstNo('"nationality":"%1",', Members.Nationality);
//                 RequestBody2 += StrSubstNo('"old_account_number":"%1",', '');
//                 RequestBody2 += StrSubstNo('"original_amount":"%1",', Loan."Approved Amount");
//                 RequestBody2 += StrSubstNo('"other_id_doc_no":"%1",', '');
//                 RequestBody2 += StrSubstNo('"other_id_doc_type":"%1",', '');
//                 RequestBody2 += StrSubstNo('"overdue_balance":"%1",', Loan."Outstanding Bills" - (Loan.Repayment + Loan.Repayment * Loan.Interest * 0.01 / 12));

//                 if InArrears then
//                     RequestBody2 += StrSubstNo('"overdue_date":"%1",', DelChr(Format(RepaymentDate2, 0, 9), '=', '-'))
//                 else
//                     RequestBody2 += StrSubstNo('"overdue_date":"%1",', DelChr(Format(NextRepaymentDate, 0, 9), '=', '-'));

//                 RequestBody2 += StrSubstNo('"passport_country_code":"%1",', '');
//                 RequestBody2 += StrSubstNo('"payment_frequency":"%1",', Loan."Repayment Frequency");
//                 RequestBody2 += StrSubstNo('"physical_address1":"%1",', Members.County);
//                 RequestBody2 += StrSubstNo('"physical_address2":"%1",', Members."Current Address");
//                 RequestBody2 += StrSubstNo('"pin_number":"%1",', Members."P.I.N Number");
//                 RequestBody2 += StrSubstNo('"plot_number":"%1",', '');
//                 RequestBody2 += StrSubstNo('"post_code": "%1",', Members."Post Code");
//                 RequestBody2 += StrSubstNo('"postal_address1":"%1",', Members.County);
//                 RequestBody2 += StrSubstNo('"postal_address2":"%1",', Members."Current Address");
//                 RequestBody3 += StrSubstNo('"postal_location_country":"%1",', Members.Nationality);
//                 RequestBody3 += StrSubstNo('"postal_location_town":"%1",', Members.City);
//                 RequestBody3 += StrSubstNo('"primary_id_doc_no":"%1",', Members."ID No.");
//                 RequestBody3 += StrSubstNo('"primary_id_doc_type":"%1",', '001');
//                 RequestBody3 += StrSubstNo('"prudential_risk_classification":"%1",', Loan."Loans Category-SASRA");
//                 RequestBody3 += StrSubstNo('"repayment_period":"%1",', Loan."Installment Period");
//                 RequestBody3 += StrSubstNo('"residence_type":"%1",', '');
//                 RequestBody3 += StrSubstNo('"secondary_id_doc_no":"%1",', '');
//                 RequestBody3 += StrSubstNo('"secondary_id_doc_type":"%1",', '');
//                 RequestBody3 += StrSubstNo('"security_type":"%1",', 'U');
//                 RequestBody3 += StrSubstNo('"surname":"%1",', Members."Last Name");
//                 RequestBody3 += StrSubstNo('"trading_as": "%1",', Members."Nature of Business");
//                 RequestBody3 += StrSubstNo('"work_telephone_number":"%1",', Members."Mobile Phone No");
//                 RequestBody3 := DelChr(RequestBody3, '>', ',');

//                 RequestBody3 += '},';
//                 RequestBody3 += '{';
//                 RequestBody3 += StrSubstNo('"account_closure_reason":"%1",', '');
//                 if Members."Group Account" then
//                     RequestBody3 += StrSubstNo('"account_indicator":"%1",', 'J')
//                 else
//                     RequestBody3 += StrSubstNo('"account_indicator":"%1",', 'S');

//                 RequestBody3 += StrSubstNo('"account_number":"%1",', Loan."Disbursement Account No");
//                 RequestBody3 += StrSubstNo('"account_product_type":"%1",', Loan."Loan Product Type");
//                 RequestBody3 += StrSubstNo('"account_status":"%1",', AStatus);
//                 RequestBody3 += StrSubstNo('"account_status_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//                 RequestBody3 += StrSubstNo('"current_balance_kes":"%1",', Loan."Outstanding Balance");
//                 RequestBody3 += StrSubstNo('"client_number":"%1",', Members."No.");
//                 RequestBody3 += StrSubstNo('"consumer_email": "%1",', Members."E-Mail");
//                 RequestBody3 += StrSubstNo('"currency_facility":"%1",', Members."Currency Code");
//                 RequestBody3 += StrSubstNo('"current_balance":"%1",', Loan."Outstanding Balance");
//                 RequestBody3 += StrSubstNo('"date_account_opened":"%1",', DelChr(Format(Members."Registration Date", 0, 9), '=', '-'));
//                 RequestBody3 += StrSubstNo('"days_arrears":"%1",', DaysArrears);
//                 RequestBody3 += StrSubstNo('"deferred_payment_amount":"%1",', '');
//                 RequestBody3 += StrSubstNo('"deferred_payment_date":"%1",', '');
//                 RequestBody3 += StrSubstNo('"disbursement_date":"%1",', DelChr(Format(Loan."Disbursement Date", 0, 9), '=', '-'));
//                 RequestBody3 += StrSubstNo('"dob":"%1",', DelChr(Format(Members."Date of Birth", 0, 9), '=', '-'));
//                 RequestBody3 += StrSubstNo('"employer_name":"%1",', Members."Employer Code");
//                 RequestBody3 += StrSubstNo('"employment_date":"%1",', '');
//                 RequestBody3 += StrSubstNo('"employment_type":"%1",', '');
//                 RequestBody3 += StrSubstNo('"forename1":"%1",', Members."First Name");
//                 RequestBody3 += StrSubstNo('"forename2":"%1",', Members."Last Name");
//                 RequestBody3 += StrSubstNo('"forename3":"%1",', '');
//                 RequestBody4 += StrSubstNo('"gender":"%1",', GenderAcc);
//                 RequestBody4 += StrSubstNo('"group_id":"%1",', Members."Group Account No.");
//                 RequestBody4 += StrSubstNo('"home_telephone_number":"%1",', Members."Phone No.");
//                 RequestBody4 += StrSubstNo('"income_amount":"%1",', IncomeAmount);
//                 RequestBody4 += StrSubstNo('"industry_type":"%1",', Members."Employment / Occupation Detail");
//                 RequestBody4 += StrSubstNo('"installment_amount":"%1",', Loan.Repayment);
//                 RequestBody4 += StrSubstNo('"installment_arrears":"%1",', InstallmentArrears);
//                 RequestBody4 += StrSubstNo('"installment_due_date":"%1",', DelChr(Format(Loan."Expected Date of Completion", 0, 9), '=', '-'));
//                 RequestBody4 += StrSubstNo('"latest_payment_amount":"%1",', '');
//                 RequestBody4 += StrSubstNo('"latest_payment_date":"%1",', DelChr(Format(Loan."Village/Estate", 0, 9), '=', '-'));
//                 RequestBody4 += StrSubstNo('"lenders_branch_code":"%1",', Members."Global Dimension 2 Code");
//                 RequestBody4 += StrSubstNo('"lenders_branch_name":"%1",', Members."Global Dimension 2 Code");
//                 RequestBody4 += StrSubstNo('"lenders_registered_name":"%1",', CompanyInfo.Name);
//                 RequestBody4 += StrSubstNo('"lenders_trading_name":"%1",', CompanyInfo.Name);
//                 RequestBody4 += StrSubstNo('"location_country":"%1",', Members.Nationality);
//                 RequestBody4 += StrSubstNo('"location_town":"%1",', Members.City);
//                 RequestBody4 += StrSubstNo('"marital_status":"%1",', Mstatus);
//                 RequestBody4 += StrSubstNo('"mobile_telephone_number":"%1",', '');
//                 RequestBody4 += StrSubstNo('"nationality":"%1",', Members.Nationality);
//                 RequestBody4 += StrSubstNo('"old_account_number":"%1",', '');
//                 RequestBody4 += StrSubstNo('"original_amount": "%1",', Loan."Approved Amount");
//                 RequestBody4 += StrSubstNo('"other_id_doc_no":"%1",', '');
//                 RequestBody4 += StrSubstNo('"other_id_doc_type": "%1",', '');
//                 RequestBody4 += StrSubstNo('"overdue_balance": "%1",', Loan."Outstanding Bills" - (Loan.Repayment + Loan.Repayment * Loan.Interest * 0.01 / 12));

//                 if InArrears then
//                     RequestBody4 += StrSubstNo('"overdue_date":"%1",', DelChr(Format(RepaymentDate2, 0, 9), '=', '-'))
//                 else
//                     RequestBody4 += StrSubstNo('"overdue_date":"%1",', DelChr(Format(NextRepaymentDate, 0, 9), '=', '-'));

//                 RequestBody4 += StrSubstNo('"passport_country_code":"%1",', '');
//                 RequestBody4 += StrSubstNo('"payment_frequency":"%1",', Loan."Repayment Frequency");
//                 RequestBody4 += StrSubstNo('"physical_address1":"%1",', Members.County);
//                 RequestBody4 += StrSubstNo('"physical_address2":"%1",', Members."Current Address");
//                 RequestBody4 += StrSubstNo('"pin_number": "%1",', Members."P.I.N Number");
//                 RequestBody4 += StrSubstNo('"plot_number": "%1",', '');
//                 RequestBody4 += StrSubstNo('"post_code":"%1",', Members."Post Code");
//                 RequestBody4 += StrSubstNo('"postal_address1":"%1",', Members.County);
//                 RequestBody4 += StrSubstNo('"postal_address2": "%1",', Members."Current Address");
//                 RequestBody4 += StrSubstNo('"postal_location_country": "%1",', Members.Nationality);
//                 RequestBody5 += StrSubstNo('"postal_location_town": "%1",', Members.City);
//                 RequestBody5 += StrSubstNo('"primary_id_doc_no": "%1",', Members."ID No.");
//                 RequestBody5 += StrSubstNo('"primary_id_doc_type": "%1",', '001');
//                 RequestBody5 += StrSubstNo('"prudential_risk_classification": "%1",', Loan."Loans Category-SASRA");
//                 RequestBody5 += StrSubstNo('"repayment_period": "%1",', Loan."Installment Period");
//                 RequestBody5 += StrSubstNo('"residence_type": "%1",', '');
//                 RequestBody5 += StrSubstNo('"secondary_id_doc_no": "%1",', '');
//                 RequestBody5 += StrSubstNo('"secondary_id_doc_type": "%1",', '');
//                 RequestBody5 += StrSubstNo('"security_type": "%1",', 'U');
//                 RequestBody5 += StrSubstNo('"surname": "%1",', Members."Last Name");
//                 RequestBody5 += StrSubstNo('"trading_as": "%1",', Members."Nature of Business");
//                 RequestBody5 += StrSubstNo('"work_telephone_number": "%1",', Members."Mobile Phone No");
//                 RequestBody5 := DelChr(RequestBody5, '>', ',');
//                 RequestBody5 += '}';
//                 RequestBody5 += ']';
//                 RequestBody5 += '}';

//                 Response := CopyStr(RequestBody, 1, 1024) + CopyStr(RequestBody2, 1, 1024) + CopyStr(RequestBody3, 1, 1024) + CopyStr(RequestBody4, 1, 1024) + CopyStr(RequestBody5, 1, 1024);

//                 exit(Response);
//             end;
//         end;
//     end;


//     procedure DailyPayment(Loan: Record Loans; CallbackURL: Text) Response: Text
//     var
//         RequestBody: Text[1024];
//         RequestBody2: Text[1024];
//         RequestBody3: Text[1024];
//         RequestBody4: Text[1024];
//         InstallmentArrears: Integer;
//         DaysArrears: Integer;
//         GenderAcc: Code[10];
//         LoanRepayment: Record "Loan Repayment Schedule";
//         RepayCode1: Integer;
//         CurrCode: Integer;
//         RepaymentDate1: Date;
//         RepaymentDate2: Date;
//         SaccoTrans: Codeunit "Sacco Transactions";
//         NextRepaymentDate: Date;
//         InArrears: Boolean;
//         Mstatus: Code[10];
//         AStatus: Code[10];
//     begin
//         begin
//             Members.Reset;
//             Members.SetRange("No.", Loan."Member No.");
//             if Members.Find('-') then begin

//                 Loan.CalcFields(Loan."Outstanding Balance");

//                 //Arrears Calculation begin
//                 LoanRepayment.Reset;
//                 LoanRepayment.SetRange("Loan No.", Loan."Loan No.");
//                 LoanRepayment.SetFilter("Repayment Date", '%1..%2', CalcDate('-CM', Today), CalcDate('CM', Today));
//                 if LoanRepayment.Find('-') then begin
//                     Evaluate(RepayCode1, LoanRepayment."Repayment Code");
//                     RepaymentDate1 := LoanRepayment."Repayment Date";
//                 end;

//                 LoanRepayment.Reset;
//                 LoanRepayment.SetRange("Loan No.", Loan."Loan No.");
//                 LoanRepayment.SetFilter("Loan Amount", '>=%1', Loan."Outstanding Balance");
//                 if LoanRepayment.Find('-') then begin
//                     Evaluate(CurrCode, LoanRepayment."Repayment Code");
//                     RepaymentDate2 := LoanRepayment."Repayment Date";
//                 end;

//                 //Installments
//                 if (CurrCode - RepayCode1) < 0 then begin
//                     InstallmentArrears := (CurrCode - RepayCode1) * -1;
//                     //Number of days
//                     //  DaysArrears:= SaccoTrans.CalculateDays(RepaymentDate2,TODAY);
//                     //End
//                     InArrears := true;
//                 end else begin
//                     RepaymentDate1 := Today;
//                     if Loan."Repayment Frequency" = Loan."repayment frequency"::Daily then
//                         NextRepaymentDate := CalcDate('1D', RepaymentDate1)
//                     else if Loan."Repayment Frequency" = Loan."repayment frequency"::Weekly then
//                         NextRepaymentDate := CalcDate('1W', RepaymentDate1)
//                     else if Loan."Repayment Frequency" = Loan."repayment frequency"::Monthly then
//                         NextRepaymentDate := CalcDate('1M', RepaymentDate1)
//                     else if Loan."Repayment Frequency" = Loan."repayment frequency"::Quarterly then
//                         NextRepaymentDate := CalcDate('1Q', RepaymentDate1)
//                     else if Loan."Repayment Frequency" = Loan."repayment frequency"::"Bi-Annual" then
//                         NextRepaymentDate := CalcDate('6M', RepaymentDate1)
//                     else if Loan."Repayment Frequency" = Loan."repayment frequency"::Yearly then
//                         NextRepaymentDate := CalcDate('1Y', RepaymentDate1)

//                 end;



//                 //End Arrears

//                 RequestBody += '{';
//                 RequestBody += StrSubstNo('"data_ref": "%1",', 'DP');
//                 RequestBody += StrSubstNo('"institution_ref": "%1",', 'B');
//                 RequestBody += StrSubstNo('"is_final_submission": "%1",', 'true');
//                 RequestBody += StrSubstNo('"submission_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//                 RequestBody += StrSubstNo('"submission_type": "%1",', 'D');
//                 RequestBody += StrSubstNo('"template_version":"%1",', '4');
//                 RequestBody += StrSubstNo('"callback_url":"%1",', CallbackURL);
//                 RequestBody += '"data": [';
//                 RequestBody += '{';
//                 RequestBody += StrSubstNo('"account_number":"%1",', Loan."Disbursement Account No");
//                 if Members."Group Account" then
//                     RequestBody += StrSubstNo('"account_indicator":"%1",', 'J')
//                 else
//                     RequestBody += StrSubstNo('"account_indicator":"%1",', 'S');

//                 RequestBody += StrSubstNo('"client_type":"%1",', 'A');
//                 RequestBody += StrSubstNo('"company_name":"%1",', '');
//                 RequestBody += StrSubstNo('"currency_facility":"%1",', Members."Currency Code");
//                 RequestBody += StrSubstNo('"current_balance":"%1",', Loan."Outstanding Balance");
//                 RequestBody += StrSubstNo('"days_arrears": "%1",', DaysArrears);
//                 RequestBody += StrSubstNo('"forename1":"%1",', Members."First Name");
//                 RequestBody += StrSubstNo('"forename2":"%1",', Members.Name);
//                 RequestBody += StrSubstNo('"forename3":"%1",', Members."Last Name");
//                 RequestBody += StrSubstNo('"installment_arrears":"%1",', InstallmentArrears);
//                 RequestBody += StrSubstNo('"original_amount":"%1",', Loan."Approved Amount");
//                 RequestBody += StrSubstNo('"payment_amount":"%1",', Loan.Repayment);
//                 RequestBody += StrSubstNo('"payment_date":"%1",', DelChr(Format(Loan."Expected Date of Completion", 0, 9), '=', '-'));
//                 RequestBody += StrSubstNo('"primary_id_doc_no":"%1",', Members."ID No.");
//                 RequestBody += StrSubstNo('"primary_id_doc_type":"%1",', '001');
//                 RequestBody += StrSubstNo('"snapshot_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//                 RequestBody += StrSubstNo('"surname":"%1",', Members."Last Name");
//                 RequestBody := DelChr(RequestBody, '>', ',');
//                 RequestBody += '},';
//                 RequestBody += '{';
//                 RequestBody += StrSubstNo('"account_number":"%1",', Loan."Disbursement Account No");
//                 if Members."Group Account" then
//                     RequestBody += StrSubstNo('"account_indicator":"%1",', 'J')
//                 else
//                     RequestBody += StrSubstNo('"account_indicator":"%1",', 'S');

//                 RequestBody += StrSubstNo('"client_type": "%1",', 'A');
//                 RequestBody += StrSubstNo('"company_name": "%1",', '');
//                 RequestBody += StrSubstNo('"currency_facility":"%1",', Members."Currency Code");
//                 RequestBody += StrSubstNo('"current_balance":"%1",', Loan."Outstanding Balance");
//                 RequestBody += StrSubstNo('"days_arrears":"%1",', DaysArrears);
//                 RequestBody += StrSubstNo('"forename1":"%1",', Members."First Name");
//                 RequestBody += StrSubstNo('"forename2":"%1",', Members.Name);
//                 RequestBody += StrSubstNo('"forename3":"%1",', Members."Last Name");
//                 RequestBody2 += StrSubstNo('"installment_arrears":"%1",', InstallmentArrears);
//                 RequestBody2 += StrSubstNo('"original_amount":"%1",', Loan."Approved Amount");
//                 RequestBody2 += StrSubstNo('"payment_amount":"%1",', Loan.Repayment);
//                 RequestBody2 += StrSubstNo('"payment_date":"%1",', DelChr(Format(Loan."Expected Date of Completion", 0, 9), '=', '-'));
//                 RequestBody2 += StrSubstNo('"primary_id_doc_no": "%1",', Members."ID No.");
//                 RequestBody2 += StrSubstNo('"primary_id_doc_type":"%1",', '001');
//                 RequestBody2 += StrSubstNo('"snapshot_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//                 RequestBody2 += StrSubstNo('"surname":"%1",', Members."Last Name");
//                 RequestBody2 := DelChr(RequestBody2, '>', ',');

//                 RequestBody2 += '}';

//                 RequestBody2 += ']';
//                 RequestBody2 += '}';

//                 Response := CopyStr(RequestBody, 1, 1024) + CopyStr(RequestBody2, 1, 1024);
//                 exit(Response);
//             end;
//         end;
//     end;


//     procedure MonthlyCreditApplication(Loan: Record Loans; CallbackURL: Text)
//     var
//         RequestBody: Text[1024];
//         RequestBody2: Text[1024];
//         RequestBody3: Text[1024];
//         RequestBody4: Text[1024];
//     begin
//         begin
//             RequestBody += '{';
//             RequestBody += StrSubstNo('"data_ref": "%1",', 'CA');
//             RequestBody += StrSubstNo('"institution_ref": "%1",', '');
//             RequestBody += StrSubstNo('"is_final_submission": "%1",', 'true');
//             RequestBody += StrSubstNo('"submission_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//             RequestBody += StrSubstNo('"submission_type":"%1",', 'M');
//             RequestBody += StrSubstNo('"template_version":"%1",', '');
//             RequestBody += StrSubstNo('"callback_url":"%1",', '');
//             RequestBody += '"data": [';
//             RequestBody += '{';
//             RequestBody += StrSubstNo('"account_number":"%1",', Loan."Disbursement Account No");
//             RequestBody += StrSubstNo('"application_amount":"%1",', Loan."Approved Amount");
//             RequestBody += StrSubstNo('"application_currency":"%1",', Members."Currency Code");
//             RequestBody += StrSubstNo('"application_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//             if Loan.Status = Loan.Status::Rejected then
//                 RequestBody += StrSubstNo('"application_decline_reason_code":"%1",', '');
//             RequestBody += StrSubstNo('"application_no":"%1",', '');
//             RequestBody += StrSubstNo('"application_status":"%1",', Loan.Status);
//             RequestBody += StrSubstNo('"application_status_date":"%1",', '');
//             RequestBody += StrSubstNo('"application_status_update_reason":"%1",', '');
//             RequestBody += StrSubstNo('"application_type":"%1",', '');
//             RequestBody += StrSubstNo('"client_number":"%1",', Members."No.");
//             RequestBody += StrSubstNo('"facility_application_type":"%1",', '');
//             RequestBody += StrSubstNo('"lenders_branch_code":"%1",', '');
//             RequestBody += StrSubstNo('"lenders_branch_name":"%1",', '');
//             RequestBody += StrSubstNo('"lenders_registered_name":"%1",', '');
//             RequestBody += StrSubstNo('"lenders_trading_name":"%1",', '');
//             RequestBody += StrSubstNo('"loan_term":"%1",', '');
//             RequestBody += StrSubstNo('"other_id_doc_no":"%1",', '');
//             RequestBody += StrSubstNo('"other_id_doc_type":"%1",', '');
//             RequestBody += StrSubstNo('"pin_number":"%1",', '');
//             RequestBody += StrSubstNo('"primary_id_doc_no":"%1",', '');
//             RequestBody += StrSubstNo('"primary_id_doc_type": "%1",', '');
//             RequestBody += StrSubstNo('"product_type":"%1",', '');
//             RequestBody += StrSubstNo('"secondary_id_doc_no":"%1",', '');
//             RequestBody += StrSubstNo('"secondary_id_doc_type":"%1",', '');
//             RequestBody += '}';
//             RequestBody += '{';
//             RequestBody += StrSubstNo('"account_number":"%1",', '');
//             RequestBody += StrSubstNo('"application_amount":"%1",', '');
//             RequestBody += StrSubstNo('"application_currency":"%1",', '');
//             RequestBody += StrSubstNo('"application_date":"%1",', '');
//             RequestBody += StrSubstNo('"application_decline_reason_code":"%1",', '');
//             RequestBody += StrSubstNo('"application_no":"%1",', '');
//             RequestBody += StrSubstNo('"application_status":"%1",', '');
//             RequestBody += StrSubstNo('"application_status_date":"%1",', '');
//             RequestBody += StrSubstNo('"application_status_update_reason": "%1",', '');
//             RequestBody += StrSubstNo('"application_type":"%1",', '');
//             RequestBody += StrSubstNo('"client_number":"%1",', '');
//             RequestBody += StrSubstNo('"facility_application_type":"%1",', '');
//             RequestBody += StrSubstNo('"lenders_branch_code":"%1",', '');
//             RequestBody += StrSubstNo('"lenders_branch_name":"%1",', '');
//             RequestBody += StrSubstNo('"lenders_registered_name":"%1",', '');
//             RequestBody += StrSubstNo('"lenders_trading_name":"%1",', '');
//             RequestBody += StrSubstNo('"loan_term":"%1",', '');
//             RequestBody += StrSubstNo('"other_id_doc_no":"%1",', '');
//             RequestBody += StrSubstNo('"other_id_doc_type":"%1",', '');
//             RequestBody += StrSubstNo(' "pin_number":"%1",', '');
//             RequestBody += StrSubstNo('"primary_id_doc_no":"%1",', '');
//             RequestBody += StrSubstNo('"primary_id_doc_type":"%1",', '');
//             RequestBody += StrSubstNo('"product_type":"%1",', '');
//             RequestBody += StrSubstNo('"secondary_id_doc_no":"%1",', '');
//             RequestBody += StrSubstNo('"secondary_id_doc_type":"%1",', '');
//             RequestBody += '}';
//             RequestBody += ']';
//             RequestBody += '}';
//         end;
//     end;


//     procedure MonthlyNonIndividualConsumerAccount()
//     var
//         RequestBody: Text[1024];
//     begin
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"data_ref":"%1",', 'CI');
//         RequestBody += StrSubstNo('"institution_ref":"%1",', '');
//         RequestBody += StrSubstNo('"is_final_submission":"%1",', 'true');
//         RequestBody += StrSubstNo('"submission_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//         RequestBody += StrSubstNo('"submission_type":"%1",', 'M');
//         RequestBody += StrSubstNo('"template_version":"%1",', '');
//         RequestBody += StrSubstNo('"callback_url":"%1",', '');
//         RequestBody += '"data": [';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"account_closure_reason":"%1",', '');
//         RequestBody += StrSubstNo('"account_holder_type":"%1",', '');
//         RequestBody += StrSubstNo('"account_indicator":"%1",', '');
//         RequestBody += StrSubstNo('"account_number":"%1",', '');
//         RequestBody += StrSubstNo('"account_product_type":"%1",', '');
//         RequestBody += StrSubstNo('"account_status":"%1",', '');
//         RequestBody += StrSubstNo('"account_status_date":"%1",', '');
//         RequestBody += StrSubstNo('"current_balance_kes":"%1",', '');
//         RequestBody += StrSubstNo(' "annual_turnover_band":"%1",', '');
//         RequestBody += StrSubstNo('"client_number":"%1",', '');
//         RequestBody += StrSubstNo('"company_type":"%1",', '');
//         RequestBody += StrSubstNo('"country":"%1",', '');
//         RequestBody += StrSubstNo('"currency_facility":"%1",', '');
//         RequestBody += StrSubstNo('"current_balance":"%1",', '');
//         RequestBody += StrSubstNo('"date_account_opened":"%1",', '');
//         RequestBody += StrSubstNo('"days_arrears":"%1",', '');
//         RequestBody += StrSubstNo('"deferred_payment_amount":"%1",', '');
//         RequestBody += StrSubstNo('"deferred_payment_date":"%1",', '');
//         RequestBody += StrSubstNo('"disbursement_date":"%1",', '');
//         RequestBody += StrSubstNo('"industry_code":"%1",', '');
//         RequestBody += StrSubstNo('"installment_amount":"%1",', '');
//         RequestBody += StrSubstNo('"installment_arrears":"%1",', '');
//         RequestBody += StrSubstNo('"installment_due_date":"%1",', '');
//         RequestBody += StrSubstNo('"latest_payment_amount":"%1",', '');
//         RequestBody += StrSubstNo('"latest_payment_date":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_branch_code":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_branch_name":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_registered_name":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_trading_name":"%1",', '');
//         RequestBody += StrSubstNo('"main_telephone_number":"%1",', '');
//         RequestBody += StrSubstNo('"nationality":"%1",', '');
//         RequestBody += StrSubstNo('"number_of_shares":"%1",', '');
//         RequestBody += StrSubstNo('"original_amount":"%1",', '');
//         RequestBody += StrSubstNo('"other_telephone_number":"%1",', '');
//         RequestBody += StrSubstNo('"overdue_balance":"%1",', '');
//         RequestBody += StrSubstNo('"overdue_date":"%1",', '');
//         RequestBody += StrSubstNo('"payment_frequency":"%1",', '');
//         RequestBody += StrSubstNo('"performing_npl_indicator":"%1",', '');
//         RequestBody += StrSubstNo('"physical_address1":"%1",', '');
//         RequestBody += StrSubstNo('"physical_address2":"%1",', '');
//         RequestBody += StrSubstNo('"physical_location_country":"%1",', '');
//         RequestBody += StrSubstNo('"physical_location_town":"%1",', '');
//         RequestBody += StrSubstNo('"pin_number":"%1",', '');
//         RequestBody += StrSubstNo('"plot_number":"%1",', '');
//         RequestBody += StrSubstNo('"post_code":"%1",', '');
//         RequestBody += StrSubstNo('"postal_address1":"%1",', '');
//         RequestBody += StrSubstNo('"postal_address2":"%1",', '');
//         RequestBody += StrSubstNo('"previous_registration_number":"%1",', '');
//         RequestBody += StrSubstNo('"registered_name":"%1",', '');
//         RequestBody += StrSubstNo('"registration_date":"%1",', '');
//         RequestBody += StrSubstNo('"registration_number":"%1",', '');
//         RequestBody += StrSubstNo('"repayment_period":"%1",', '');
//         RequestBody += StrSubstNo('"security_type":"%1",', '');
//         RequestBody += StrSubstNo('"town":"%1",', '');
//         RequestBody += StrSubstNo('"trading_name":"%1",', '');
//         RequestBody += StrSubstNo('"trading_status":"%1",', '');
//         RequestBody += StrSubstNo('"trading_status_date":"%1",', '');
//         RequestBody += StrSubstNo('"vat_number":"%1",', 'string');
//         RequestBody += '}';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"account_closure_reason":"%1",', '');
//         RequestBody += StrSubstNo('"account_holder_type":"%1",', '');
//         RequestBody += StrSubstNo('"account_indicator":"%1",', '');
//         RequestBody += StrSubstNo('"account_number":"%1",', '');
//         RequestBody += StrSubstNo('"account_product_type":"%1",', '');
//         RequestBody += StrSubstNo('"account_status":"%1",', '');
//         RequestBody += StrSubstNo('"account_status_date":"%1",', '');
//         RequestBody += StrSubstNo('"current_balance_kes":"%1",', '');
//         RequestBody += StrSubstNo('"annual_turnover_band":"%1",', '');
//         RequestBody += StrSubstNo('"client_number":"%1",', '');
//         RequestBody += StrSubstNo('"company_type":"%1",', '');
//         RequestBody += StrSubstNo('"country":"%1",', '');
//         RequestBody += StrSubstNo('"currency_facility":"%1",', '');
//         RequestBody += StrSubstNo('"current_balance":"%1",', '');
//         RequestBody += StrSubstNo('"date_account_opened":"%1",', '');
//         RequestBody += StrSubstNo('"days_arrears":"%1",', '');
//         RequestBody += StrSubstNo('"deferred_payment_amount":"%1",', '');
//         RequestBody += StrSubstNo('"deferred_payment_date":"%1",', '');
//         RequestBody += StrSubstNo('"disbursement_date":"%1",', '');
//         RequestBody += StrSubstNo('"industry_code":"%1",', '');
//         RequestBody += StrSubstNo('"installment_amount":"%1",', '');
//         RequestBody += StrSubstNo('"installment_arrears":"%1",', '');
//         RequestBody += StrSubstNo('"installment_due_date":"%1",', '');
//         RequestBody += StrSubstNo('"latest_payment_amount":"%1",', '');
//         RequestBody += StrSubstNo('"latest_payment_date":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_branch_code":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_branch_name":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_registered_name":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_trading_name":"%1",', '');
//         RequestBody += StrSubstNo('"main_telephone_number":"%1",', '');
//         RequestBody += StrSubstNo('"nationality":"%1",', '');
//         RequestBody += StrSubstNo('"number_of_shares":"%1",', '');
//         RequestBody += StrSubstNo('"original_amount":"%1",', '');
//         RequestBody += StrSubstNo('"other_telephone_number":"%1",', '');
//         RequestBody += StrSubstNo('"overdue_balance":"%1",', '');
//         RequestBody += StrSubstNo('"overdue_date":"%1",', '');
//         RequestBody += StrSubstNo('"payment_frequency":"%1",', '');
//         RequestBody += StrSubstNo('"performing_npl_indicator":"%1",', '');
//         RequestBody += StrSubstNo('"physical_address1":"%1",', '');
//         RequestBody += StrSubstNo('"physical_address2":"%1",', '');
//         RequestBody += StrSubstNo('"physical_location_country":"%1",', '');
//         RequestBody += StrSubstNo('"physical_location_town":"%1",', '');
//         RequestBody += StrSubstNo('"pin_number":"%1",', '');
//         RequestBody += StrSubstNo('"plot_number":"%1",', '');
//         RequestBody += StrSubstNo('"post_code":"%1",', '');
//         RequestBody += StrSubstNo('"postal_address1":"%1",', '');
//         RequestBody += StrSubstNo('"postal_address2":"%1",', '');
//         RequestBody += StrSubstNo('"previous_registration_number":"%1",', '');
//         RequestBody += StrSubstNo('"registered_name":"%1",', '');
//         RequestBody += StrSubstNo('"registration_date":"%1",', '');
//         RequestBody += StrSubstNo('"registration_number":"%1",', '');
//         RequestBody += StrSubstNo('"repayment_period":"%1",', '');
//         RequestBody += StrSubstNo('"security_type":"%1",', '');
//         RequestBody += StrSubstNo('"town":"%1",', '');
//         RequestBody += StrSubstNo('"trading_name":"%1",', '');
//         RequestBody += StrSubstNo('"trading_status":"%1",', '');
//         RequestBody += StrSubstNo('"trading_status_date":"%1",', '');
//         RequestBody += StrSubstNo('"vat_number":"%1",', '');
//         RequestBody += '}';
//         RequestBody += ']';
//         RequestBody += '}';
//     end;


//     procedure MonthlyCollateralRegister()
//     var
//         RequestBody: Text[1024];
//     begin
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"data_ref:"%1",', 'CR');
//         RequestBody += StrSubstNo('"institution_ref:"%1",', '');
//         RequestBody += StrSubstNo('"is_final_submission":"%1",', 'true');
//         RequestBody += StrSubstNo('"submission_date:"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//         RequestBody += StrSubstNo('"submission_type:"%1",', 'M');
//         RequestBody += StrSubstNo('"template_version:"%1",', '');
//         RequestBody += StrSubstNo('"callback_url:"%1",', '');
//         RequestBody += '"data": [';
//         RequestBody += '{';
//         RequestBody += StrSubstNo(' "account_number":"%1",', '');
//         RequestBody += StrSubstNo('"client_number":"%1",', '');
//         RequestBody += StrSubstNo('"collateral_currency":"%1",', '');
//         RequestBody += StrSubstNo('"collateral_expiry_date":"%1",', '');
//         RequestBody += StrSubstNo('"collateral_forced_sale_value":"%1",', '');
//         RequestBody += StrSubstNo('"collateral_reference_number":"%1",', '');
//         RequestBody += StrSubstNo('"collateral_type":"%1",', '');
//         RequestBody += StrSubstNo('"collateral_valuation_amount":"%1",', '');
//         RequestBody += StrSubstNo('"last_evaluation_date":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_branch_code":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_branch_name":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_registered_name":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_trading_name":"%1",', '');
//         RequestBody += StrSubstNo('"multiple_shared_collateral":"%1",', '');
//         RequestBody += StrSubstNo('"next_value_date":"%1",', '');
//         RequestBody += StrSubstNo('"other_id_doc_no":"%1",', '');
//         RequestBody += StrSubstNo('"other_id_doc_type":"%1",', '');
//         RequestBody += StrSubstNo('"pin_number":"%1",', '');
//         RequestBody += StrSubstNo('"portion_shared_collateral":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_no":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_type":"%1",', '');
//         RequestBody += StrSubstNo('"recovery_type":"%1",', '');
//         RequestBody += StrSubstNo(' "secondary_id_doc_no":"%1",', '');
//         RequestBody += StrSubstNo('"secondary_id_doc_type":"%1",', '');
//         RequestBody += StrSubstNo('"shared_collateral":"%1",', '');
//         RequestBody += StrSubstNo('"vat_number":"%1",', '');
//         RequestBody += '}';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"account_number":"%1",', '');
//         RequestBody += StrSubstNo('"client_number":"%1",', '');
//         RequestBody += StrSubstNo('"collateral_currency":"%1",', '');
//         RequestBody += StrSubstNo('"collateral_expiry_date":"%1",', '');
//         RequestBody += StrSubstNo('"collateral_forced_sale_value":"%1",', '');
//         RequestBody += StrSubstNo('"collateral_reference_number":"%1",', '');
//         RequestBody += StrSubstNo('"collateral_type":"%1",', '');
//         RequestBody += StrSubstNo('"collateral_valuation_amount":"%1",', '');
//         RequestBody += StrSubstNo('"last_evaluation_date":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_branch_code":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_branch_name":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_registered_name":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_trading_name":"%1",', '');
//         RequestBody += StrSubstNo('"multiple_shared_collateral":"%1",', '');
//         RequestBody += StrSubstNo('"next_value_date":"%1",', '');
//         RequestBody += StrSubstNo('"other_id_doc_no":"%1",', '');
//         RequestBody += StrSubstNo('"other_id_doc_type":"%1",', '');
//         RequestBody += StrSubstNo('"pin_number":"%1",', '');
//         RequestBody += StrSubstNo('"portion_shared_collateral":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_no":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_type":"%1",', '');
//         RequestBody += StrSubstNo('"recovery_type":"%1",', '');
//         RequestBody += StrSubstNo('"secondary_id_doc_no":"%1",', '');
//         RequestBody += StrSubstNo('"secondary_id_doc_type":"%1",', '');
//         RequestBody += StrSubstNo('"shared_collateral":"%1",', '');
//         RequestBody += StrSubstNo('"vat_number":"%1",', '');
//         RequestBody += '}';
//         RequestBody += ']';
//         RequestBody += '}';
//     end;


//     procedure MontlyStakeholderInformation()
//     var
//         RequestBody: Text[1024];
//     begin
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"data_ref":"%1",', 'SI');
//         RequestBody += StrSubstNo('"institution_ref":"%1",', '');
//         RequestBody += StrSubstNo('"is_final_submission":"%1",', 'true');
//         RequestBody += StrSubstNo('"submission_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//         RequestBody += StrSubstNo('"submission_type":"%1",', 'M');
//         RequestBody += StrSubstNo('"template_version":"%1",', '');
//         RequestBody += StrSubstNo('"callback_url":"%1",', '');
//         RequestBody += '"data": [';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"account_number":"%1",', '');
//         RequestBody += StrSubstNo('"client_number":"%1",', '');
//         RequestBody += StrSubstNo('"company_registration_number":"%1",', '');
//         RequestBody += StrSubstNo('"country":"%1",', '');
//         RequestBody += StrSubstNo('"dob_or_date_of_reg":"%1",', '');
//         RequestBody += StrSubstNo('"email":"%1",', '');
//         RequestBody += StrSubstNo('"forename1":"%1",', '');
//         RequestBody += StrSubstNo('"forename2":"%1",', '');
//         RequestBody += StrSubstNo('"forename3":"%1",', '');
//         RequestBody += StrSubstNo('"gender":"%1",', '');
//         RequestBody += StrSubstNo('"home_telephone_number":"%1",', '');
//         RequestBody += StrSubstNo('"mobile_telephone_number":"%1",', '');
//         RequestBody += StrSubstNo('"nationality":"%1",', '');
//         RequestBody += StrSubstNo('"other_id_doc_no":"%1",', '');
//         RequestBody += StrSubstNo('"other_id_doc_type":"%1",', '');
//         RequestBody += StrSubstNo('"percent_shares_in_company":"%1",', '');
//         RequestBody += StrSubstNo('"physical_address1":"%1",', '');
//         RequestBody += StrSubstNo('"physical_address2":"%1",', '');
//         RequestBody += StrSubstNo('"physical_address3":"%1",', '');
//         RequestBody += StrSubstNo('"physical_location_country":"%1",', '');
//         RequestBody += StrSubstNo('"physical_location_town":"%1",', '');
//         RequestBody += StrSubstNo('"pin_number":"%1",', '');
//         RequestBody += StrSubstNo('"plot_number":"%1",', '');
//         RequestBody += StrSubstNo('"post_code":"%1",', '');
//         RequestBody += StrSubstNo('"postal_address1":"%1",', '');
//         RequestBody += StrSubstNo('"postal_address2":"%1",', '');
//         RequestBody += StrSubstNo('"previous_registration_number":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_no":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_type":"%1",', '');
//         RequestBody += StrSubstNo('"salutation":"%1",', '');
//         RequestBody += StrSubstNo('"secondary_id_doc_no":"%1",', '');
//         RequestBody += StrSubstNo('"secondary_id_doc_type":"%1",', '');
//         RequestBody += StrSubstNo('"stakeholder_type":"%1",', '');
//         RequestBody += StrSubstNo('"surname":"%1",', '');
//         RequestBody += StrSubstNo('"town":"%1",', '');
//         RequestBody += StrSubstNo('"vat_number":"%1",', '');
//         RequestBody += StrSubstNo('"work_telephone_number":"%1",', '');
//         RequestBody += '}';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"account_number":"%1",', '');
//         RequestBody += StrSubstNo('"client_number":"%1",', '');
//         RequestBody += StrSubstNo('"company_registration_number":"%1",', '');
//         RequestBody += StrSubstNo('"country":"%1",', '');
//         RequestBody += StrSubstNo('"dob_or_date_of_reg":"%1",', '');
//         RequestBody += StrSubstNo('"email":"%1",', '');
//         RequestBody += StrSubstNo('"forename1":"%1",', '');
//         RequestBody += StrSubstNo('"forename2":"%1",', '');
//         RequestBody += StrSubstNo('"forename3":"%1",', '');
//         RequestBody += StrSubstNo('"gender":"%1",', '');
//         RequestBody += StrSubstNo('"home_telephone_number":"%1",', '');
//         RequestBody += StrSubstNo('"mobile_telephone_number":"%1",', '');
//         RequestBody += StrSubstNo('"nationality":"%1",', '');
//         RequestBody += StrSubstNo('"other_id_doc_no":"%1",', '');
//         RequestBody += StrSubstNo('"other_id_doc_type":"%1",', '');
//         RequestBody += StrSubstNo('"percent_shares_in_company":"%1",', '');
//         RequestBody += StrSubstNo('"physical_address1":"%1",', '');
//         RequestBody += StrSubstNo('"physical_address2":"%1",', '');
//         RequestBody += StrSubstNo('"physical_address3":"%1",', '');
//         RequestBody += StrSubstNo('"physical_location_country":"%1",', '');
//         RequestBody += StrSubstNo('"physical_location_town":"%1",', '');
//         RequestBody += StrSubstNo('"pin_number":"%1",', '');
//         RequestBody += StrSubstNo('"plot_number":"%1",', '');
//         RequestBody += StrSubstNo('"post_code":"%1",', '');
//         RequestBody += StrSubstNo('"postal_address1":"%1",', '');
//         RequestBody += StrSubstNo('"postal_address2":"%1",', '');
//         RequestBody += StrSubstNo('"previous_registration_number":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_no":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_type":"%1",', '');
//         RequestBody += StrSubstNo('"salutation":"%1",', '');
//         RequestBody += StrSubstNo('"secondary_id_doc_no":"%1",', '');
//         RequestBody += StrSubstNo('"secondary_id_doc_type":"%1",', '');
//         RequestBody += StrSubstNo('"stakeholder_type":"%1",', '');
//         RequestBody += StrSubstNo('"surname":"%1",', '');
//         RequestBody += StrSubstNo('"town":"%1",', '');
//         RequestBody += StrSubstNo('"vat_number":"%1",', '');
//         RequestBody += StrSubstNo('"work_telephone_number":"%1",', '');
//         RequestBody += '}';
//         RequestBody += ']';
//         RequestBody += '}';
//     end;


//     procedure MontlyGuarantorInformation()
//     var
//         RequestBody: Text[1024];
//     begin
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"data_ref":"%1",', 'GI');
//         RequestBody += StrSubstNo('"institution_ref":"%1",', '');
//         RequestBody += StrSubstNo('"is_final_submission":"%1",', 'true');
//         RequestBody += StrSubstNo('"submission_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//         RequestBody += StrSubstNo('"submission_type":"%1",', 'M');
//         RequestBody += StrSubstNo('"template_version":"%1",', '');
//         RequestBody += StrSubstNo('"callback_url":"%1",', '');
//         RequestBody += '"data": [';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"account_number":"%1",', '');
//         RequestBody += StrSubstNo('"client_number":"%1",', '');
//         RequestBody += StrSubstNo('"country":"%1",', '');
//         RequestBody += StrSubstNo('"dob_or_reg_date":"%1",', '');
//         RequestBody += StrSubstNo('"employee_name":"%1",', '');
//         RequestBody += StrSubstNo('"employment_type":"%1",', '');
//         RequestBody += StrSubstNo('"forename1":"%1",', '');
//         RequestBody += StrSubstNo('"forename2":"%1",', '');
//         RequestBody += StrSubstNo('"forename3":"%1",', '');
//         RequestBody += StrSubstNo('"gender":"%1",', '');
//         RequestBody += StrSubstNo('"group_name":"%1",', '');
//         RequestBody += StrSubstNo('"guarantee_limit":"%1",', '');
//         RequestBody += StrSubstNo('"guarantee_type":"%1",', '');
//         RequestBody += StrSubstNo('"guarantor_relationship":"%1",', '');
//         RequestBody += StrSubstNo('"home_telephone_number":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_branch_code":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_branch_name":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_registered_name":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_trading_name":"%1",', '');
//         RequestBody += StrSubstNo('"marital_status":"%1",', '');
//         RequestBody += StrSubstNo('"mobile_telephone_number":"%1",', '');
//         RequestBody += StrSubstNo('"nationality":"%1",', '');
//         RequestBody += StrSubstNo('"other_id_doc_no":"%1",', '');
//         RequestBody += StrSubstNo('"other_id_doc_type":"%1",', '');
//         RequestBody += StrSubstNo('"physical_address1":"%1",', '');
//         RequestBody += StrSubstNo('"physical_address2":"%1",', '');
//         RequestBody += StrSubstNo('"physical_location_country":"%1",', '');
//         RequestBody += StrSubstNo('"physical_location_town":"%1",', '');
//         RequestBody += StrSubstNo('"plot_number":"%1",', '');
//         RequestBody += StrSubstNo('"post_code":"%1",', '');
//         RequestBody += StrSubstNo('"postal_address1":"%1",', '');
//         RequestBody += StrSubstNo('"postal_address2":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_no":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_type":"%1",', '');
//         RequestBody += StrSubstNo('"salary_band":"%1",', '');
//         RequestBody += StrSubstNo('"secondary_id_doc_no":"%1",', '');
//         RequestBody += StrSubstNo('"secondary_id_doc_type":"%1",', '');
//         RequestBody += StrSubstNo('"surname":"%1",', '');
//         RequestBody += StrSubstNo('"town":"%1",', '');
//         RequestBody += StrSubstNo('"work_telephone_number":"%1",', '');
//         RequestBody += '}';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"account_number":"%1",', '');
//         RequestBody += StrSubstNo('"client_number":"%1",', '');
//         RequestBody += StrSubstNo('"country":"%1",', '');
//         RequestBody += StrSubstNo('"dob_or_reg_date":"%1",', '');
//         RequestBody += StrSubstNo('"employee_name":"%1",', '');
//         RequestBody += StrSubstNo('"employment_type":"%1",', '');
//         RequestBody += StrSubstNo('"forename1":"%1",', '');
//         RequestBody += StrSubstNo('"forename2":"%1",', '');
//         RequestBody += StrSubstNo('"forename3":"%1",', '');
//         RequestBody += StrSubstNo('"gender":"%1",', '');
//         RequestBody += StrSubstNo('"group_name":"%1",', '');
//         RequestBody += StrSubstNo('"guarantee_limit":"%1",', '');
//         RequestBody += StrSubstNo('"guarantee_type":"%1",', '');
//         RequestBody += StrSubstNo('"guarantor_relationship":"%1",', '');
//         RequestBody += StrSubstNo('"home_telephone_number":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_branch_code":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_branch_name":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_registered_name":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_trading_name":"%1",', '');
//         RequestBody += StrSubstNo('"marital_status":"%1",', '');
//         RequestBody += StrSubstNo('"mobile_telephone_number":"%1",', '');
//         RequestBody += StrSubstNo('"nationality":"%1",', '');
//         RequestBody += StrSubstNo('"other_id_doc_no":"%1",', '');
//         RequestBody += StrSubstNo('"other_id_doc_type":"%1",', '');
//         RequestBody += StrSubstNo('"physical_address1":"%1",', '');
//         RequestBody += StrSubstNo('"physical_address2":"%1",', '');
//         RequestBody += StrSubstNo('"physical_location_country":"%1",', '');
//         RequestBody += StrSubstNo('"physical_location_town":"%1",', '');
//         RequestBody += StrSubstNo('"plot_number":"%1",', '');
//         RequestBody += StrSubstNo('"post_code":"%1",', '');
//         RequestBody += StrSubstNo('"postal_address1":"%1",', '');
//         RequestBody += StrSubstNo('"postal_address2":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_no":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_type":"%1",', '');
//         RequestBody += StrSubstNo('"salary_band":"%1",', '');
//         RequestBody += StrSubstNo('"secondary_id_doc_no":"%1",', '');
//         RequestBody += StrSubstNo('"secondary_id_doc_type":"%1",', '');
//         RequestBody += StrSubstNo('"surname":"%1",', '');
//         RequestBody += StrSubstNo('"town":"%1",', '');
//         RequestBody += StrSubstNo('"work_telephone_number":"%1",', '');
//         RequestBody += '}';
//         RequestBody += ']';
//         RequestBody += '}';
//     end;


//     procedure MonthlyBouncedChequeInformation()
//     var
//         RequestBody: Text[1024];
//     begin
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"data_ref":"%1",', 'BC');
//         RequestBody += StrSubstNo('"institution_ref":"%1",', '');
//         RequestBody += StrSubstNo('"is_final_submission":"%1",', 'true');
//         RequestBody += StrSubstNo('"submission_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//         RequestBody += StrSubstNo('"submission_type":"%1",', 'M');
//         RequestBody += StrSubstNo('"template_version":"%1",', '');
//         RequestBody += StrSubstNo('"callback_url":"%1",', '');
//         RequestBody += '"data": [';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"account_number":"%1",', '');
//         RequestBody += StrSubstNo('"account_status":"%1",', '');
//         RequestBody += StrSubstNo('"branch_code_on_cheque":"%1",', '');
//         RequestBody += StrSubstNo('"cheque_account_type":"%1",', '');
//         RequestBody += StrSubstNo('"cheque_amount":"%1",', '');
//         RequestBody += StrSubstNo('"cheque_bounce_date":"%1",', '');
//         RequestBody += StrSubstNo('"cheque_bounce_reason_code":"%1",', '');
//         RequestBody += StrSubstNo('"cheque_currency":"%1",', '');
//         RequestBody += StrSubstNo('"cheque_date":"%1",', '');
//         RequestBody += StrSubstNo('"cheque_number":"%1",', '');
//         RequestBody += StrSubstNo('"client_number":"%1",', '');
//         RequestBody += '}';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"account_number":"%1",', '');
//         RequestBody += StrSubstNo('"account_status":"%1",', '');
//         RequestBody += StrSubstNo('"branch_code_on_cheque":"%1",', '');
//         RequestBody += StrSubstNo('"cheque_account_type":"%1",', '');
//         RequestBody += StrSubstNo('"cheque_amount":"%1",', '');
//         RequestBody += StrSubstNo('"cheque_bounce_date":"%1",', '');
//         RequestBody += StrSubstNo('"cheque_bounce_reason_code":"%1",', '');
//         RequestBody += StrSubstNo('"cheque_currency":"%1",', '');
//         RequestBody += StrSubstNo('"cheque_date":"%1",', '');
//         RequestBody += StrSubstNo('"cheque_number":"%1",', '');
//         RequestBody += StrSubstNo('"client_number":"%1",', '');
//         RequestBody += '}';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"account_number":"%1",', '');
//         RequestBody += StrSubstNo('"account_status":"%1",', '');
//         RequestBody += StrSubstNo('"branch_code_on_cheque":"%1",', '');
//         RequestBody += StrSubstNo('"cheque_account_type":"%1",', '');
//         RequestBody += StrSubstNo('"cheque_amount":"%1",', '');
//         RequestBody += StrSubstNo('"cheque_bounce_date":"%1",', '');
//         RequestBody += StrSubstNo('"cheque_bounce_reason_code":"%1",', '');
//         RequestBody += StrSubstNo('"cheque_currency":"%1",', '');
//         RequestBody += StrSubstNo('"cheque_date":"%1",', '');
//         RequestBody += StrSubstNo('"cheque_number":"%1",', '');
//         RequestBody += StrSubstNo('"client_number":"%1",', '');
//         RequestBody += '}';
//         RequestBody += ']';
//         RequestBody += '}';
//     end;


//     procedure MonthlyFraudulentActivity()
//     var
//         RequestBody: Text[1024];
//     begin
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"data_ref":"%1",', 'FA');
//         RequestBody += StrSubstNo('"institution_ref":"%1",', '');
//         RequestBody += StrSubstNo('"is_final_submission"":"%1",', 'true');
//         RequestBody += StrSubstNo('"submission_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//         RequestBody += StrSubstNo('"submission_type":"%1",', 'M');
//         RequestBody += StrSubstNo('"template_version":"%1",', '');
//         RequestBody += StrSubstNo('"callback_url":"%1",', '');
//         RequestBody += '"data": [';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"account_number":"%1",', '');
//         RequestBody += StrSubstNo('"amount":"%1",', '');
//         RequestBody += StrSubstNo('"client_number":"%1",', '');
//         RequestBody += StrSubstNo('"currency_code":"%1",', '');
//         RequestBody += StrSubstNo('"forensic_information":"%1",', '');
//         RequestBody += StrSubstNo('"fraud_incident_date":"%1",', '');
//         RequestBody += StrSubstNo('"fraud_report_date":"%1",', '');
//         RequestBody += StrSubstNo('"fraud_status":"%1",', '');
//         RequestBody += StrSubstNo('"fraud_type":"%1",', '');
//         RequestBody += StrSubstNo('"incident_details":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_branch_code":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_branch_name":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_registered_name":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_trading_name":"%1",', '');
//         RequestBody += StrSubstNo('"loss_amount":"%1",', '');
//         RequestBody += '}';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"account_number":"%1",', '');
//         RequestBody += StrSubstNo('"amount":"%1",', '');
//         RequestBody += StrSubstNo('"client_number":"%1",', '');
//         RequestBody += StrSubstNo('"currency_code":"%1",', '');
//         RequestBody += StrSubstNo('"forensic_information":"%1",', '');
//         RequestBody += StrSubstNo('"fraud_incident_date":"%1",', '');
//         RequestBody += StrSubstNo('"fraud_report_date":"%1",', '');
//         RequestBody += StrSubstNo('"fraud_status":"%1",', '');
//         RequestBody += StrSubstNo('"fraud_type":"%1",', '');
//         RequestBody += StrSubstNo('"incident_details":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_branch_code":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_branch_name":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_registered_name":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_trading_name":"%1",', '');
//         RequestBody += StrSubstNo('"loss_amount":"%1",', '');
//         RequestBody += '}';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"account_number":"%1",', '');
//         RequestBody += StrSubstNo('"amount":"%1",', '');
//         RequestBody += StrSubstNo('"client_number":"%1",', '');
//         RequestBody += StrSubstNo('"currency_code":"%1",', '');
//         RequestBody += StrSubstNo('"forensic_information":"%1",', '');
//         RequestBody += StrSubstNo('"fraud_incident_date":"%1",', '');
//         RequestBody += StrSubstNo('"fraud_report_date":"%1",', '');
//         RequestBody += StrSubstNo('"fraud_status":"%1",', '');
//         RequestBody += StrSubstNo('"fraud_type":"%1",', '');
//         RequestBody += StrSubstNo('"incident_details":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_branch_code":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_branch_name":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_registered_name":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_trading_name":"%1",', '');
//         RequestBody += StrSubstNo('"loss_amount":"%1",', '');
//         RequestBody += '}';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"account_number":"%1",', '');
//         RequestBody += StrSubstNo('"amount":"%1",', '');
//         RequestBody += StrSubstNo('"client_number":"%1",', '');
//         RequestBody += StrSubstNo('"currency_code":"%1",', '');
//         RequestBody += StrSubstNo('"forensic_information":"%1",', '');
//         RequestBody += StrSubstNo('"fraud_incident_date":"%1",', '');
//         RequestBody += StrSubstNo('"fraud_report_date":"%1",', '');
//         RequestBody += StrSubstNo('"fraud_status":"%1",', '');
//         RequestBody += StrSubstNo('"fraud_type":"%1",', '');
//         RequestBody += StrSubstNo('"incident_details":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_branch_code":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_branch_name":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_registered_name":"%1",', '');
//         RequestBody += StrSubstNo('"lenders_trading_name":"%1",', '');
//         RequestBody += StrSubstNo('"loss_amount":"%1",', '');
//         RequestBody += '}';
//         RequestBody += ']';
//         RequestBody += '}';
//     end;


//     procedure DailyMobileFacilities()
//     var
//         RequestBody: Text[1024];
//     begin
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"data_ref":"%1",', 'MF');
//         RequestBody += StrSubstNo('"institution_ref":"%1",', '');
//         RequestBody += StrSubstNo('"is_final_submission":"%1",', 'true');
//         RequestBody += StrSubstNo('"submission_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//         RequestBody += StrSubstNo('"submission_type":"%1",', 'D');
//         RequestBody += StrSubstNo('"template_version":"%1",', '4');
//         RequestBody += StrSubstNo('"callback_url":"%1",', '');
//         RequestBody += '"data": [';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"account_number":"%1",', '');
//         RequestBody += StrSubstNo('"account_product_type":"%1",', '');
//         RequestBody += StrSubstNo('"account_status":"%1",', '');
//         RequestBody += StrSubstNo('"account_status_date":"%1",', '');
//         RequestBody += StrSubstNo('"current_balance_kes":"%1",', '');
//         RequestBody += StrSubstNo('"client_number":"%1",', '');
//         RequestBody += StrSubstNo('"currency_facility":"%1",', '');
//         RequestBody += StrSubstNo('"current_balance":"%1",', '');
//         RequestBody += StrSubstNo('"days_arrears":"%1",', '');
//         RequestBody += StrSubstNo('"disbursement_date":"%1",', '');
//         RequestBody += StrSubstNo('"dob":"%1",', '');
//         RequestBody += StrSubstNo('"forename1":"%1",', '');
//         RequestBody += StrSubstNo('"forename2":"%1",', '');
//         RequestBody += StrSubstNo('"forename3":"%1",', '');
//         RequestBody += StrSubstNo('"gender":"%1",', '');
//         RequestBody += StrSubstNo('"installment_amount":"%1",', '');
//         RequestBody += StrSubstNo('"installment_arrears":"%1",', '');
//         RequestBody += StrSubstNo('"installment_due_date":"%1",', '');
//         RequestBody += StrSubstNo('"latest_payment_amount":"%1",', '');
//         RequestBody += StrSubstNo('"latest_payment_date":"%1",', '');
//         RequestBody += StrSubstNo('"mobile_telephone_number":"%1",', '');
//         RequestBody += StrSubstNo('"nationality":"%1",', '');
//         RequestBody += StrSubstNo('"original_amount":"%1",', '');
//         RequestBody += StrSubstNo('"overdue_balance":"%1",', '');
//         RequestBody += StrSubstNo('"overdue_date":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_no":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_type":"%1",', '');
//         RequestBody += StrSubstNo('"prudential_risk_classification":"%1",', '');
//         RequestBody += StrSubstNo('"repayment_period":"%1",', '');
//         RequestBody += StrSubstNo('"surname":"%1",', '');
//         RequestBody += StrSubstNo('"trading_as":"%1",', '');
//         RequestBody += '}';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"account_number":"%1",', '');
//         RequestBody += StrSubstNo('"account_product_type":"%1",', '');
//         RequestBody += StrSubstNo('"account_status":"%1",', '');
//         RequestBody += StrSubstNo('"account_status_date":"%1",', '');
//         RequestBody += StrSubstNo('"current_balance_kes":"%1",', '');
//         RequestBody += StrSubstNo('"client_number":"%1",', '');
//         RequestBody += StrSubstNo('"currency_facility":"%1",', '');
//         RequestBody += StrSubstNo('"current_balance":"%1",', '');
//         RequestBody += StrSubstNo('"days_arrears":"%1",', '');
//         RequestBody += StrSubstNo('"disbursement_date":"%1",', '');
//         RequestBody += StrSubstNo('"dob":"%1",', '');
//         RequestBody += StrSubstNo('"forename1":"%1",', '');
//         RequestBody += StrSubstNo('"forename2":"%1",', '');
//         RequestBody += StrSubstNo('"forename3":"%1",', '');
//         RequestBody += StrSubstNo('"gender":"%1",', '');
//         RequestBody += StrSubstNo('"installment_amount":"%1",', '');
//         RequestBody += StrSubstNo('"installment_arrears":"%1",', '');
//         RequestBody += StrSubstNo('"installment_due_date":"%1",', '');
//         RequestBody += StrSubstNo('"latest_payment_amount":"%1",', '');
//         RequestBody += StrSubstNo('"latest_payment_date":"%1",', '');
//         RequestBody += StrSubstNo('"mobile_telephone_number":"%1",', '');
//         RequestBody += StrSubstNo('"nationality":"%1",', '');
//         RequestBody += StrSubstNo('"original_amount":"%1",', '');
//         RequestBody += StrSubstNo('"overdue_balance":"%1",', '');
//         RequestBody += StrSubstNo('"overdue_date":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_no":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_type":"%1",', '');
//         RequestBody += StrSubstNo('"prudential_risk_classification":"%1",', '');
//         RequestBody += StrSubstNo('"repayment_period":"%1",', '');
//         RequestBody += StrSubstNo('"surname":"%1",', '');
//         RequestBody += StrSubstNo('"trading_as":"%1",', '');
//         RequestBody += '}';
//         RequestBody += ']';
//         RequestBody += '}';
//     end;


//     procedure DailyHistoricalCreditInformation()
//     var
//         RequestBody: Text[1024];
//     begin
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"data_ref":"%1",', 'FC');
//         RequestBody += StrSubstNo('"institution_ref":"%1",', '');
//         RequestBody += StrSubstNo('"is_final_submission":"%1",', 'true');
//         RequestBody += StrSubstNo('"submission_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//         RequestBody += StrSubstNo('"submission_type":"%1",', 'D');
//         RequestBody += StrSubstNo('"template_version":"%1",', '4');
//         RequestBody += StrSubstNo('"callback_url":"%1",', '');
//         RequestBody += '"data": [';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"account_number":"%1",', '');
//         RequestBody += StrSubstNo('"account_product_type":"%1",', '');
//         RequestBody += StrSubstNo('"account_status":"%1",', '');
//         RequestBody += StrSubstNo('"additional_info":"%1",', '');
//         RequestBody += StrSubstNo('"client_type":"%1",', '');
//         RequestBody += StrSubstNo('"currency_facility":"%1",', '');
//         RequestBody += StrSubstNo('"current_balance":"%1",', '');
//         RequestBody += StrSubstNo('"days_arrears":"%1",', '');
//         RequestBody += StrSubstNo('"forename1":"%1",', '');
//         RequestBody += StrSubstNo('"forename2":"%1",', '');
//         RequestBody += StrSubstNo('"forename3":"%1",', '');
//         RequestBody += StrSubstNo('"installment_amount":"%1",', '');
//         RequestBody += StrSubstNo('"installment_arrears":"%1",', '');
//         RequestBody += StrSubstNo('"latest_payment_date":"%1",', '');
//         RequestBody += StrSubstNo('"original_amount":"%1",', '');
//         RequestBody += StrSubstNo('"overdue_balance":"%1",', '');
//         RequestBody += StrSubstNo('"pin_number":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_no":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_type":"%1",', '');
//         RequestBody += StrSubstNo('"prudential_risk_classification":"%1",', '');
//         RequestBody += StrSubstNo('"registered_name":"%1",', '');
//         RequestBody += StrSubstNo('"snapshot_date":"%1",', '');
//         RequestBody += StrSubstNo('"surname":"%1",', '');
//         RequestBody += StrSubstNo('"trading_name":"%1",', '');
//         RequestBody += '}';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"account_number":"%1",', '');
//         RequestBody += StrSubstNo('"account_product_type":"%1",', '');
//         RequestBody += StrSubstNo('"account_status":"%1",', '');
//         RequestBody += StrSubstNo('"additional_info":"%1",', '');
//         RequestBody += StrSubstNo('"client_type":"%1",', '');
//         RequestBody += StrSubstNo('"currency_facility":"%1",', '');
//         RequestBody += StrSubstNo('"current_balance":"%1",', '');
//         RequestBody += StrSubstNo('"days_arrears":"%1",', '');
//         RequestBody += StrSubstNo('"forename1":"%1",', '');
//         RequestBody += StrSubstNo('"forename2":"%1",', '');
//         RequestBody += StrSubstNo('"forename3":"%1",', '');
//         RequestBody += StrSubstNo('"installment_amount":"%1",', '');
//         RequestBody += StrSubstNo('"installment_arrears":"%1",', '');
//         RequestBody += StrSubstNo('"latest_payment_date":"%1",', '');
//         RequestBody += StrSubstNo('"original_amount":"%1",', '');
//         RequestBody += StrSubstNo('"overdue_balance":"%1",', '');
//         RequestBody += StrSubstNo('"pin_number":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_no":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_type":"%1",', '');
//         RequestBody += StrSubstNo('"prudential_risk_classification":"%1",', '');
//         RequestBody += StrSubstNo('"registered_name":"%1",', '');
//         RequestBody += StrSubstNo('"snapshot_date":"%1",', '');
//         RequestBody += StrSubstNo('"surname":"%1",', '');
//         RequestBody += StrSubstNo(' "trading_name":"%1",', '');
//         RequestBody += '}';
//         RequestBody += ']';
//         RequestBody += '}';
//     end;


//     procedure DailyContactUpload()
//     var
//         RequestBody: Text[1024];
//     begin
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"data_ref":"%1",', 'CU');
//         RequestBody += StrSubstNo('"institution_ref":"%1",', '');
//         RequestBody += StrSubstNo('"is_final_submission":"%1",', 'true');
//         RequestBody += StrSubstNo('"submission_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//         RequestBody += StrSubstNo('"submission_type":"%1",', 'D');
//         RequestBody += StrSubstNo('"template_version":"%1",', '4');
//         RequestBody += StrSubstNo('"callback_url":"%1",', '');
//         RequestBody += '"data": [';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"account_number":"%1",', '');
//         RequestBody += StrSubstNo('"client_type":"%1",', '');
//         RequestBody += StrSubstNo('"company_name":"%1",', '');
//         RequestBody += StrSubstNo('"email":"%1",', '');
//         RequestBody += StrSubstNo('"forename1":"%1",', '');
//         RequestBody += StrSubstNo('"forename2":"%1",', '');
//         RequestBody += StrSubstNo('"forename3":"%1",', '');
//         RequestBody += StrSubstNo('"home_telephone_number":"%1",', '');
//         RequestBody += StrSubstNo('"location_country":"%1",', '');
//         RequestBody += StrSubstNo('"location_town":"%1",', '');
//         RequestBody += StrSubstNo('"mobile_telephone_number":"%1",', '');
//         RequestBody += StrSubstNo('"physical_address1":"%1",', '');
//         RequestBody += StrSubstNo('"physical_address2":"%1",', '');
//         RequestBody += StrSubstNo('"physical_address_date":"%1",', '');
//         RequestBody += StrSubstNo('"plot_number":"%1",', '');
//         RequestBody += StrSubstNo('"post_code":"%1",', '');
//         RequestBody += StrSubstNo('"postal_address1":"%1",', '');
//         RequestBody += StrSubstNo('"postal_address2":"%1",', '');
//         RequestBody += StrSubstNo('"postal_location_country":"%1",', '');
//         RequestBody += StrSubstNo('"postal_location_town":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_no":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_type":"%1",', '');
//         RequestBody += StrSubstNo('"snapshot_date":"%1",', '');
//         RequestBody += StrSubstNo('"surname":"%1",', '');
//         RequestBody += StrSubstNo('"work_telephone_number":"%1",', '');
//         RequestBody += '}';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"account_number":"%1",', '');
//         RequestBody += StrSubstNo('"client_type":"%1",', '');
//         RequestBody += StrSubstNo('"company_name":"%1",', '');
//         RequestBody += StrSubstNo('"email":"%1",', '');
//         RequestBody += StrSubstNo('"forename1":"%1",', '');
//         RequestBody += StrSubstNo('"forename2":"%1",', '');
//         RequestBody += StrSubstNo('"forename3":"%1",', '');
//         RequestBody += StrSubstNo('"home_telephone_number":"%1",', '');
//         RequestBody += StrSubstNo('"location_country":"%1",', '');
//         RequestBody += StrSubstNo('"location_town":"%1",', '');
//         RequestBody += StrSubstNo('"mobile_telephone_number":"%1",', '');
//         RequestBody += StrSubstNo('"physical_address1":"%1",', '');
//         RequestBody += StrSubstNo('"physical_address2":"%1",', '');
//         RequestBody += StrSubstNo('"physical_address_date":"%1",', '');
//         RequestBody += StrSubstNo('"plot_number":"%1",', '');
//         RequestBody += StrSubstNo('"post_code":"%1",', '');
//         RequestBody += StrSubstNo('"postal_address1":"%1",', '');
//         RequestBody += StrSubstNo('"postal_address2":"%1",', '');
//         RequestBody += StrSubstNo('"postal_location_country":"%1",', '');
//         RequestBody += StrSubstNo('"postal_location_town":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_no":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_type":"%1",', '');
//         RequestBody += StrSubstNo('"snapshot_date":"%1",', '');
//         RequestBody += StrSubstNo('"surname":"%1",', '');
//         RequestBody += StrSubstNo('"work_telephone_number":"%1",', '');
//         RequestBody += '}';
//         RequestBody += ']';
//         RequestBody += '}';
//     end;


//     procedure DailyDelinkId()
//     var
//         RequestBody: Text[1024];
//     begin
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"data_ref":"%1",', 'DI');
//         RequestBody += StrSubstNo('"institution_ref":"%1",', '');
//         RequestBody += StrSubstNo('"is_final_submission":"%1",', 'true');
//         RequestBody += StrSubstNo('"submission_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//         RequestBody += StrSubstNo('"submission_type":"%1",', 'D');
//         RequestBody += StrSubstNo('"template_version":"%1",', '4');
//         RequestBody += StrSubstNo('"callback_url":"%1",', '');
//         RequestBody += '"data": [';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"account_number":"%1",', '');
//         RequestBody += StrSubstNo('"forename1":"%1",', '');
//         RequestBody += StrSubstNo('"forename2":"%1",', '');
//         RequestBody += StrSubstNo('"forename3":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_no_delink":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_no_link":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_type_delink":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_type_link":"%1",', '');
//         RequestBody += StrSubstNo('"surname":"%1",', '');
//         RequestBody += '}';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"account_number":"%1",', '');
//         RequestBody += StrSubstNo('"forename1":"%1",', '');
//         RequestBody += StrSubstNo('"forename2":"%1",', '');
//         RequestBody += StrSubstNo('"forename3":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_no_delink":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_no_link":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_type_delink":"%1",', '');
//         RequestBody += StrSubstNo('"primary_id_doc_type_link":"%1",', '');
//         RequestBody += StrSubstNo('"surname":"%1",', '');
//         RequestBody += '}';
//         RequestBody += ']';
//         RequestBody += '}';
//     end;


//     procedure DailyLinkDIlinkId()
//     var
//         RequestBody: Text[1024];
//     begin
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"data_ref":"%1",', 'LI');
//         RequestBody += StrSubstNo('"institution_ref":"%1",', '');
//         RequestBody += StrSubstNo('"is_final_submission":"%1",', 'true');
//         RequestBody += StrSubstNo('"submission_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//         RequestBody += StrSubstNo('"submission_type":"%1",', 'D');
//         RequestBody += StrSubstNo('"template_version":"%1",', '4');
//         RequestBody += StrSubstNo('"callback_url":"%1",', '');
//         RequestBody += '"data": [';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"function":"%1",', '');
//         RequestBody += StrSubstNo('"id_doc_no1":"%1",', '');
//         RequestBody += StrSubstNo(' "id_doc_no2":"%1",', '');
//         RequestBody += StrSubstNo('"id_doc_type1":"%1",', '');
//         RequestBody += StrSubstNo('"id_doc_type2":"%1",', '');
//         RequestBody += '}';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"function":"%1",', '');
//         RequestBody += StrSubstNo('"id_doc_no1":"%1",', '');
//         RequestBody += StrSubstNo('"id_doc_no2":"%1",', '');
//         RequestBody += StrSubstNo('"id_doc_type1":"%1",', '');
//         RequestBody += StrSubstNo('"id_doc_type2":"%1",', '');
//         RequestBody += '}';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"function":"%1",', '');
//         RequestBody += StrSubstNo('"id_doc_no1":"%1",', '');
//         RequestBody += StrSubstNo('"id_doc_no2":"%1",', '');
//         RequestBody += StrSubstNo('"id_doc_type1":"%1",', '');
//         RequestBody += StrSubstNo('"id_doc_type2":"%1",', '');
//         RequestBody += '}';
//         RequestBody += ']';
//         RequestBody += '}';
//     end;


//     procedure DailyAccountsMerger()
//     var
//         RequestBody: Text[1024];
//     begin
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"data_ref":"%1",', 'ME');
//         RequestBody += StrSubstNo('"institution_ref":"%1",', '');
//         RequestBody += StrSubstNo('"is_final_submission":"%1",', 'true');
//         RequestBody += StrSubstNo('"submission_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//         RequestBody += StrSubstNo('"submission_type":"%1",', 'D');
//         RequestBody += StrSubstNo('"template_version":"%1",', '4');
//         RequestBody += StrSubstNo('"callback_url":"%1",', '');
//         RequestBody += '"data": [';
//         RequestBody += '{';
//         RequestBody += StrSubstNo(' "forename1":"%1",', '');
//         RequestBody += StrSubstNo('"forename2":"%1",', '');
//         RequestBody += StrSubstNo('"forename3":"%1",', '');
//         RequestBody += StrSubstNo('"id_doc_no":"%1",', '');
//         RequestBody += StrSubstNo('"id_doc_type":"%1",', '');
//         RequestBody += StrSubstNo('"new_account_number":"%1",', '');
//         RequestBody += StrSubstNo('"old_account_number":"%1",', '');
//         RequestBody += StrSubstNo('"surname":"%1",', '');
//         RequestBody += '}';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"forename1":"%1",', '');
//         RequestBody += StrSubstNo('"forename2":"%1",', '');
//         RequestBody += StrSubstNo('"forename3":"%1",', '');
//         RequestBody += StrSubstNo('"id_doc_no":"%1",', '');
//         RequestBody += StrSubstNo('"id_doc_type":"%1",', '');
//         RequestBody += StrSubstNo('"new_account_number":"%1",', '');
//         RequestBody += StrSubstNo('"old_account_number":"%1",', '');
//         RequestBody += StrSubstNo('"surname":"%1",', '');
//         RequestBody += '}';
//         RequestBody += ']';
//         RequestBody += '}';
//     end;


//     procedure DailyDeletion()
//     var
//         RequestBody: Text[1024];
//     begin
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"data_ref":"%1",', 'DE');
//         RequestBody += StrSubstNo('"institution_ref":"%1",', '');
//         RequestBody += StrSubstNo('"is_final_submission":"%1",', 'true');
//         RequestBody += StrSubstNo('"submission_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//         RequestBody += StrSubstNo('"submission_type":"%1",', 'D');
//         RequestBody += StrSubstNo('"template_version":"%1",', '4');
//         RequestBody += StrSubstNo('"callback_url":"%1",', '');
//         RequestBody += '"data": [';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"account_number":"%1",', '');
//         RequestBody += StrSubstNo('"forename1":"%1",', '');
//         RequestBody += StrSubstNo('"forename2":"%1",', '');
//         RequestBody += StrSubstNo('"forename3":"%1",', '');
//         RequestBody += StrSubstNo('"function_type":"%1",', '');
//         RequestBody += StrSubstNo('"id_doc_no":"%1",', '');
//         RequestBody += StrSubstNo('"id_doc_type":"%1",', '');
//         RequestBody += StrSubstNo('"new_day_arrears":"%1",', '');
//         RequestBody += StrSubstNo('"snapshot_date":"%1",', '');
//         RequestBody += StrSubstNo('"surname":"%1",', '');
//         RequestBody += '}';
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"account_number":"%1",', '');
//         RequestBody += StrSubstNo('"forename1":"%1",', '');
//         RequestBody += StrSubstNo('"forename2":"%1",', '');
//         RequestBody += StrSubstNo('"forename3":"%1",', '');
//         RequestBody += StrSubstNo('"function_type":"%1",', '');
//         RequestBody += StrSubstNo('"id_doc_no":"%1",', '');
//         RequestBody += StrSubstNo('"id_doc_type":"%1",', '');
//         RequestBody += StrSubstNo('"new_day_arrears":"%1",', '');
//         RequestBody += StrSubstNo('"snapshot_date":"%1",', '');
//         RequestBody += StrSubstNo('"surname":"%1",', '');
//         RequestBody += '}';
//         RequestBody += ']';
//         RequestBody += '}';
//     end;


//     procedure GetFilesRequest(trx_id: Text; submission_type: Text; "page": Text; page_size: Text) Response: Text
//     var
//         RequestBody: Text[1024];
//     begin
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"request_code":"%1",', trx_id);
//         RequestBody += StrSubstNo('"submission_type":"%1",', submission_type);
//         RequestBody += StrSubstNo('"page":"%1",', page);
//         RequestBody += StrSubstNo('"page_size":"%1",', page_size);
//         RequestBody := DelChr(RequestBody, '>', ',');
//         RequestBody += '},';
//     end;


//     procedure GetValidationRequest(trx_id: Text) Response: Text
//     var
//         RequestBody: Text[1024];
//     begin
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"request_code":"%1",', trx_id);
//         RequestBody := DelChr(RequestBody, '>', ',');
//         RequestBody += '}';
//         Response := CopyStr(RequestBody, 1, 1024);

//         exit(Response);
//     end;


//     procedure GetJSONErrorListRequest()
//     var
//         RequestBody: Text[1024];
//     begin
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"request_code":"%1",', '');
//         RequestBody := DelChr(RequestBody, '>', ',');
//         RequestBody += '},';
//     end;


//     procedure TriggerRewards(ClientCode: Text; CommandId: Option alternative_channel,transaction,upward_share_variation,upward_savings_variation,ontime_loan_repayment,cross_product,loan_repayment,capitalization_of_dividends,change_of_paypoint,domant_account; TransactionType: Text; Channel: Text; Amount: Decimal) Msg: Text
//     var
//         ApiUrl: Text[1024];
//         HttpWebRequestMgt: Codeunit "Http Web Request Mgt.";
//         Payload: Text;
//         OutStream: OutStream;
//         ResponseInStream: InStream;
//         HttpStatusCode: dotnet HttpStatusCode;
//         ResponseHeaders: dotnet NameValueCollection;
//         ApiResponseText: Text[1024];
//         ApiResponseObject: dotnet JObject;
//         RequestBody: Text[1024];
//         FaultResponse: Text;
//         WebRequestHelper: Codeunit "Web Request Helper";
//         WebException: dotnet WebException;
//         result: Text[1024];
//     begin
//         ApiUrl := 'https://imarika.mzawadi.com/api/initate_reward';

//         InitializeWebRequest2(HttpWebRequestMgt, ApiUrl, GenerateToken);

//         RequestBody += '{';
//         RequestBody += StrSubstNo('"client_code":"%1",', ClientCode);
//         RequestBody += StrSubstNo('"command_id":"%1",', CommandId);
//         RequestBody += StrSubstNo('"transaction_type":"%1",', TransactionType);
//         RequestBody += StrSubstNo('"channel":"%1",', Channel);
//         RequestBody += StrSubstNo('"transaction_amount":"%1",', Amount);
//         RequestBody := DelChr(RequestBody, '>', ',');
//         RequestBody += '}';


//         TempBlob.DeleteAll;
//         //TempBlob.LOCKTABLE;
//         TempBlob.Init;
//         TempBlob.Blob.CreateOutstream(OutStream);
//         OutStream.WriteText(RequestBody);
//         TempBlob.Insert;
//         //COMMIT;
//         TempBlob.CalcFields(Blob);

//         HttpWebRequestMgt.AddBodyBlob(TempBlob);
//         TempBlob.Init;
//         TempBlob.Blob.CreateInstream(ResponseInStream);
//         if HttpWebRequestMgt.GetResponse(ResponseInStream, HttpStatusCode, ResponseHeaders) then begin
//             ApiResponseText := TempBlob.ReadAsText('', Textencoding::UTF8);
//             if ApiResponseText <> '' then begin
//                 ApiResponseObject := ApiResponseObject.Parse(ApiResponseText);
//                 if ApiResponseObject.HasValues then begin

//                     result := Format(ApiResponseObject.SelectToken('result'));

//                     if result = 'ok' then begin
//                         Msg := Format(ApiResponseObject.SelectToken('message'));
//                         //  MESSAGE(Msg);
//                     end else begin
//                         Msg := Format(ApiResponseObject.SelectToken('message'));
//                         //MESSAGE(Msg);
//                     end;
//                 end else
//                     Message(PayloadError);
//             end;
//         end else begin
//             //Return status if Get Response returns empty
//             FaultResponse := WebRequestHelper.GetWebResponseError(WebException, ApiUrl);
//             Message(FaultResponse);
//         end;

//         exit(Msg);
//     end;


//     procedure TriggerRewardsBulk() Msg: Text
//     var
//         ApiUrl: Text[1024];
//         HttpWebRequestMgt: Codeunit "Http Web Request Mgt.";
//         Payload: Text;
//         OutStream: OutStream;
//         ResponseInStream: InStream;
//         HttpStatusCode: dotnet HttpStatusCode;
//         ResponseHeaders: dotnet NameValueCollection;
//         ApiResponseText: Text[1024];
//         ApiResponseObject: dotnet JObject;
//         RequestBody: Text[1024];
//         FaultResponse: Text;
//         WebRequestHelper: Codeunit "Web Request Helper";
//         WebException: dotnet WebException;
//         result: Text[1024];
//         StringBuilder: dotnet StringBuilder;
//         StreamWriter: dotnet StreamWriter;
//         Encoding: dotnet Encoding;
//         MZawadiRewards: Record "Agent Transactions Charged";
//     begin
//         ApiUrl := 'https://imarika.mzawadi.com/api/bulk_reward';

//         InitializeWebRequest2(HttpWebRequestMgt, ApiUrl, GenerateToken);

//         //MZawadiRewards.GetPendingRewards(StringBuilder);
//         //MESSAGE(StringBuilder.ToString);
//         TempBlob.DeleteAll;
//         TempBlob.Init;
//         TempBlob.Blob.CreateOutstream(OutStream);

//         StreamWriter := StreamWriter.StreamWriter(OutStream);
//         StreamWriter.Write(StringBuilder.ToString);

//         StreamWriter.Flush;
//         StreamWriter.Close;
//         StreamWriter.Dispose;
//         TempBlob.Blob.Export('C:\\Felix\\test.txt');
//         TempBlob.Insert();
//         TempBlob.CalcFields(Blob);


//         /*TempBlob.DELETEALL;
//         //TempBlob.LOCKTABLE;
//         TempBlob.INIT;
//         TempBlob.Blob.CREATEOUTSTREAM(OutStream);
//         OutStream.WRITETEXT(RequestBody);
//         TempBlob.INSERT;
//         //COMMIT;
//         TempBlob.CALCFIELDS(Blob);*/

//         HttpWebRequestMgt.AddBodyBlob(TempBlob);
//         TempBlob.Init;
//         TempBlob.Blob.CreateInstream(ResponseInStream);
//         if HttpWebRequestMgt.GetResponse(ResponseInStream, HttpStatusCode, ResponseHeaders) then begin
//             ApiResponseText := TempBlob.ReadAsText('', Textencoding::UTF8);
//             if ApiResponseText <> '' then begin
//                 ApiResponseObject := ApiResponseObject.Parse(ApiResponseText);
//                 if ApiResponseObject.HasValues then begin

//                     result := Format(ApiResponseObject.SelectToken('result'));

//                     if result = 'ok' then begin
//                         Msg := Format(ApiResponseObject.SelectToken('message'));
//                         //  MESSAGE(Msg);
//                     end else begin
//                         Msg := Format(ApiResponseObject.SelectToken('message'));
//                         //MESSAGE(Msg);
//                     end;
//                 end else
//                     Message(PayloadError);
//             end;
//         end else begin
//             //Return status if Get Response returns empty
//             FaultResponse := WebRequestHelper.GetWebResponseError(WebException, ApiUrl);
//             Message(FaultResponse);
//         end;

//         exit(Msg);

//     end;


//     procedure GenerateToken22() AccessToken: Text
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

//         ApiUrl := 'https://cloud.coretec.co.ke:2020/IPRS/api/kyc';//https://imarika.mzawadi.com/api/token';

//         InitializeWebRequest2(HttpWebRequestMgt, ApiUrl, GenerateToken);
//         Payload := '35989255';// '{ "username": "Waumini", "password": "531d38d37777c5ff8888e1c86d8af4e83533995e9d2710ad98ba3f7b276d35d4" }';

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

//         if HttpWebRequestMgt.GetResponse(ResponseInStream, HttpStatusCode, ResponseHeaders) then begin
//             ApiResponseText := TempBlob.ReadAsText('', Textencoding::UTF8);
//             if ApiResponseText <> '' then begin
//                 ApiResponseObject := ApiResponseObject.Parse(ApiResponseText);
//                 if ApiResponseObject.HasValues then begin
//                     AccessToken := Format(ApiResponseObject.SelectToken('token'));
//                     // MESSAGE(AccessToken);
//                 end else
//                     Message(PayloadError);
//             end;
//         end else begin
//             //Return status if Get Response returns empty
//             FaultResponse := WebRequestHelper.GetWebResponseError(WebException, ApiUrl);
//             // IF NOT ISNULL(WebException.Response) THEN BEGIN
//             //ResponseInStream := WebException.Response.GetResponseStream;
//             //StreamToLog(Instr,"Function" + ' Response');
//             //END;
//             Message(FaultResponse);
//         end;

//         exit(AccessToken);
//     end;
// }
