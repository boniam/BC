// #pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
// Codeunit 51532065 "CRB API Submit"
// {

//     trigger OnRun()
//     begin
//         //MESSAGE(BasicAuthHeader('xxICOxme4z8stQQgZPZyIds7ExOGKG3n','qXjxJRL0qmYh2m8z'))
//         // MESSAGE('DONE %1',GetAuthorizedToken);
//         //MESSAGE(PayloadBdy);
//         //GetValidationStatus('ZSE2-QLKL-20240815');
//         //GetReferenceCode('ZSE2-QLKL-20240815')
//         //SubmitData(LoanRepayment,TRUE);
//         //GetErrorList('OD5I-5IP8-20240815')
//     end;

//     var
//         HttpWebRequest: dotnet HttpWebRequest;
//         CompanyInfo: Record "Company Information";
//         TempBlob: Record TempBlob;
//         Members: Record Members;
//         AStatus: Code[10];
//         GenderAcc: Code[10];
//         LoanRepayment: Record Loans;
//         RepayCode1: Integer;
//         CurrCode: Integer;
//         RepaymentDate1: Date;
//         RepaymentDate2: Date;
//         SaccoTrans: Codeunit "Sacco Transactions";
//         NextRepaymentDate: Date;
//         InArrears: Boolean;
//         Mstatus: Code[10];
//         InstallmentArrears: Integer;
//         DaysArrears: Integer;
//         IncomeAmount: Decimal;
//         PayloadError: label 'Error in the payload';
//         TXT50001: label 'Something went wrong. Contact the Administrator';
//         RootURL: label 'https://api.metropol.co.ke:22228/api/v1';
//         SecurityProtocolType: dotnet SecurityProtocolType;
//         ServicePointManager: dotnet ServicePointManager;
//         CRBSubmittedInformation: Record "CRB Data";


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


//     procedure InitializeJSON()
//     var
//         StringBuilder: dotnet StringBuilder;
//         StringWriter: dotnet StringWriter;
//         StringReader: dotnet StringReader;
//         HttpWebResponse: dotnet HttpWebResponse;
//         StreamReader: dotnet StreamReader;
//         ApiResponseText: Text[200];
//         ApiResponseObject: dotnet JObject;
//     begin
//         StringBuilder := StringBuilder.StringBuilder;
//         StringWriter := StringWriter.StringWriter(StringBuilder);
//         //JsonTextWriter := JsonTextWriter.JsonTextWriter (StringWriter);
//         HttpWebRequest := HttpWebRequest.HttpWebRequest;
//         HttpWebResponse := HttpWebResponse.HttpWebResponse;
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

//         TempBlob.Init;
//         TempBlob.Blob.CreateOutstream(OutStream);
//         OutStream.WriteText(AuthToken);
//         TempBlob.Insert;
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
//         ApiResponseText: Text;
//         SecurityProtocolType: dotnet SecurityProtocolType;
//         ServicePointManager: dotnet ServicePointManager;
//         ResObject: dotnet JObject;
//     begin

//         ApiUrl := 'https://api.metropol.co.ke:22228/api/v1/datasubmission/authenticate?grant_type=client_credentials';
//         ;
//         AuthToken := BasicAuthHeader('lBaxwpmNFFcZO7s2AAHfmezWr87VIhaL', 'iMdVArujTgRrBaW7');

//         InitializeWebRequestForDataSubmit(HttpWebRequestMgt, ApiUrl, AuthToken);
//         ServicePointManager.SecurityProtocol := SecurityProtocolType.Tls12;

//         Payload := '{ "grant_type": "client_credentials" }';

//         TempBlob.DeleteAll;

//         TempBlob.Init;
//         TempBlob.Blob.CreateOutstream(OutStream);

//         OutStream.WriteText(Payload);
//         TempBlob.Insert;
//         TempBlob.CalcFields(Blob);

//         HttpWebRequestMgt.AddBodyBlob(TempBlob);

//         TempBlob.Init;
//         TempBlob.Blob.CreateInstream(ResponseInStream);

//         if HttpWebRequestMgt.GetResponse(ResponseInStream, HttpStatusCode, ResponseHeaders) then begin
//             ApiResponseText := TempBlob.ReadAsText('', Textencoding::UTF8);

//             if ApiResponseText <> '' then begin

//                 ResObject := ResObject.JObject;
//                 ResObject := ResObject.Parse(ApiResponseText);
//                 if ResObject.HasValues then begin
//                     exit(StrSubstNo(Format(ResObject.SelectToken('access_token'))));
//                 end else
//                     Error(PayloadError);
//             end;
//         end else begin
//             HttpWebRequestMgt.ProcessFaultResponse(ApiUrl);
//         end;
//     end;


//     procedure InitializeWebRequestForDataSubmit(var HttpWebRequestMgt: Codeunit "Http Web Request Mgt."; URL: Text; BasicAuth: Text)
//     var
//         UserToken: Text[1024];
//         SecurityProtocolType: dotnet SecurityProtocolType;
//         ServicePointManager: dotnet ServicePointManager;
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
//         ApiResponseText: Text;
//         ApiResponseObject1: dotnet JObject;
//     begin
//         // ApiUrl:='https://api.metropol.co.ke:22228/api/v1/datasubmission/authenticate?grant_type=client_credentials';;
//         // AuthToken:= BasicAuthHeader('lBaxwpmNFFcZO7s2AAHfmezWr87VIhaL','iMdVArujTgRrBaW7');
//         ApiUrl := RootURL + '/datasubmission/submit/data';

//         InitializeWebRequest2(HttpWebRequestMgt, ApiUrl, GetAuthorizedToken);

//         TempBlob.DeleteAll;

//         TempBlob.Init;
//         TempBlob.Blob.CreateOutstream(OutStream);
//         //ERROR(DailyDeletion(Loan,RootURL+'/datasubmission/upload/requests'));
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

//             ApiResponseText := TempBlob.ReadAsText('', Textencoding::UTF8);
//             //  MESSAGE('Done %1',ApiResponseText);
//             if ApiResponseText <> '' then begin
//                 ApiResponseObject1 := ApiResponseObject1.JObject;
//                 ApiResponseObject1 := ApiResponseObject1.Parse(TempBlob.ReadAsText('', Textencoding::UTF8));

//                 if ApiResponseObject1.HasValues then begin
//                     result := Format(ApiResponseObject1.SelectToken('api_code_description'));
//                     //  result:= FORMAT(ApiResponseObject.SelectToken(''));
//                     Message(result);
//                     if not CRBSubmittedInformation.Get(Format(ApiResponseObject1.SelectToken('trx_id'))) then begin
//                         CRBSubmittedInformation.Init;
//                         CRBSubmittedInformation."TXT ID" := Format(ApiResponseObject1.SelectToken('trx_id'));
//                         CRBSubmittedInformation.REMARKS := Format(ApiResponseObject1.SelectToken('api_code_description'));
//                         CRBSubmittedInformation.Api_code := Format(ApiResponseObject1.SelectToken('api_code'));
//                         CRBSubmittedInformation.LoanNo := Loan."Loan No.";
//                         CRBSubmittedInformation."has value" := false;
//                         CRBSubmittedInformation.success := true;
//                         CRBSubmittedInformation.Insert;

//                     end;
//                 end else
//                     Error(PayloadError);
//             end;
//         end else begin
//             HttpWebRequestMgt.ProcessFaultResponse(ApiUrl);
//         end;
//     end;


//     procedure GetSubmittedFiles(Txr_id: Text[50])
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
//         ApiResponseObject1: dotnet JObject;
//     begin
//         ApiUrl := RootURL + '/datasubmission/upload/requests';
//         //ServicePointManager.SecurityProtocol := SecurityProtocolType.Tls12;

//         InitializeWebRequest3(HttpWebRequestMgt, ApiUrl, GetAuthorizedToken);


//         TempBlob.DeleteAll;

//         TempBlob.Init;
//         TempBlob.Blob.CreateOutstream(OutStream);



//         TempBlob.Insert;
//         TempBlob.CalcFields(Blob);
//         HttpWebRequestMgt.AddBodyBlob(TempBlob);
//         TempBlob.Init;
//         TempBlob.Blob.CreateInstream(ResponseInStream);
//         //
//         if HttpWebRequestMgt.GetResponse(ResponseInStream, HttpStatusCode, ResponseHeaders) then begin
//             if TempBlob.ReadAsText('', Textencoding::UTF8) <> '' then begin
//                 ApiResponseObject1 := ApiResponseObject1.Parse(TempBlob.ReadAsText('', Textencoding::UTF8));
//                 if ApiResponseObject1.HasValues then begin
//                     result := Format(ApiResponseObject1.SelectToken('api_code_description'));
//                     //  result:= FORMAT(ApiResponseObject.SelectToken(''));
//                     Message(result);
//                 end else
//                     Error(PayloadError);
//             end;

//         end else begin
//             HttpWebRequestMgt.ProcessFaultResponse(ApiUrl);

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
//         ApiResponseObject1: dotnet JObject;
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
//                 ApiResponseObject1 := ApiResponseObject1.Parse(TempBlob.ReadAsText('', Textencoding::UTF8));
//                 if ApiResponseObject1.HasValues then begin
//                     // result:= FORMAT(ApiResponseObject.SelectToken('api_code_description'));
//                     result := Format(ApiResponseObject1.SelectToken(''));
//                     Message(result);
//                 end else
//                     Error(PayloadError);
//             end;
//         end else begin
//             FaultResponse := WebRequestHelper.GetWebResponseError(WebException, ApiUrl);
//             if not IsNull(WebException.Response) then begin
//                 ResponseInStream := WebException.Response.GetResponseStream;
//             end;
//             Error(FaultResponse);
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
//         SaccoTrans: Codeunit "Periodic Activities";
//         DaysArrears: Integer;
//         NextRepaymentDate: Date;
//         InArrears: Boolean;
//         GenderAcc: Code[10];
//         Mstatus: Code[10];
//         AStatus: Code[10];
//         Frequency: Code[10];
//         IncomeAmount: Decimal;
//         ProductFactory: Record "Signatory Application";
//     begin
//         begin
//             Members.Reset;
//             Members.SetRange("No.", Loan."Member No.");
//             if Members.Find('-') then begin

//                 Loan.CalcFields("Outstanding Balance");
//                 CompanyInfo.Get();

//                 if Members.Gender = Members.Gender::Female then GenderAcc := 'M' else GenderAcc := 'F';

//                 if Members."Marital Status" = Members."marital status"::Single then
//                     Mstatus := 'S' else if Members."Marital Status" = Members."marital status"::Married then
//                                        Mstatus := 'M' else if Members."Marital Status" = Members."marital status"::Divorced
// then
//                                                           Mstatus := 'D' else if (Members."Marital Status" = Members."marital status"::Widower) or (Members."Marital Status" = Members."marital status"::Widow) then Mstatus := 'W';

//                 /* IF Status= Status::Blocked THEN AStatus := 'F'
//                  ELSE
//                  IF Status= Status::Dormant THEN AStatus := 'B'
//                  ELSE
//                  IF Status= Status::"Re-instated" THEN AStatus := 'K'
//                  ELSE
//                  IF Status= Status::Deceased THEN AStatus := 'C'
//                  ELSE
//                  IF Status= Status::Withdrawn THEN AStatus := 'H'
//                  ELSE
//                  IF Status= Status::Retired THEN AStatus := 'L'
//                   ELSE
//                  IF Status= Status::Termination THEN AStatus := 'M'
//                  ELSE
//                  IF Status= Status::Resigned THEN AStatus := 'A';*/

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
//                     //Add a function for arrears calaculation  DaysArrears:= SaccoTrans.CalculateDays(RepaymentDate2,TODAY);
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
//                 // IncomeAmount:= Loan."Date Generated"+ ((Loan."User ID"*(Loan.Interest/100))/12);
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


//                 RequestBody += StrSubstNo('"account_number":"%1",', Loan."Loan Account");
//                 RequestBody += StrSubstNo('"account_product_type":"%1",', '');
//                 RequestBody += StrSubstNo('"account_status":"%1",', AStatus);
//                 RequestBody += StrSubstNo('"account_status_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//                 RequestBody += StrSubstNo('"current_balance_kes":"%1",', Format(ROUND(Loan."Outstanding Balance" * 100, 1, '='), 0, 1));
//                 Message('bal %1', StrSubstNo('"current_balance_kes":"%1"', Format(ROUND(Loan."Outstanding Balance" * 100, 1, '='), 0, 1)));
//                 RequestBody += StrSubstNo('"client_number":"%1",', Members."No.");
//                 RequestBody += StrSubstNo('"consumer_email":"%1",', Members."E-Mail");
//                 RequestBody += StrSubstNo('"currency_facility":"%1",', Members."Currency Code");
//                 RequestBody += StrSubstNo('"current_balance":"%1",', Format(ROUND(Loan."Outstanding Balance" * 100, 1, '='), 0, 1));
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
//                 RequestBody += StrSubstNo('"forename2":"%1",', Members."Second Name");
//                 RequestBody2 += StrSubstNo('"forename3":"%1",', '');
//                 RequestBody2 += StrSubstNo('"gender":"%1",', GenderAcc);
//                 RequestBody2 += StrSubstNo('"group_id":"%1",', Members."Group Account");
//                 RequestBody2 += StrSubstNo('"home_telephone_number":"%1",', Members."Mobile Phone No");
//                 RequestBody2 += StrSubstNo('"income_amount":"%1",', Format(ROUND(IncomeAmount * 100, 1, '='), 0, 1));
//                 RequestBody2 += StrSubstNo('"industry_type":"%1",', Members."Employer Code");
//                 RequestBody2 += StrSubstNo('"installment_amount":%1,', Format(ROUND(Loan.Repayment * 100, 1, '='), 0, 1));
//                 RequestBody2 += StrSubstNo('"installment_arrears":"%1",', InstallmentArrears);
//                 RequestBody2 += StrSubstNo('"installment_due_date":"%1",', DelChr(Format(Loan."Expected Date of Completion", 0, 9), '=', '-'));
//                 RequestBody2 += StrSubstNo('"latest_payment_amount":"%1",', '');
//                 //  RequestBody2 += STRSUBSTNO('"latest_payment_date":"%1",',DELCHR(FORMAT(Loan."Last Pay Date",0,9),'=','-'));
//                 RequestBody2 += StrSubstNo('"lenders_branch_code":"%1",', Members."Global Dimension 2 Code");
//                 RequestBody2 += StrSubstNo('"lenders_branch_name":"%1",', Members."Global Dimension 2 Code");
//                 RequestBody2 += StrSubstNo('"lenders_registered_name":"%1",', CompanyInfo.Name);
//                 RequestBody2 += StrSubstNo('"lenders_trading_name":"%1",', CompanyInfo.Name);
//                 RequestBody2 += StrSubstNo('"location_country":"%1",', CompanyInfo."Country/Region Code");
//                 RequestBody2 += StrSubstNo('"location_town":"%1",', Members.City);
//                 RequestBody2 += StrSubstNo('"marital_status": "%1",', Mstatus);
//                 RequestBody2 += StrSubstNo('"mobile_telephone_number":"%1",', Members."Mobile Phone No");
//                 RequestBody2 += StrSubstNo('"nationality":"%1",', Members.Nationality);
//                 //  RequestBody2 += STRSUBSTNO('"old_account_number":"%1",', "Old Member No.");
//                 RequestBody2 += StrSubstNo('"original_amount":"%1",', Format(ROUND(Loan."Approved Amount" * 100, 1, '='), 0, 1));
//                 RequestBody2 += StrSubstNo('"other_id_doc_no":"%1",', '');
//                 RequestBody2 += StrSubstNo('"other_id_doc_type":"%1",', '');
//                 RequestBody2 += StrSubstNo('"overdue_balance":"%1",', Format(ROUND(Loan."Outstanding Balance" - (Loan.Repayment + Loan.Repayment * Loan.Interest * 0.01 / 12) * 100, 1, '='), 0, 1));

//                 if InArrears then
//                     RequestBody2 += StrSubstNo('"overdue_date":"%1",', DelChr(Format(RepaymentDate2, 0, 9), '=', '-'))
//                 else
//                     RequestBody2 += StrSubstNo('"overdue_date":"%1",', DelChr(Format(NextRepaymentDate, 0, 9), '=', '-'));

//                 RequestBody2 += StrSubstNo('"passport_country_code":"%1",', Members.Nationality);
//                 RequestBody2 += StrSubstNo('"payment_frequency":"%1",', Loan."Repayment Frequency");
//                 RequestBody2 += StrSubstNo('"physical_address1":"%1",', Members."Administrative Location");
//                 //check if coopmis requires address2  RequestBody2 += STRSUBSTNO('"physical_address2":"%1",', );
//                 RequestBody2 += StrSubstNo('"pin_number":"%1",', '');
//                 RequestBody2 += StrSubstNo('"plot_number":"%1",', '');
//                 RequestBody2 += StrSubstNo('"post_code": "%1",', Members."Post Code");
//                 RequestBody2 += StrSubstNo('"postal_address1":"%1",', Members."Post Code");
//                 // RequestBody2 += STRSUBSTNO('"postal_address2":"%1",', "Address 2");
//                 RequestBody3 += StrSubstNo('"postal_location_country":"%1",', Members.Nationality);
//                 RequestBody3 += StrSubstNo('"postal_location_town":"%1",', Members.City);
//                 RequestBody3 += StrSubstNo('"primary_id_doc_no":"%1",', Members."ID No.");
//                 RequestBody3 += StrSubstNo('"primary_id_doc_type":"%1",', '001');
//                 RequestBody3 += StrSubstNo('"prudential_risk_classification":"%1",', Loan."Loans Category-SASRA");
//                 RequestBody3 += StrSubstNo('"repayment_period":"%1",', Loan."Repayment Frequency");
//                 RequestBody3 += StrSubstNo('"residence_type":"%1",', '');
//                 RequestBody3 += StrSubstNo('"secondary_id_doc_no":"%1",', '');
//                 RequestBody3 += StrSubstNo('"secondary_id_doc_type":"%1",', '');
//                 RequestBody3 += StrSubstNo('"security_type":"%1",', 'U');
//                 //add surname   RequestBody3 += STRSUBSTNO('"surname":"%1",', );
//                 RequestBody3 += StrSubstNo('"trading_as": "%1",', Members."Employer Code");
//                 RequestBody3 += StrSubstNo('"work_telephone_number":"%1",', Members."Mobile Phone No");
//                 RequestBody3 := DelChr(RequestBody3, '>', ',');

//                 RequestBody3 += '},';
//                 RequestBody3 += '{';
//                 RequestBody3 += StrSubstNo('"account_closure_reason":"%1",', '');
//                 if Members."Group Account" then
//                     RequestBody3 += StrSubstNo('"account_indicator":"%1",', 'J')
//                 else
//                     RequestBody3 += StrSubstNo('"account_indicator":"%1",', 'S');

//                 RequestBody3 += StrSubstNo('"account_number":"%1",', Loan."Loan Account");
//                 RequestBody3 += StrSubstNo('"account_product_type":"%1",', Loan."Loan Product Type");
//                 RequestBody3 += StrSubstNo('"account_status":"%1",', AStatus);
//                 RequestBody3 += StrSubstNo('"account_status_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//                 RequestBody3 += StrSubstNo('"current_balance_kes":"%1",', Format(ROUND(Loan."Outstanding Balance" * 100, 1, '='), 0, 1));
//                 RequestBody3 += StrSubstNo('"client_number":"%1",', Members."No.");
//                 RequestBody3 += StrSubstNo('"consumer_email": "%1",', Members."E-Mail");
//                 RequestBody3 += StrSubstNo('"currency_facility":"%1",', Members."Currency Code");
//                 RequestBody3 += StrSubstNo('"current_balance":"%1",', Format(ROUND(Loan."Outstanding Balance" * 100, 1, '='), 0, 1));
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
//                 RequestBody3 += StrSubstNo('"forename2":"%1",', '');
//                 RequestBody3 += StrSubstNo('"forename3":"%1",', '');
//                 RequestBody4 += StrSubstNo('"gender":"%1",', GenderAcc);
//                 RequestBody4 += StrSubstNo('"group_id":"%1",', Members."Group Account");
//                 RequestBody4 += StrSubstNo('"home_telephone_number":"%1",', Members."Mobile Phone No");
//                 RequestBody4 += StrSubstNo('"income_amount":"%1",', Format(ROUND(IncomeAmount * 100, 1, '='), 0, 1));
//                 RequestBody4 += StrSubstNo('"industry_type":"%1",', Members."Employer Code");
//                 RequestBody4 += StrSubstNo('"installment_amount":"%1",', Format(ROUND(Loan.Repayment * 100, 1, '=')));
//                 RequestBody4 += StrSubstNo('"installment_arrears":"%1",', DelChr(Format(InstallmentArrears), '=', ','));
//                 RequestBody4 += StrSubstNo('"installment_due_date":"%1",', DelChr(Format(Loan."Expected Date of Completion", 0, 9), '=', '-'));
//                 RequestBody4 += StrSubstNo('"latest_payment_amount":"%1",', '');
//                 //  RequestBody4 += STRSUBSTNO('"latest_payment_date":"%1",',DELCHR(FORMAT(Loan."Last Pay Date",0,9),'=','-'));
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
//                 RequestBody4 += StrSubstNo('"original_amount": "%1",', Format(ROUND(Loan."Approved Amount" * 100, 1, '='), 0, 1));
//                 RequestBody4 += StrSubstNo('"other_id_doc_no":"%1",', '');
//                 RequestBody4 += StrSubstNo('"other_id_doc_type": "%1",', '');
//                 // RequestBody4 += STRSUBSTNO('"overdue_balance": "%1",', Loan."Outstanding Penalty"-(Loan.Repayment+Loan.Repayment*Loan.Interest*0.01/12));

//                 if InArrears then
//                     RequestBody4 += StrSubstNo('"overdue_date":"%1",', DelChr(Format(RepaymentDate2, 0, 9), '=', '-'))
//                 else
//                     RequestBody4 += StrSubstNo('"overdue_date":"%1",', DelChr(Format(NextRepaymentDate, 0, 9), '=', '-'));

//                 RequestBody4 += StrSubstNo('"passport_country_code":"%1",', '');
//                 RequestBody4 += StrSubstNo('"payment_frequency":"%1",', Loan."Repayment Frequency");
//                 RequestBody4 += StrSubstNo('"physical_address1":"%1",', Members.Location);
//                 //RequestBody4 += STRSUBSTNO('"physical_address2":"%1",', );
//                 RequestBody4 += StrSubstNo('"pin_number": "%1",', '');
//                 RequestBody4 += StrSubstNo('"plot_number": "%1",', '');
//                 RequestBody4 += StrSubstNo('"post_code":"%1",', Members."Post Code");
//                 RequestBody4 += StrSubstNo('"postal_address1":"%1",', Members."Post Code");
//                 //RequestBody4 += STRSUBSTNO('"postal_address2": "%1",', "Address 2");
//                 RequestBody4 += StrSubstNo('"postal_location_country": "%1",', Members.Nationality);
//                 RequestBody5 += StrSubstNo('"postal_location_town": "%1",', Members.City);
//                 RequestBody5 += StrSubstNo('"primary_id_doc_no": "%1",', Members."ID No.");
//                 RequestBody5 += StrSubstNo('"primary_id_doc_type": "%1",', '001');
//                 RequestBody5 += StrSubstNo('"prudential_risk_classification": "%1",', Loan."Loans Category-SASRA");
//                 RequestBody5 += StrSubstNo('"repayment_period": "%1",', Loan."Repayment Frequency");
//                 RequestBody5 += StrSubstNo('"residence_type": "%1",', '');
//                 RequestBody5 += StrSubstNo('"secondary_id_doc_no": "%1",', '');
//                 RequestBody5 += StrSubstNo('"secondary_id_doc_type": "%1",', '');
//                 RequestBody5 += StrSubstNo('"security_type": "%1",', 'U');
//                 //add surname   RequestBody5 += STRSUBSTNO('"surname": "%1",','');
//                 RequestBody5 += StrSubstNo('"trading_as": "%1",', Members."Employment / Occupation Detail");
//                 RequestBody5 += StrSubstNo('"work_telephone_number": "%1",', Members."Mobile Phone No");
//                 RequestBody5 := DelChr(RequestBody5, '>', ',');
//                 RequestBody5 += '}';
//                 RequestBody5 += ']';
//                 RequestBody5 += '}';

//                 Response := CopyStr(RequestBody, 1, 1024) + CopyStr(RequestBody2, 1, 1024) + CopyStr(RequestBody3, 1, 1024) + CopyStr(RequestBody4, 1, 1024) + CopyStr(RequestBody5, 1, 1024);
//                 Message('DONE %1', Response);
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
//                     //Create a function   DaysArrears:= SaccoTrans.CalculateDays(RepaymentDate2,TODAY);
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
//                 RequestBody += StrSubstNo('"account_number":"%1",', Loan."Loan No.");
//                 if Members."Group Account" then
//                     RequestBody += StrSubstNo('"account_indicator":"%1",', 'J')
//                 else
//                     RequestBody += StrSubstNo('"account_indicator":"%1",', 'S');

//                 RequestBody += StrSubstNo('"client_type":"%1",', 'A');
//                 RequestBody += StrSubstNo('"company_name":"%1",', '');
//                 RequestBody += StrSubstNo('"currency_facility":"%1",', Members."Currency Code");
//                 RequestBody += StrSubstNo('"current_balance":"%1",', Format(ROUND(Loan."Outstanding Balance" * 100, 1, '='), 0, 1));
//                 RequestBody += StrSubstNo('"days_arrears": "%1",', DaysArrears);
//                 RequestBody += StrSubstNo('"forename1":"%1",', Members."First Name");
//                 //RequestBody += STRSUBSTNO('"forename2":"%1",', "Name 2");
//                 //  RequestBody += STRSUBSTNO('"forename3":"%1",', "Last Name");
//                 RequestBody += StrSubstNo('"installment_arrears":"%1",', InstallmentArrears);
//                 RequestBody += StrSubstNo('"original_amount":"%1",', Format(ROUND(Loan."Approved Amount" * 100, 1, '='), 0, 1));
//                 RequestBody += StrSubstNo('"payment_amount":"%1",', Format(ROUND(Loan.Repayment * 100, 1, '='), 0, 1));
//                 RequestBody += StrSubstNo('"payment_date":"%1",', DelChr(Format(Loan."Expected Date of Completion", 0, 9), '=', '-'));
//                 RequestBody += StrSubstNo('"primary_id_doc_no":"%1",', Members."ID No.");
//                 RequestBody += StrSubstNo('"primary_id_doc_type":"%1",', '001');
//                 RequestBody += StrSubstNo('"snapshot_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//                 //RequestBody += STRSUBSTNO('"surname":"%1",', );
//                 RequestBody := DelChr(RequestBody, '>', ',');
//                 RequestBody += '},';
//                 RequestBody += '{';
//                 RequestBody += StrSubstNo('"account_number":"%1",', Loan."Loan Account");
//                 if Members."Group Account" then
//                     RequestBody += StrSubstNo('"account_indicator":"%1",', 'J')
//                 else
//                     RequestBody += StrSubstNo('"account_indicator":"%1",', 'S');

//                 RequestBody += StrSubstNo('"client_type": "%1",', 'A');
//                 RequestBody += StrSubstNo('"company_name": "%1",', '');
//                 RequestBody += StrSubstNo('"currency_facility":"%1",', Members."Currency Code");
//                 RequestBody += StrSubstNo('"current_balance":"%1",', Format(ROUND(Loan."Outstanding Balance" * 100, 1, '='), 0, 1));
//                 RequestBody += StrSubstNo('"days_arrears":"%1",', DaysArrears);
//                 RequestBody += StrSubstNo('"forename1":"%1",', Members."First Name");
//                 // RequestBody += STRSUBSTNO('"forename2":"%1",', "Name 2");
//                 RequestBody += StrSubstNo('"forename3":"%1",', '');
//                 RequestBody2 += StrSubstNo('"installment_arrears":"%1",', InstallmentArrears);
//                 RequestBody2 += StrSubstNo('"original_amount":"%1",', Format(ROUND(Loan."Approved Amount" * 100, 1, '='), 0, 1));
//                 RequestBody2 += StrSubstNo('"payment_amount":"%1",', Format(ROUND(Loan.Repayment * 100, 1, '='), 0, 1));
//                 RequestBody2 += StrSubstNo('"payment_date":"%1",', DelChr(Format(Loan."Expected Date of Completion", 0, 9), '=', '-'));
//                 RequestBody2 += StrSubstNo('"primary_id_doc_no": "%1",', Members."ID No.");
//                 RequestBody2 += StrSubstNo('"primary_id_doc_type":"%1",', '001');
//                 RequestBody2 += StrSubstNo('"snapshot_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//                 // RequestBody2 += STRSUBSTNO('"surname":"%1",', "Name 2");
//                 RequestBody2 := DelChr(RequestBody2, '>', ',');

//                 RequestBody2 += '}';

//                 RequestBody2 += ']';
//                 RequestBody2 += '}';

//                 Response := CopyStr(RequestBody, 1, 1024) + CopyStr(RequestBody2, 1, 1024);
//                 Message(' RES44 %1', Response);
//                 exit(Response);
//             end;
//         end;
//     end;


//     procedure MonthlyCreditApplication(Loan: Record Loans; CallbackURL: Text) Response: Text
//     var
//         RequestBody: Text[1024];
//         RequestBody2: Text[1024];
//         RequestBody3: Text[1024];
//         RequestBody4: Text[1024];
//     begin
//         begin
//             Loan.CalcFields(Loan."Outstanding Balance");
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
//             RequestBody += StrSubstNo('"account_number":"%1",', Loan."Loan Account");
//             RequestBody += StrSubstNo('"application_amount":%1,', Format(ROUND(Loan."Requested Amount" * 100, 1, '='), 0, 1));
//             RequestBody += StrSubstNo('"application_currency":"%1",', Members."Currency Code");
//             RequestBody += StrSubstNo('"application_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//             if Loan.Status = Loan.Status::Approved then
//                 RequestBody += StrSubstNo('"application_decline_reason_code":"%1",', '');
//             RequestBody += StrSubstNo('"application_no":"%1",', '');
//             RequestBody += StrSubstNo('"application_status":"%1",', Loan.Status);
//             RequestBody += StrSubstNo('"application_status_date":"%1",', '');
//             RequestBody += StrSubstNo('"application_status_update_reason":"%1",', '');
//             RequestBody += StrSubstNo('"application_type":"%1",', '');
//             RequestBody += StrSubstNo('"client_number":"%1",', Members."No.");
//             RequestBody += StrSubstNo('"facility_application_type":"%1",', '');
//             RequestBody += StrSubstNo('"lenders_branch_code":"%1",', Members."Global Dimension 2 Code");
//             RequestBody += StrSubstNo('"lenders_branch_name":"%1",', Members."Global Dimension 2 Code");
//             RequestBody += StrSubstNo('"lenders_registered_name":"%1",', CompanyInfo.Name);
//             RequestBody += StrSubstNo('"lenders_trading_name":"%1",', CompanyInfo.Name);
//             RequestBody += StrSubstNo('"loan_term":"%1",', '');
//             RequestBody += StrSubstNo('"other_id_doc_no":"%1",', '');
//             RequestBody += StrSubstNo('"other_id_doc_type":"%1",', '');
//             RequestBody += StrSubstNo('"pin_number":"%1",', '');
//             RequestBody += StrSubstNo('"primary_id_doc_no":"%1",', Members."ID No.");
//             RequestBody += StrSubstNo('"primary_id_doc_type": "%1",', '001');
//             RequestBody += StrSubstNo('"product_type":"%1",', '');
//             RequestBody += StrSubstNo('"secondary_id_doc_no":"%1",', '');
//             RequestBody2 += StrSubstNo('"secondary_id_doc_type":"%1",', '');
//             RequestBody2 := DelChr(RequestBody2, '>', ',');
//             RequestBody2 += '},';
//             RequestBody2 += '{';
//             RequestBody2 += StrSubstNo('"account_number":"%1",', Loan."Loan Account");
//             RequestBody2 += StrSubstNo('"application_amount":"%1",', '');
//             RequestBody2 += StrSubstNo('"application_currency":"%1",', '');
//             RequestBody2 += StrSubstNo('"application_date":"%1",', '');
//             RequestBody2 += StrSubstNo('"application_decline_reason_code":"%1",', '');
//             RequestBody2 += StrSubstNo('"application_no":"%1",', '');
//             RequestBody2 += StrSubstNo('"application_status":"%1",', '');
//             RequestBody2 += StrSubstNo('"application_status_date":"%1",', '');
//             RequestBody2 += StrSubstNo('"application_status_update_reason": "%1",', '');
//             RequestBody2 += StrSubstNo('"application_type":"%1",', '');
//             RequestBody2 += StrSubstNo('"client_number":"%1",', '');
//             RequestBody2 += StrSubstNo('"facility_application_type":"%1",', '');
//             RequestBody3 += StrSubstNo('"lenders_branch_code":"%1",', Members."Global Dimension 2 Code");
//             RequestBody3 += StrSubstNo('"lenders_branch_name":"%1",', Members."Global Dimension 2 Code");
//             RequestBody3 += StrSubstNo('"lenders_registered_name":"%1",', CompanyInfo.Name);
//             RequestBody3 += StrSubstNo('"lenders_trading_name":"%1",', CompanyInfo.Name);
//             RequestBody3 += StrSubstNo('"loan_term":"%1",', '');
//             RequestBody3 += StrSubstNo('"other_id_doc_no":"%1",', '');
//             RequestBody3 += StrSubstNo('"other_id_doc_type":"%1",', '');
//             RequestBody3 += StrSubstNo(' "pin_number":"%1",', '');
//             RequestBody3 += StrSubstNo('"primary_id_doc_no":"%1",', Members."ID No.");
//             RequestBody3 += StrSubstNo('"primary_id_doc_type":"%1",', '001');
//             RequestBody3 += StrSubstNo('"product_type":"%1",', '');
//             RequestBody3 += StrSubstNo('"secondary_id_doc_no":"%1",', '');
//             RequestBody3 += StrSubstNo('"secondary_id_doc_type":"%1",', '');
//             RequestBody3 := DelChr(RequestBody3, '>', ',');
//             RequestBody3 += '}';
//             RequestBody3 += ']';
//             RequestBody3 += '}';

//             Response := CopyStr(RequestBody, 1, 1024) + CopyStr(RequestBody2, 1, 1024) + CopyStr(RequestBody3, 1, 1024);
//             exit(Response);
//         end;
//     end;


//     procedure MonthlyNonIndividualConsumerAccount(Loan: Record Loans; CallbackURL: Text) Response: Text
//     var
//         RequestBody: Text[1024];
//         RequestBody2: Text[1024];
//         RequestBody3: Text[1024];
//         RequestBody4: Text[1024];
//         RequestBody5: Text[1024];
//     begin
//         /*WITH Members DO BEGIN
//            Members.RESET;
//           Members.SETRANGE("No.", Loan."Client Code");
//           IF Members.FIND('-') THEN BEGIN

//           Loan.CALCFIELDS("Outstanding Balance");
//           CompanyInfo.GET();

//            IF Gender=Gender::Female THEN GenderAcc:='M' ELSE GenderAcc := 'F';

//            IF "Marital Status"= "Marital Status"::Single THEN
//              Mstatus:= 'S' ELSE IF "Marital Status"= "Marital Status"::Married THEN Mstatus:= 'M' ELSE IF "Marital Status"= "Marital Status"::Divorced
//               THEN Mstatus:= 'D' ELSE IF ("Marital Status"= "Marital Status"::Widower) OR ("Marital Status"= "Marital Status"::Widow) THEN Mstatus:= 'W';

//            IF Status= Status::Blocked THEN AStatus := 'F'
//            ELSE
//            IF Status= Status::Dormant THEN AStatus := 'B'
//            ELSE
//            IF Status= Status::"Re-instated" THEN AStatus := 'K'
//            ELSE
//            IF Status= Status::Deceased THEN AStatus := 'C'
//            ELSE
//            IF Status= Status::Withdrawn THEN AStatus := 'H'
//            ELSE
//            IF Status= Status::Retired THEN AStatus := 'L'
//             ELSE
//            IF Status= Status::Termination THEN AStatus := 'M'
//            ELSE
//            IF Status= Status::Resigned THEN AStatus := 'A';

//           //Arrears Calculation begin
//           LoanRepayment.RESET;
//           LoanRepayment.SETRANGE("Loan No.", Loan."Loan  No.");
//           LoanRepayment.SETFILTER("Repayment Date",'%1..%2', CALCDATE('-CM',TODAY), CALCDATE('CM',TODAY));
//           IF LoanRepayment.FIND('-') THEN BEGIN
//             EVALUATE(RepayCode1,LoanRepayment."Repayment Code");
//             RepaymentDate1:= LoanRepayment."Repayment Date";
//            END;

//           LoanRepayment.RESET;
//           LoanRepayment.SETRANGE("Loan No.", Loan."Loan  No.");
//           LoanRepayment.SETFILTER("Loan Amount",'>=%1',Loan."Outstanding Balance");
//           IF LoanRepayment.FIND('-') THEN BEGIN
//             EVALUATE(CurrCode,LoanRepayment."Repayment Code");
//             RepaymentDate2:= LoanRepayment."Repayment Date";
//            END;

//           //Installments
//           IF (CurrCode-RepayCode1) < 0 THEN BEGIN
//             InstallmentArrears:= (CurrCode-RepayCode1)*-1;
//              //Number of days
//             DaysArrears:= SaccoTrans.CalculateDays(RepaymentDate2,TODAY);
//             //End
//             InArrears:= TRUE;
//           END ELSE BEGIN
//             RepaymentDate1:=TODAY;
//              //Repayment Frequency
//             IF Loan."Repayment Frequency"=Loan."Repayment Frequency"::Daily THEN
//             NextRepaymentDate:=CALCDATE('1D',RepaymentDate1)
//             ELSE IF Loan."Repayment Frequency"=Loan."Repayment Frequency"::Weekly THEN
//             NextRepaymentDate:=CALCDATE('1W',RepaymentDate1)
//             ELSE IF Loan."Repayment Frequency"=Loan."Repayment Frequency"::Monthly THEN
//             NextRepaymentDate:=CALCDATE('1M+CM',RepaymentDate1)
//             ELSE IF Loan."Repayment Frequency"=Loan."Repayment Frequency"::Quaterly THEN
//             NextRepaymentDate:=CALCDATE('1Q',RepaymentDate1)
//             ELSE IF Loan."Repayment Frequency"=Loan."Repayment Frequency"::Yearly THEN
//             NextRepaymentDate:=CALCDATE('6M',RepaymentDate1)
//             ELSE IF Loan."Repayment Frequency"=Loan."Repayment Frequency"::"5" THEN
//             NextRepaymentDate:=CALCDATE('1Y',RepaymentDate1)
//           END;


//           //End Arrears

//           //Income Amount
//             IncomeAmount:= Loan.Repayment+ ((Loan."Approved Amount"*(Loan.Interest/100))/12);
//           //End

//         RequestBody+='{';
//             RequestBody += STRSUBSTNO('"data_ref":"%1",', 'CI');
//             RequestBody += STRSUBSTNO('"institution_ref":"%1",', '');
//             RequestBody += STRSUBSTNO('"is_final_submission":"%1",', 'true');
//             RequestBody += STRSUBSTNO('"submission_date":"%1",', DELCHR(FORMAT(TODAY,0,9),'=','-'));
//             RequestBody += STRSUBSTNO('"submission_type":"%1",', 'M');
//             RequestBody += STRSUBSTNO('"template_version":"%1",', '');
//             RequestBody += STRSUBSTNO('"callback_url":"%1",', '');
//             RequestBody +='"data": [';
//                 RequestBody+='{';
//                     RequestBody += STRSUBSTNO('"account_closure_reason":"%1",', '');
//                     RequestBody += STRSUBSTNO('"account_holder_type":"%1",', 'A');
//                     IF Members."Group Account" THEN
//                      RequestBody += STRSUBSTNO('"account_indicator":"%1",', 'J')
//                     ELSE
//                      RequestBody += STRSUBSTNO('"account_indicator":"%1",', 'S');

//                     RequestBody += STRSUBSTNO('"account_number":"%1",', Loan."Account No");
//                     RequestBody += STRSUBSTNO('"account_product_type":"%1",', '');
//                     RequestBody += STRSUBSTNO('"account_status":"%1",', AStatus);
//                     RequestBody += STRSUBSTNO('"account_status_date":"%1",', DELCHR(FORMAT(TODAY,0,9),'=','-'));
//                     RequestBody += STRSUBSTNO('"current_balance_kes":"%1",',  Loan."Outstanding Balance");
//                     RequestBody += STRSUBSTNO(' "annual_turnover_band":"%1",', '');
//                     RequestBody += STRSUBSTNO('"client_number":"%1",', "No.");
//                     RequestBody += STRSUBSTNO('"company_type":"%1",', 'B');
//                     RequestBody += STRSUBSTNO('"country":"%1",', "Country/Region Code");
//                     RequestBody += STRSUBSTNO('"currency_facility":"%1",', "Currency Code");
//                     RequestBody += STRSUBSTNO('"current_balance":"%1",', Loan."Outstanding Balance");
//                     RequestBody2 += STRSUBSTNO('"date_account_opened":"%1",', DELCHR(FORMAT("Registration Date",0,9),'=','-'));
//                     RequestBody2 += STRSUBSTNO('"days_arrears":"%1",', DaysArrears);
//                     RequestBody2 += STRSUBSTNO('"deferred_payment_amount":"%1",', '');
//                     RequestBody2 += STRSUBSTNO('"deferred_payment_date":"%1",', '');
//                     RequestBody2 += STRSUBSTNO('"disbursement_date":"%1",', DELCHR(FORMAT(Loan."Loan Disbursement Date",0,9),'=','-'));
//                     RequestBody2 += STRSUBSTNO('"industry_code":"%1",', '010');
//                     RequestBody2 += STRSUBSTNO('"installment_amount":"%1",',  Loan.Repayment);
//                     RequestBody2 += STRSUBSTNO('"installment_arrears":"%1",', InstallmentArrears);
//                     RequestBody2 += STRSUBSTNO('"installment_due_date":"%1",', DELCHR(FORMAT(Loan."Expected Date of Completion",0,9),'=','-'));
//                     RequestBody2 += STRSUBSTNO('"latest_payment_amount":"%1",', '');
//                     RequestBody2 += STRSUBSTNO('"latest_payment_date":"%1",', DELCHR(FORMAT(Loan."Last Pay Date",0,9),'=','-'));
//                     RequestBody2 += STRSUBSTNO('"lenders_branch_code":"%1",', "Global Dimension 2 Code");
//                     RequestBody2 += STRSUBSTNO('"lenders_branch_name":"%1",', "Global Dimension 2 Code");
//                     RequestBody2 += STRSUBSTNO('"lenders_registered_name":"%1",', CompanyInfo.Name);
//                     RequestBody2 += STRSUBSTNO('"lenders_trading_name":"%1",', CompanyInfo.Name);
//                     RequestBody2 += STRSUBSTNO('"main_telephone_number":"%1",', "Mobile Phone No");
//                     RequestBody2 += STRSUBSTNO('"nationality":"%1",', "Country/Region Code");
//                     RequestBody2 += STRSUBSTNO('"number_of_shares":"%1",', '');
//                     RequestBody2 += STRSUBSTNO('"original_amount":"%1",', Loan."Approved Amount");
//                     RequestBody3 += STRSUBSTNO('"other_telephone_number":"%1",', '');
//                     RequestBody3 += STRSUBSTNO('"overdue_balance":"%1",',Loan."Outstanding Penalty"-(Loan.Repayment+Loan.Repayment*Loan.Interest*0.01/12));
//                     IF InArrears THEN
//                      RequestBody2 += STRSUBSTNO('"overdue_date":"%1",', DELCHR(FORMAT(RepaymentDate2,0,9),'=','-'))
//                     ELSE
//                       RequestBody2 += STRSUBSTNO('"overdue_date":"%1",', DELCHR(FORMAT(NextRepaymentDate,0,9),'=','-'));

//                     RequestBody3 += STRSUBSTNO('"payment_frequency":"%1",', Loan."Repayment Frequency");
//                     RequestBody3 += STRSUBSTNO('"performing_npl_indicator":"%1",', Loan."Loans Category-SASRA");
//                     RequestBody3 += STRSUBSTNO('"physical_address1":"%1",', County);
//                     RequestBody3 += STRSUBSTNO('"physical_address2":"%1",', '');
//                     RequestBody3 += STRSUBSTNO('"physical_location_country":"%1",', "Country/Region Code");
//                     RequestBody3 += STRSUBSTNO('"physical_location_town":"%1",', '');
//                     RequestBody3 += STRSUBSTNO('"pin_number":"%1",', Pin);
//                     RequestBody3 += STRSUBSTNO('"plot_number":"%1",', '');
//                     RequestBody3 += STRSUBSTNO('"post_code":"%1",', "Post Code");
//                     RequestBody3 += STRSUBSTNO('"postal_address1":"%1",', County);
//                     RequestBody3 += STRSUBSTNO('"postal_address2":"%1",', '');
//                     RequestBody3 += STRSUBSTNO('"previous_registration_number":"%1",', '');
//                     RequestBody3 += STRSUBSTNO('"registered_name":"%1",',CompanyInfo.Name);
//                     RequestBody3 += STRSUBSTNO('"registration_date":"%1",', CompanyInfo."Customs Permit Date");
//                     RequestBody3 += STRSUBSTNO('"registration_number":"%1",', '');
//                     RequestBody3 += STRSUBSTNO('"repayment_period":"%1",', Loan.Installments);
//                     RequestBody3 += STRSUBSTNO('"security_type":"%1",', 'U');
//                     RequestBody3 += STRSUBSTNO('"town":"%1",', '');
//                     RequestBody3 += STRSUBSTNO('"trading_name":"%1",', CompanyInfo.Name);
//                     RequestBody3 += STRSUBSTNO('"trading_status":"%1",', '');
//                     RequestBody3 += STRSUBSTNO('"trading_status_date":"%1",', '');
//                     RequestBody3 += STRSUBSTNO('"vat_number":"%1",', '');
//                     RequestBody3 := DELCHR(RequestBody3,'>',',');
//                 RequestBody3+='},';
//                 RequestBody3+='{';
//                     IF AStatus = 'A' THEN
//                     RequestBody3 += STRSUBSTNO('"account_closure_reason":"%1",', 'Closed');

//                     RequestBody3 += STRSUBSTNO('"account_holder_type":"%1",', 'A');
//                     IF Members."Group Account" THEN
//                     RequestBody += STRSUBSTNO('"account_indicator":"%1",', 'J')
//                     ELSE
//                     RequestBody += STRSUBSTNO('"account_indicator":"%1",', 'S');
//                     RequestBody3 += STRSUBSTNO('"account_number":"%1",', Loan."Account No");
//                     RequestBody3 += STRSUBSTNO('"account_product_type":"%1",', 'A');
//                     RequestBody4 += STRSUBSTNO('"account_status":"%1",', AStatus);
//                     RequestBody4 += STRSUBSTNO('"account_status_date":"%1",', DELCHR(FORMAT(TODAY,0,9),'=','-'));
//                     RequestBody4+= STRSUBSTNO('"current_balance_kes":"%1",',  Loan."Outstanding Balance");
//                     RequestBody4 += STRSUBSTNO('"annual_turnover_band":"%1",', '');
//                     RequestBody4 += STRSUBSTNO('"client_number":"%1",', "No.");
//                     RequestBody4 += STRSUBSTNO('"company_type":"%1",', 'B');
//                     RequestBody4 += STRSUBSTNO('"country":"%1",', "Country/Region Code");
//                     RequestBody4 += STRSUBSTNO('"currency_facility":"%1",', "Currency Code");
//                     RequestBody4 += STRSUBSTNO('"current_balance":"%1",', Loan."Outstanding Balance");
//                     RequestBody4 += STRSUBSTNO('"date_account_opened":"%1",', DELCHR(FORMAT("Registration Date",0,9),'=','-'));
//                     RequestBody4 += STRSUBSTNO('"days_arrears":"%1",', DaysArrears);
//                     RequestBody4 += STRSUBSTNO('"deferred_payment_amount":"%1",', '');
//                     RequestBody4 += STRSUBSTNO('"deferred_payment_date":"%1",', '');
//                     RequestBody4 += STRSUBSTNO('"disbursement_date":"%1",', DELCHR(FORMAT(Loan."Loan Disbursement Date",0,9),'=','-'));
//                     RequestBody4 += STRSUBSTNO('"industry_code":"%1",', '010');
//                     RequestBody4 += STRSUBSTNO('"installment_amount":"%1",',  Loan.Repayment);
//                     RequestBody4 += STRSUBSTNO('"installment_arrears":"%1",', InstallmentArrears);
//                     RequestBody4 += STRSUBSTNO('"installment_due_date":"%1",', DELCHR(FORMAT(Loan."Expected Date of Completion",0,9),'=','-'));
//                     RequestBody4 += STRSUBSTNO('"latest_payment_amount":"%1",', '');
//                     RequestBody4 += STRSUBSTNO('"latest_payment_date":"%1",', DELCHR(FORMAT(Loan."Last Pay Date",0,9),'=','-'));
//                     RequestBody5 += STRSUBSTNO('"lenders_branch_code":"%1",', "Global Dimension 2 Code");
//                     RequestBody5 += STRSUBSTNO('"lenders_branch_name":"%1",', "Global Dimension 2 Code");
//                     RequestBody5 += STRSUBSTNO('"lenders_registered_name":"%1",', CompanyInfo.Name);
//                     RequestBody5 += STRSUBSTNO('"lenders_trading_name":"%1",', CompanyInfo.Name);
//                     RequestBody5 += STRSUBSTNO('"main_telephone_number":"%1",', '');
//                     RequestBody5 += STRSUBSTNO('"nationality":"%1",', "Country/Region Code");
//                     RequestBody5 += STRSUBSTNO('"number_of_shares":"%1",', '');
//                     RequestBody5 += STRSUBSTNO('"original_amount":"%1",', Loan."Approved Amount");
//                     RequestBody5 += STRSUBSTNO('"other_telephone_number":"%1",', '');
//                     RequestBody5 += STRSUBSTNO('"overdue_balance":"%1",',Loan."Outstanding Penalty"-(Loan.Repayment+Loan.Repayment*Loan.Interest*0.01/12));
//                     IF InArrears THEN
//                     RequestBody2 += STRSUBSTNO('"overdue_date":"%1",', DELCHR(FORMAT(RepaymentDate2,0,9),'=','-'))
//                     ELSE
//                     RequestBody2 += STRSUBSTNO('"overdue_date":"%1",', DELCHR(FORMAT(NextRepaymentDate,0,9),'=','-'));
//                     RequestBody5 += STRSUBSTNO('"payment_frequency":"%1",', Loan."Repayment Frequency");
//                     RequestBody5 += STRSUBSTNO('"performing_npl_indicator":"%1",', Loan."Loans Category-SASRA");
//                     RequestBody5 += STRSUBSTNO('"physical_address1":"%1",', County);
//                     RequestBody5 += STRSUBSTNO('"physical_address2":"%1",', '');
//                     RequestBody5 += STRSUBSTNO('"physical_location_country":"%1",', "Country/Region Code");
//                     RequestBody5 += STRSUBSTNO('"physical_location_town":"%1",', '');
//                     RequestBody5 += STRSUBSTNO('"pin_number":"%1",', Pin);
//                     RequestBody5 += STRSUBSTNO('"plot_number":"%1",', '');
//                     RequestBody5 += STRSUBSTNO('"post_code":"%1",', "Post Code");
//                     RequestBody5 += STRSUBSTNO('"postal_address1":"%1",', County);
//                     RequestBody5 += STRSUBSTNO('"postal_address2":"%1",', '');
//                     RequestBody5 += STRSUBSTNO('"previous_registration_number":"%1",', '');
//                     RequestBody5 += STRSUBSTNO('"registered_name":"%1",', CompanyInfo.Name);
//                     RequestBody5 += STRSUBSTNO('"registration_date":"%1",', '');
//                     RequestBody5 += STRSUBSTNO('"registration_number":"%1",', '');
//                     RequestBody5 += STRSUBSTNO('"repayment_period":"%1",', Loan.Installments);
//                     RequestBody5 += STRSUBSTNO('"security_type":"%1",', 'U');
//                     RequestBody5 += STRSUBSTNO('"town":"%1",', '');
//                     RequestBody5 += STRSUBSTNO('"trading_name":"%1",', '');
//                     RequestBody5 += STRSUBSTNO('"trading_status":"%1",', '');
//                     RequestBody5 += STRSUBSTNO('"trading_status_date":"%1",', '');
//                     RequestBody5 += STRSUBSTNO('"vat_number":"%1",', '');
//                     RequestBody5 := DELCHR(RequestBody5,'>',',');
//                 RequestBody5+='}';
//             RequestBody5+=']';
//         RequestBody5+='}';

//         Response:=COPYSTR(RequestBody,1,1024)+COPYSTR(RequestBody2,1,1024)+COPYSTR(RequestBody3,1,1024)+COPYSTR(RequestBody4,1,1024)+COPYSTR(RequestBody5,1,1024);
//          EXIT(Response);
//         END;
//         END*/

//     end;


//     procedure MonthlyCollateralRegister(Loan: Record Loans; CallbackURL: Text) Response: Text
//     var
//         RequestBody: Text[1024];
//         RequestBody2: Text[1024];
//         RequestBody3: Text[1024];
//         RequestBody4: Text[1024];
//         RequestBody5: Text[1024];
//         LoanGuarantors: Record "Loan Guarantors and Security";
//         SecuritiesRegister: Record "Salary Header";
//     begin
//         /*WITH Members DO BEGIN
//           LoanGuarantors.RESET;
//           LoanGuarantors.SETRANGE("Loan No", Loan."Loan  No.");
//           LoanGuarantors.SETRANGE("Guarantor Type" , LoanGuarantors."Guarantor Type"::Collateral);
//           IF LoanGuarantors.FIND('-') THEN BEGIN
//             SecuritiesRegister.RESET;
//            // SecuritiesRegister.SETRANGE("No.", LoanGuarantors."Collateral Reg. No.");
//             SecuritiesRegister.SETRANGE("Account No.", LoanGuarantors."Account No.");

//             IF SecuritiesRegister.FIND('-') THEN BEGIN
//             RequestBody+='{';
//             RequestBody += STRSUBSTNO('"data_ref":"%1",','CR');
//             RequestBody += STRSUBSTNO('"institution_ref":"%1",','');
//             RequestBody += STRSUBSTNO('"is_final_submission":"%1",', 'true');
//             RequestBody += STRSUBSTNO('"submission_date":"%1",', DELCHR(FORMAT(TODAY,0,9),'=','-'));
//             RequestBody += STRSUBSTNO('"submission_type":"%1",','M');
//             RequestBody += STRSUBSTNO('"template_version":"%1",','');
//             RequestBody += STRSUBSTNO('"callback_url":"%1",','');
//             RequestBody += '"data": [';
//                 RequestBody+='{';
//                    RequestBody += STRSUBSTNO(' "account_number":"%1",',Loan."Account No");
//                     RequestBody += STRSUBSTNO('"client_number":"%1",',"No.");
//                     RequestBody += STRSUBSTNO('"collateral_currency":"%1",',"Currency Code");
//                     RequestBody += STRSUBSTNO('"collateral_expiry_date":"%1",','');
//                    // RequestBody += STRSUBSTNO('"collateral_forced_sale_value":"%1",',SecuritiesRegister."Forced Sale Value");
//                     RequestBody += STRSUBSTNO('"collateral_reference_number":"%1",','');

//                     IF SecuritiesRegister."Collateral Type"= SecuritiesRegister."Collateral Type"::"7" THEN
//                       RequestBody += STRSUBSTNO('"collateral_type":"%1",','A')
//                     ELSE IF SecuritiesRegister."Collateral Type"= SecuritiesRegister."Collateral Type"::"Real Estate" THEN
//                       RequestBody += STRSUBSTNO('"collateral_type":"%1",','B')
//                     ELSE IF SecuritiesRegister."Collateral Type"= SecuritiesRegister."Collateral Type"::"6" THEN
//                       RequestBody += STRSUBSTNO('"collateral_type":"%1",','H')
//                      ELSE IF SecuritiesRegister."Collateral Type"= SecuritiesRegister."Collateral Type"::"Plant and Equipment" THEN
//                       RequestBody += STRSUBSTNO('"collateral_type":"%1",','G')
//                      ELSE IF SecuritiesRegister."Collateral Type"= SecuritiesRegister."Collateral Type"::"Marketable Securities" THEN
//                        RequestBody += STRSUBSTNO('"collateral_type":"%1",','E')
//                      ELSE IF SecuritiesRegister."Collateral Type"= SecuritiesRegister."Collateral Type"::Inventory THEN
//                        RequestBody += STRSUBSTNO('"collateral_type":"%1",','F')
//                      END;



//                     RequestBody += STRSUBSTNO('"collateral_valuation_amount":"%1",',SecuritiesRegister."Collateral Value");
//                    // RequestBody += STRSUBSTNO('"last_evaluation_date":"%1",',SecuritiesRegister."Last Valuation Date");
//                     RequestBody += STRSUBSTNO('"lenders_branch_code":"%1",',"Global Dimension 2 Code");
//                     RequestBody += STRSUBSTNO('"lenders_branch_name":"%1",',"Global Dimension 2 Code");
//                     RequestBody += STRSUBSTNO('"lenders_registered_name":"%1",',CompanyInfo.Name);
//                     RequestBody += STRSUBSTNO('"lenders_trading_name":"%1",',CompanyInfo.Name);
//                     RequestBody += STRSUBSTNO('"multiple_shared_collateral":"%1",','');
//                     RequestBody += STRSUBSTNO('"next_value_date":"%1",','');
//                     RequestBody += STRSUBSTNO('"other_id_doc_no":"%1",','');
//                     RequestBody += STRSUBSTNO('"other_id_doc_type":"%1",','');
//                     RequestBody += STRSUBSTNO('"pin_number":"%1",',Pin);
//                     RequestBody += STRSUBSTNO('"portion_shared_collateral":"%1",','');
//                     RequestBody += STRSUBSTNO('"primary_id_doc_no":"%1",',"ID No.");
//                     RequestBody += STRSUBSTNO('"primary_id_doc_type":"%1",','001');
//                     RequestBody += STRSUBSTNO('"recovery_type":"%1",','');
//                     RequestBody += STRSUBSTNO(' "secondary_id_doc_no":"%1",','');
//                     RequestBody += STRSUBSTNO('"secondary_id_doc_type":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"shared_collateral":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"vat_number":"%1",','');
//                     RequestBody2 := DELCHR(RequestBody2,'>',',');
//                 RequestBody2+='},';
//                 RequestBody2+='{';
//                     RequestBody2 += STRSUBSTNO('"account_number":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"client_number":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"collateral_currency":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"collateral_expiry_date":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"collateral_forced_sale_value":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"collateral_reference_number":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"collateral_type":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"collateral_valuation_amount":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"last_evaluation_date":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"lenders_branch_code":"%1",',"Global Dimension 2 Code");
//                     RequestBody2 += STRSUBSTNO('"lenders_branch_name":"%1",',"Global Dimension 2 Code");
//                     RequestBody2 += STRSUBSTNO('"lenders_registered_name":"%1",',CompanyInfo.Name);
//                     RequestBody2 += STRSUBSTNO('"lenders_trading_name":"%1",',CompanyInfo.Name);
//                     RequestBody2 += STRSUBSTNO('"multiple_shared_collateral":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"next_value_date":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"other_id_doc_no":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"other_id_doc_type":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"pin_number":"%1",',Pin);
//                     RequestBody2 += STRSUBSTNO('"portion_shared_collateral":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"primary_id_doc_no":"%1",',"ID No.");
//                     RequestBody2 += STRSUBSTNO('"primary_id_doc_type":"%1",','001');
//                     RequestBody2 += STRSUBSTNO('"recovery_type":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"secondary_id_doc_no":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"secondary_id_doc_type":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"shared_collateral":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"vat_number":"%1",','');
//                     RequestBody3 := DELCHR(RequestBody3,'>',',');
//                 RequestBody3+='}';
//             RequestBody3+=']';
//         RequestBody3+='}';
//         Response:=COPYSTR(RequestBody,1,1024)+COPYSTR(RequestBody2,1,1024)+COPYSTR(RequestBody3,1,1024);
//          EXIT(Response);
//         END;
//         END;*/
//         //END;

//     end;


//     procedure MontlyStakeholderInformation(Loan: Record Loans; CallbackURL: Text) Response: Text
//     var
//         RequestBody: Text[1024];
//         RequestBody2: Text[1024];
//         RequestBody3: Text[1024];
//         RequestBody4: Text[1024];
//         RequestBody5: Text[1024];
//     begin
//         /*WITH Members DO BEGIN
//           WITH Members DO BEGIN
//            Members.RESET;
//           Members.SETRANGE("No.", Loan."Client Code");
//           IF Members.FIND('-') THEN BEGIN

//           IF Gender=Gender::Female THEN GenderAcc:='M' ELSE GenderAcc := 'F';

//         RequestBody+='{';
//             RequestBody += STRSUBSTNO('"data_ref":"%1",','SI');
//             RequestBody += STRSUBSTNO('"institution_ref":"%1",','');
//             RequestBody += STRSUBSTNO('"is_final_submission":"%1",','true');
//             RequestBody += STRSUBSTNO('"submission_date":"%1",',DELCHR(FORMAT(TODAY,0,9),'=','-'));
//             RequestBody += STRSUBSTNO('"submission_type":"%1",','M');
//             RequestBody += STRSUBSTNO('"template_version":"%1",','');
//             RequestBody += STRSUBSTNO('"callback_url":"%1",','');
//             RequestBody += '"data": [';
//                 RequestBody+='{';
//                     RequestBody += STRSUBSTNO('"account_number":"%1",',Loan."Account No");
//                     RequestBody += STRSUBSTNO('"client_number":"%1",',"No.");
//                     RequestBody += STRSUBSTNO('"company_registration_number":"%1",','');
//                     RequestBody += STRSUBSTNO('"country":"%1",',"Country/Region Code");
//                     RequestBody += STRSUBSTNO('"dob_or_date_of_reg":"%1",',DELCHR(FORMAT("Date of Birth",0,9),'=','-'));
//                     RequestBody += STRSUBSTNO('"email":"%1",',"E-Mail");
//                     RequestBody += STRSUBSTNO('"forename1":"%1",',Name);
//                     RequestBody += STRSUBSTNO('"forename2":"%1",',"Name 2");
//                     RequestBody += STRSUBSTNO('"forename3":"%1",','');
//                     RequestBody += STRSUBSTNO('"gender":"%1",',GenderAcc);
//                     RequestBody += STRSUBSTNO('"home_telephone_number":"%1",',"Mobile Phone No");
//                     RequestBody += STRSUBSTNO('"mobile_telephone_number":"%1",',"Mobile Phone No");
//                     RequestBody += STRSUBSTNO('"nationality":"%1",',"Country/Region Code");
//                     RequestBody += STRSUBSTNO('"other_id_doc_no":"%1",','');
//                     RequestBody += STRSUBSTNO('"other_id_doc_type":"%1",','');
//                     RequestBody += STRSUBSTNO('"percent_shares_in_company":"%1",','');
//                     RequestBody += STRSUBSTNO('"physical_address1":"%1",',County);
//                     RequestBody += STRSUBSTNO('"physical_address2":"%1",','');
//                     RequestBody += STRSUBSTNO('"physical_address3":"%1",','');
//                     RequestBody += STRSUBSTNO('"physical_location_country":"%1",',"Country/Region Code");
//                     RequestBody += STRSUBSTNO('"physical_location_town":"%1",','');
//                     RequestBody += STRSUBSTNO('"pin_number":"%1",',Pin);
//                     RequestBody += STRSUBSTNO('"plot_number":"%1",','');
//                     RequestBody += STRSUBSTNO('"post_code":"%1",',"Post Code");
//                     RequestBody += STRSUBSTNO('"postal_address1":"%1",',County);
//                     RequestBody += STRSUBSTNO('"postal_address2":"%1",','');
//                     RequestBody += STRSUBSTNO('"previous_registration_number":"%1",','');
//                     RequestBody += STRSUBSTNO('"primary_id_doc_no":"%1",',"ID No.");
//                     RequestBody += STRSUBSTNO('"primary_id_doc_type":"%1",','001');
//                     RequestBody += STRSUBSTNO('"salutation":"%1",','');
//                     RequestBody += STRSUBSTNO('"secondary_id_doc_no":"%1",','');
//                     RequestBody += STRSUBSTNO('"secondary_id_doc_type":"%1",','');
//                     RequestBody += STRSUBSTNO('"stakeholder_type":"%1",','');
//                     RequestBody += STRSUBSTNO('"surname":"%1",',"Name 2");
//                     RequestBody += STRSUBSTNO('"town":"%1",',City);
//                     RequestBody2 += STRSUBSTNO('"vat_number":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"work_telephone_number":"%1",',"Mobile Phone No");
//                     RequestBody2 := DELCHR(RequestBody2,'>',',');
//                 RequestBody2+='},';
//                 RequestBody2+='{';
//                     RequestBody2 += STRSUBSTNO('"account_number":"%1",',Loan."Account No");
//                     RequestBody2 += STRSUBSTNO('"client_number":"%1",',"No.");
//                     RequestBody2 += STRSUBSTNO('"company_registration_number":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"country":"%1",',"Country/Region Code");
//                     RequestBody2 += STRSUBSTNO('"dob_or_date_of_reg":"%1",',DELCHR(FORMAT("Date of Birth",0,9),'=','-'));
//                     RequestBody2 += STRSUBSTNO('"email":"%1",',"E-Mail");
//                     RequestBody2 += STRSUBSTNO('"forename1":"%1",',Name);
//                     RequestBody2 += STRSUBSTNO('"forename2":"%1",',"Name 2");
//                     RequestBody2 += STRSUBSTNO('"forename3":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"gender":"%1",',GenderAcc);
//                     RequestBody2 += STRSUBSTNO('"home_telephone_number":"%1",',"Mobile Phone No");
//                     RequestBody2 += STRSUBSTNO('"mobile_telephone_number":"%1",',"Mobile Phone No");
//                     RequestBody2 += STRSUBSTNO('"nationality":"%1",',"Country/Region Code");
//                     RequestBody2 += STRSUBSTNO('"other_id_doc_no":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"other_id_doc_type":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"percent_shares_in_company":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"physical_address1":"%1",',County);
//                     RequestBody2 += STRSUBSTNO('"physical_address2":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"physical_address3":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"physical_location_country":"%1",',"Country/Region Code");
//                     RequestBody2 += STRSUBSTNO('"physical_location_town":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"pin_number":"%1",',Pin);
//                     RequestBody2 += STRSUBSTNO('"plot_number":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"post_code":"%1",',"Post Code");
//                     RequestBody2 += STRSUBSTNO('"postal_address1":"%1",',County);
//                     RequestBody2 += STRSUBSTNO('"postal_address2":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"previous_registration_number":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"primary_id_doc_no":"%1",',"ID No.");
//                     RequestBody3 += STRSUBSTNO('"primary_id_doc_type":"%1",','001');
//                     RequestBody3 += STRSUBSTNO('"salutation":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"secondary_id_doc_no":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"secondary_id_doc_type":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"stakeholder_type":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"surname":"%1",',"Name 2");
//                     RequestBody3 += STRSUBSTNO('"town":"%1",',City);
//                     RequestBody3 += STRSUBSTNO('"vat_number":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"work_telephone_number":"%1",',"Mobile Phone No");
//                     RequestBody3 := DELCHR(RequestBody3,'>',',');
//                 RequestBody3+='}';
//             RequestBody3+=']';
//         RequestBody3+='}';
//         Response:=COPYSTR(RequestBody,1,1024)+COPYSTR(RequestBody2,1,1024)+COPYSTR(RequestBody3,1,1024);
//          EXIT(Response);
//         END;
//         END;
//         END;*/

//     end;


//     procedure MontlyGuarantorInformation(Loan: Record Loans; CallbackURL: Text) Response: Text
//     var
//         RequestBody: Text[1024];
//         RequestBody2: Text[1024];
//         RequestBody3: Text[1024];
//         RequestBody4: Text[1024];
//         RequestBody5: Text[1024];
//         LoanGuarantors: Record "Loan Guarantors and Security";
//     begin
//         /*WITH Members DO BEGIN
//           LoanGuarantors.RESET;
//           LoanGuarantors.SETRANGE("Loan No", Loan."Loan  No.");
//           IF LoanGuarantors.FIND('-') THEN BEGIN

//            IF "Marital Status"= "Marital Status"::Single THEN
//              Mstatus:= 'S' ELSE IF "Marital Status"= "Marital Status"::Married THEN Mstatus:= 'M' ELSE IF "Marital Status"= "Marital Status"::Divorced
//               THEN Mstatus:= 'D' ELSE IF ("Marital Status"= "Marital Status"::Widower) OR ("Marital Status"= "Marital Status"::Widow) THEN Mstatus:= 'W';

//             RequestBody+='{';
//             RequestBody += STRSUBSTNO('"data_ref":"%1",','GI');
//             RequestBody += STRSUBSTNO('"institution_ref":"%1",','');
//             RequestBody += STRSUBSTNO('"is_final_submission":"%1",','true');
//             RequestBody += STRSUBSTNO('"submission_date":"%1",',DELCHR(FORMAT(TODAY,0,9),'=','-'));
//             RequestBody += STRSUBSTNO('"submission_type":"%1",','M');
//             RequestBody += STRSUBSTNO('"template_version":"%1",','');
//             RequestBody += STRSUBSTNO('"callback_url":"%1",','');
//             RequestBody += '"data": [';
//                 RequestBody+='{';
//                     RequestBody += STRSUBSTNO('"account_number":"%1",',Loan."Account No");
//                     RequestBody += STRSUBSTNO('"client_number":"%1",', "No.");
//                     RequestBody += STRSUBSTNO('"country":"%1",', "Country/Region Code");
//                     RequestBody += STRSUBSTNO('"dob_or_reg_date":"%1",',DELCHR(FORMAT("Date of Birth",0,9),'=','-'));
//                     RequestBody += STRSUBSTNO('"employee_name":"%1",',"Employer Code");
//                     RequestBody += STRSUBSTNO('"employment_type":"%1",','');
//                     RequestBody += STRSUBSTNO('"forename1":"%1",',Name);
//                     RequestBody += STRSUBSTNO('"forename2":"%1",',"Name 2");
//                     RequestBody += STRSUBSTNO('"forename3":"%1",','');
//                     RequestBody += STRSUBSTNO('"gender":"%1",',GenderAcc);
//                     RequestBody += STRSUBSTNO('"group_name":"%1",','');
//                     RequestBody += STRSUBSTNO('"guarantee_limit":"%1",',Loan."Approved Amount");

//                     IF LoanGuarantors."Guarantor Type" = LoanGuarantors."Guarantor Type"::Collateral THEN BEGIN
//                     RequestBody += STRSUBSTNO('"guarantee_type":"%1",','F');
//                     RequestBody += STRSUBSTNO('"guarantor_relationship":"%1",','C');
//                     END ELSE IF LoanGuarantors."Guarantor Type" = LoanGuarantors."Guarantor Type"::Guarantor THEN BEGIN
//                       RequestBody += STRSUBSTNO('"guarantee_type":"%1",','B');
//                       RequestBody += STRSUBSTNO('"guarantor_relationship":"%1",','A');
//                    END ELSE BEGIN
//                       RequestBody += STRSUBSTNO('"guarantee_type":"%1",','C');
//                       RequestBody += STRSUBSTNO('"guarantor_relationship":"%1",','B');
//                     END;


//                     RequestBody += STRSUBSTNO('"home_telephone_number":"%1",',"Mobile Phone No");
//                     RequestBody += STRSUBSTNO('"lenders_branch_code":"%1",',"Global Dimension 2 Code");
//                     RequestBody += STRSUBSTNO('"lenders_branch_name":"%1",',"Global Dimension 2 Code");
//                     RequestBody += STRSUBSTNO('"lenders_registered_name":"%1",',CompanyInfo.Name);
//                     RequestBody += STRSUBSTNO('"lenders_trading_name":"%1",',CompanyInfo.Name);
//                     RequestBody += STRSUBSTNO('"marital_status":"%1",',Mstatus);
//                     RequestBody += STRSUBSTNO('"mobile_telephone_number":"%1",',"Mobile Phone No");
//                     RequestBody += STRSUBSTNO('"nationality":"%1",','');
//                     RequestBody += STRSUBSTNO('"other_id_doc_no":"%1",','');
//                     RequestBody += STRSUBSTNO('"other_id_doc_type":"%1",','');
//                     RequestBody += STRSUBSTNO('"physical_address1":"%1",',County);
//                     RequestBody += STRSUBSTNO('"physical_address2":"%1",','');
//                     RequestBody += STRSUBSTNO('"physical_location_country":"%1",',"Country/Region Code");
//                     RequestBody += STRSUBSTNO('"physical_location_town":"%1",','');
//                     RequestBody += STRSUBSTNO('"plot_number":"%1",','');
//                     RequestBody += STRSUBSTNO('"post_code":"%1",',"Post Code");
//                     RequestBody += STRSUBSTNO('"postal_address1":"%1",',County);
//                     RequestBody += STRSUBSTNO('"postal_address2":"%1",','');
//                     RequestBody += STRSUBSTNO('"primary_id_doc_no":"%1",','');
//                     RequestBody += STRSUBSTNO('"primary_id_doc_type":"%1",','001');
//                     RequestBody += STRSUBSTNO('"salary_band":"%1",','');
//                     RequestBody += STRSUBSTNO('"secondary_id_doc_no":"%1",','');
//                     RequestBody += STRSUBSTNO('"secondary_id_doc_type":"%1",','');
//                     RequestBody += STRSUBSTNO('"surname":"%1",',"Name 2");
//                     RequestBody += STRSUBSTNO('"town":"%1",','');
//                     RequestBody += STRSUBSTNO('"work_telephone_number":"%1",',"Mobile Phone No");
//                     RequestBody := DELCHR(RequestBody,'>',',');
//                 RequestBody+='},';
//                 RequestBody+='{';
//                     RequestBody3 += STRSUBSTNO('"account_number":"%1",',Loan."Account No");
//                     RequestBody3 += STRSUBSTNO('"client_number":"%1",',"No.");
//                     RequestBody3 += STRSUBSTNO('"country":"%1",',"Country/Region Code");
//                     RequestBody3 += STRSUBSTNO('"dob_or_reg_date":"%1",',DELCHR(FORMAT("Date of Birth",0,9),'=','-'));
//                     RequestBody3 += STRSUBSTNO('"employee_name":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"employment_type":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"forename1":"%1",',Name);
//                     RequestBody3 += STRSUBSTNO('"forename2":"%1",',"Name 2");
//                     RequestBody3 += STRSUBSTNO('"forename3":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"gender":"%1",',GenderAcc);
//                     RequestBody3 += STRSUBSTNO('"group_name":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"guarantee_limit":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"guarantee_type":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"guarantor_relationship":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"home_telephone_number":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"lenders_branch_code":"%1",',"Global Dimension 2 Code");
//                     RequestBody3 += STRSUBSTNO('"lenders_branch_name":"%1",',"Global Dimension 2 Code");
//                     RequestBody3 += STRSUBSTNO('"lenders_registered_name":"%1",',CompanyInfo.Name);
//                     RequestBody3 += STRSUBSTNO('"lenders_trading_name":"%1",',CompanyInfo.Name);
//                     RequestBody3 += STRSUBSTNO('"marital_status":"%1",',Mstatus);
//                     RequestBody3 += STRSUBSTNO('"mobile_telephone_number":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"nationality":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"other_id_doc_no":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"other_id_doc_type":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"physical_address1":"%1",',County);
//                     RequestBody3 += STRSUBSTNO('"physical_address2":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"physical_location_country":"%1",',"Country/Region Code");
//                     RequestBody3 += STRSUBSTNO('"physical_location_town":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"plot_number":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"post_code":"%1",',"Post Code");
//                     RequestBody3 += STRSUBSTNO('"postal_address1":"%1",',County);
//                     RequestBody3 += STRSUBSTNO('"postal_address2":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"primary_id_doc_no":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"primary_id_doc_type":"%1",','001');
//                     RequestBody3 += STRSUBSTNO('"salary_band":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"secondary_id_doc_no":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"secondary_id_doc_type":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"surname":"%1",',"Name 2");
//                     RequestBody3 += STRSUBSTNO('"town":"%1",','');
//                     RequestBody3 += STRSUBSTNO('"work_telephone_number":"%1",',"Mobile Phone No");
//                     RequestBody3 := DELCHR(RequestBody3,'>',',');
//                 RequestBody3+='}';
//             RequestBody3+=']';
//         RequestBody3+='}';
//         Response:=COPYSTR(RequestBody,1,1024)+COPYSTR(RequestBody3,1,1024);
//          EXIT(Response);
//         END;
//         END;*/

//     end;


//     procedure MonthlyBouncedChequeInformation(Loan: Record Loans; CallbackURL: Text) Response: Text
//     var
//         RequestBody: Text[1024];
//         RequestBody2: Text[1024];
//         RequestBody3: Text[1024];
//         RequestBody4: Text[1024];
//         RequestBody5: Text[1024];
//         CashierTrans: Record "Cashier Transactions";
//     begin
//         /*WITH Members DO BEGIN
//           CashierTrans.RESET;
//           CashierTrans.SETRANGE("Member No.", Loan."Client Code");
//           CashierTrans.SETRANGE(Status, CashierTrans.Status::Cancelled);

//           { CashierTrans.RESET;
//           CashierTrans.SETRANGE(Changed, Loan."Interest Date");
//           CashierTrans.SETRANGE("Cheque Status", CashierTrans."Cheque Status"::"2");}
//           IF CashierTrans.FIND('-') THEN BEGIN

//             IF Status= Status::Blocked THEN AStatus := 'F'
//            ELSE
//            IF Status= Status::Dormant THEN AStatus := 'B'
//            ELSE
//            IF Status= Status::"Re-instated" THEN AStatus := 'K'
//            ELSE
//            IF Status= Status::Deceased THEN AStatus := 'C'
//            ELSE
//            IF Status= Status::Withdrawn THEN AStatus := 'H'
//            ELSE
//            IF Status= Status::Retired THEN AStatus := 'L'
//             ELSE
//            IF Status= Status::Termination THEN AStatus := 'M'
//            ELSE
//            IF Status= Status::Resigned THEN AStatus := 'A';

//         RequestBody+='{';
//             RequestBody += STRSUBSTNO('"data_ref":"%1",','BC');
//             RequestBody += STRSUBSTNO('"institution_ref":"%1",','');
//             RequestBody += STRSUBSTNO('"is_final_submission":"%1",','true');
//             RequestBody += STRSUBSTNO('"submission_date":"%1",',DELCHR(FORMAT(TODAY,0,9),'=','-'));
//             RequestBody += STRSUBSTNO('"submission_type":"%1",','M');
//             RequestBody += STRSUBSTNO('"template_version":"%1",','');
//             RequestBody += STRSUBSTNO('"callback_url":"%1",','');
//             RequestBody += '"data": [';
//                 RequestBody+='{';
//                     RequestBody += STRSUBSTNO('"account_number":"%1",',CashierTrans."Account Name");
//                     RequestBody += STRSUBSTNO('"account_status":"%1",',AStatus);
//                     RequestBody += STRSUBSTNO('"branch_code_on_cheque":"%1",','');
//                     RequestBody += STRSUBSTNO('"cheque_account_type":"%1",','B');
//                     RequestBody += STRSUBSTNO('"cheque_amount":"%1",',CashierTrans."Amount Received");
//                     RequestBody += STRSUBSTNO('"cheque_bounce_date":"%1",',CashierTrans."Posting Date");
//                     RequestBody += STRSUBSTNO('"cheque_bounce_reason_code":"%1",',CashierTrans."Authorised by");
//                     RequestBody += STRSUBSTNO('"cheque_currency":"%1",','');
//                     RequestBody += STRSUBSTNO('"cheque_date":"%1",',CashierTrans."Payment Date");
//                     RequestBody += STRSUBSTNO('"cheque_number":"%1",',CashierTrans."Cheque No.");
//                     RequestBody += STRSUBSTNO('"client_number":"%1",',CashierTrans."Member No.");
//                     RequestBody := DELCHR(RequestBody,'>',',');
//                 RequestBody+='},';
//                 RequestBody+='{';
//                     RequestBody += STRSUBSTNO('"account_number":"%1",',CashierTrans."Account Name");
//                     RequestBody += STRSUBSTNO('"account_status":"%1",',AStatus);
//                     RequestBody += STRSUBSTNO('"branch_code_on_cheque":"%1",','');
//                     RequestBody += STRSUBSTNO('"cheque_account_type":"%1",','B');
//                     RequestBody += STRSUBSTNO('"cheque_amount":"%1",',CashierTrans."Amount Received");
//                     RequestBody += STRSUBSTNO('"cheque_bounce_date":"%1",',CashierTrans."Posting Date");
//                     RequestBody += STRSUBSTNO('"cheque_bounce_reason_code":"%1",',CashierTrans."Authorised by");
//                     RequestBody += STRSUBSTNO('"cheque_currency":"%1",','');
//                     RequestBody += STRSUBSTNO('"cheque_date":"%1",',CashierTrans."Cheque/Bank Slip Date");
//                     RequestBody += STRSUBSTNO('"cheque_number":"%1",',CashierTrans."Cheque No.");
//                     RequestBody += STRSUBSTNO('"client_number":"%1",',"No.");
//                     RequestBody := DELCHR(RequestBody,'>',',');
//                 RequestBody+='},';
//                 RequestBody+='{';
//                     RequestBody2 += STRSUBSTNO('"account_number":"%1",',Loan."Account No");
//                     RequestBody2 += STRSUBSTNO('"account_status":"%1",',AStatus);
//                     RequestBody2 += STRSUBSTNO('"branch_code_on_cheque":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"cheque_account_type":"%1",','B');
//                     RequestBody2 += STRSUBSTNO('"cheque_amount":"%1",',CashierTrans."Amount Received");
//                     RequestBody2 += STRSUBSTNO('"cheque_bounce_date":"%1",',CashierTrans."Posting Date");
//                     RequestBody2 += STRSUBSTNO('"cheque_bounce_reason_code":"%1",',CashierTrans."Authorised by");
//                     RequestBody2 += STRSUBSTNO('"cheque_currency":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"cheque_date":"%1",',CashierTrans."Cheque/Bank Slip Date");
//                     RequestBody2 += STRSUBSTNO('"cheque_number":"%1",',CashierTrans."Cheque No.");
//                     RequestBody2 += STRSUBSTNO('"client_number":"%1",',"No.");
//                     RequestBody2 := DELCHR(RequestBody2,'>',',');
//                 RequestBody2+='}';
//             RequestBody2+=']';
//         RequestBody2+='}';
//         Response:=COPYSTR(RequestBody,1,1024)+COPYSTR(RequestBody2,1,1024);
//          EXIT(Response);
//         END;
//         END;
//         */

//     end;


//     procedure MonthlyFraudulentActivity(Loan: Record Loans; CallbackURL: Text) Response: Text
//     var
//         RequestBody: Text[1024];
//         RequestBody2: Text[1024];
//         RequestBody3: Text[1024];
//         RequestBody4: Text[1024];
//         RequestBody5: Text[1024];
//     begin
//         //Dont Uncommment THIS
//         /*RequestBody+='{';
//             RequestBody += STRSUBSTNO('"data_ref":"%1",','FA');
//             RequestBody += STRSUBSTNO('"institution_ref":"%1",','');
//             RequestBody += STRSUBSTNO('"is_final_submission":"%1",','true');
//             RequestBody += STRSUBSTNO('"submission_date":"%1",',DELCHR(FORMAT(TODAY,0,9),'=','-'));
//             RequestBody += STRSUBSTNO('"submission_type":"%1",','M');
//             RequestBody += STRSUBSTNO('"template_version":"%1",','');
//             RequestBody += STRSUBSTNO('"callback_url":"%1",','');
//             RequestBody +='"data": [';
//                 RequestBody+='{';
//                     RequestBody += STRSUBSTNO('"account_number":"%1",',Loan."Disbursement Account No");
//                     RequestBody += STRSUBSTNO('"amount":"%1",','');
//                     RequestBody += STRSUBSTNO('"client_number":"%1",','');
//                     RequestBody += STRSUBSTNO('"currency_code":"%1",','');
//                     RequestBody += STRSUBSTNO('"forensic_information":"%1",','');
//                     RequestBody += STRSUBSTNO('"fraud_incident_date":"%1",','');
//                     RequestBody += STRSUBSTNO('"fraud_report_date":"%1",','');
//                     RequestBody += STRSUBSTNO('"fraud_status":"%1",','');
//                     RequestBody += STRSUBSTNO('"fraud_type":"%1",','');
//                     RequestBody += STRSUBSTNO('"incident_details":"%1",','');
//                     RequestBody += STRSUBSTNO('"lenders_branch_code":"%1",',"Global Dimension 2 Code");
//                     RequestBody += STRSUBSTNO('"lenders_branch_name":"%1",',"Global Dimension 2 Code");
//                     RequestBody += STRSUBSTNO('"lenders_registered_name":"%1",',CompanyInfo.Name);
//                     RequestBody += STRSUBSTNO('"lenders_trading_name":"%1",',CompanyInfo.Name);
//                     RequestBody += STRSUBSTNO('"loss_amount":"%1",','');
//                     RequestBody := DELCHR(RequestBody,'>',',');
//                 RequestBody+='},';
//                 RequestBody+='{';
//                     RequestBody += STRSUBSTNO('"account_number":"%1",',Loan."Disbursement Account No");
//                     RequestBody += STRSUBSTNO('"amount":"%1",','');
//                     RequestBody += STRSUBSTNO('"client_number":"%1",','');
//                     RequestBody += STRSUBSTNO('"currency_code":"%1",','');
//                     RequestBody += STRSUBSTNO('"forensic_information":"%1",','');
//                     RequestBody += STRSUBSTNO('"fraud_incident_date":"%1",','');
//                     RequestBody += STRSUBSTNO('"fraud_report_date":"%1",','');
//                     RequestBody += STRSUBSTNO('"fraud_status":"%1",','');
//                     RequestBody += STRSUBSTNO('"fraud_type":"%1",','');
//                     RequestBody += STRSUBSTNO('"incident_details":"%1",','');
//                     RequestBody += STRSUBSTNO('"lenders_branch_code":"%1",',"Global Dimension 2 Code");
//                     RequestBody += STRSUBSTNO('"lenders_branch_name":"%1",',"Global Dimension 2 Code");
//                     RequestBody += STRSUBSTNO('"lenders_registered_name":"%1",',CompanyInfo.Name);
//                     RequestBody += STRSUBSTNO('"lenders_trading_name":"%1",',CompanyInfo.Name);
//                     RequestBody += STRSUBSTNO('"loss_amount":"%1",','');
//                     RequestBody := DELCHR(RequestBody,'>',',');
//                 RequestBody+='},';
//                 RequestBody+='{';
//                     RequestBody += STRSUBSTNO('"account_number":"%1",',Loan."Disbursement Account No");
//                     RequestBody += STRSUBSTNO('"amount":"%1",','');
//                     RequestBody += STRSUBSTNO('"client_number":"%1",','');
//                     RequestBody += STRSUBSTNO('"currency_code":"%1",','');
//                     RequestBody += STRSUBSTNO('"forensic_information":"%1",','');
//                     RequestBody += STRSUBSTNO('"fraud_incident_date":"%1",','');
//                     RequestBody += STRSUBSTNO('"fraud_report_date":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"fraud_status":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"fraud_type":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"incident_details":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"lenders_branch_code":"%1",',"Global Dimension 2 Code");
//                     RequestBody2 += STRSUBSTNO('"lenders_branch_name":"%1",',"Global Dimension 2 Code");
//                     RequestBody2 += STRSUBSTNO('"lenders_registered_name":"%1",',CompanyInfo.Name);
//                     RequestBody2 += STRSUBSTNO('"lenders_trading_name":"%1",',CompanyInfo.Name);
//                     RequestBody2 += STRSUBSTNO('"loss_amount":"%1",','');
//                     RequestBody2 := DELCHR(RequestBody2,'>',',');
//                 RequestBody2+='},';
//                 RequestBody2+='{';
//                     RequestBody2 += STRSUBSTNO('"account_number":"%1",',Loan."Disbursement Account No");
//                     RequestBody2 += STRSUBSTNO('"amount":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"client_number":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"currency_code":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"forensic_information":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"fraud_incident_date":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"fraud_report_date":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"fraud_status":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"fraud_type":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"incident_details":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"lenders_branch_code":"%1",',"Global Dimension 2 Code");
//                     RequestBody2 += STRSUBSTNO('"lenders_branch_name":"%1",',"Global Dimension 2 Code");
//                     RequestBody2 += STRSUBSTNO('"lenders_registered_name":"%1",',CompanyInfo.Name);
//                     RequestBody2 += STRSUBSTNO('"lenders_trading_name":"%1",',CompanyInfo.Name);
//                     RequestBody2 += STRSUBSTNO('"loss_amount":"%1",','');
//                     RequestBody2 := DELCHR(RequestBody2,'>',',');
//                 RequestBody2+='}';
//             RequestBody2+=']';
//         RequestBody2+='}';
//         Response:=COPYSTR(RequestBody,1,1024)+COPYSTR(RequestBody2,1,1024);
//          EXIT(Response);
//          */

//     end;


//     procedure DailyMobileFacilities(Loan: Record Loans; CallbackURL: Text) Response: Text
//     var
//         RequestBody: Text[1024];
//         RequestBody2: Text[1024];
//         RequestBody3: Text[1024];
//         RequestBody4: Text[1024];
//         RequestBody5: Text[1024];
//     begin
//         /*WITH Members DO BEGIN
//           WITH Members DO BEGIN
//            Members.RESET;
//           Members.SETRANGE("No.", Loan."Client Code");
//           IF Members.FIND('-') THEN BEGIN


//             IF Status= Status::Blocked THEN AStatus := 'F'
//            ELSE
//            IF Status= Status::Dormant THEN AStatus := 'B'
//            ELSE
//            IF Status= Status::"Re-instated" THEN AStatus := 'K'
//            ELSE
//            IF Status= Status::Deceased THEN AStatus := 'C'
//            ELSE
//            IF Status= Status::Withdrawn THEN AStatus := 'H'
//            ELSE
//            IF Status= Status::Retired THEN AStatus := 'L'
//             ELSE
//            IF Status= Status::Termination THEN AStatus := 'M'
//            ELSE
//            IF Status= Status::Resigned THEN AStatus := 'A';

//            //Arrears Calculation begin
//           LoanRepayment.RESET;
//           LoanRepayment.SETRANGE("Loan No.", Loan."Loan  No.");
//           LoanRepayment.SETFILTER("Repayment Date",'%1..%2', CALCDATE('-CM',TODAY), CALCDATE('CM',TODAY));
//           IF LoanRepayment.FIND('-') THEN BEGIN
//             EVALUATE(RepayCode1,LoanRepayment."Repayment Code");
//             RepaymentDate1:= LoanRepayment."Repayment Date";
//            END;

//           LoanRepayment.RESET;
//           LoanRepayment.SETRANGE("Loan No.", Loan."Loan  No.");
//           LoanRepayment.SETFILTER("Loan Amount",'>=%1',Loan."Outstanding Balance");
//           IF LoanRepayment.FIND('-') THEN BEGIN
//             EVALUATE(CurrCode,LoanRepayment."Repayment Code");
//             RepaymentDate2:= LoanRepayment."Repayment Date";
//            END;

//           //Installments
//           IF (CurrCode-RepayCode1) < 0 THEN BEGIN
//             InstallmentArrears:= (CurrCode-RepayCode1)*-1;
//              //Number of days
//             DaysArrears:= SaccoTrans.CalculateDays(RepaymentDate2,TODAY);
//             //End
//             InArrears:= TRUE;
//           END ELSE BEGIN
//             RepaymentDate1:=TODAY;
//              //Repayment Frequency
//             IF Loan."Repayment Frequency"=Loan."Repayment Frequency"::Daily THEN
//             NextRepaymentDate:=CALCDATE('1D',RepaymentDate1)
//             ELSE IF Loan."Repayment Frequency"=Loan."Repayment Frequency"::Weekly THEN
//             NextRepaymentDate:=CALCDATE('1W',RepaymentDate1)
//             ELSE IF Loan."Repayment Frequency"=Loan."Repayment Frequency"::Monthly THEN
//             NextRepaymentDate:=CALCDATE('1M+CM',RepaymentDate1)
//             ELSE IF Loan."Repayment Frequency"=Loan."Repayment Frequency"::Quaterly THEN
//             NextRepaymentDate:=CALCDATE('1Q',RepaymentDate1)
//             ELSE IF Loan."Repayment Frequency"=Loan."Repayment Frequency"::Yearly THEN
//             NextRepaymentDate:=CALCDATE('6M',RepaymentDate1)
//             ELSE IF Loan."Repayment Frequency"=Loan."Repayment Frequency"::"5" THEN
//             NextRepaymentDate:=CALCDATE('1Y',RepaymentDate1)
//           END;

//           Loan.CALCFIELDS(Loan."Outstanding Balance");


//         RequestBody+='{';
//             RequestBody += STRSUBSTNO('"data_ref":"%1",','MF');
//             RequestBody += STRSUBSTNO('"institution_ref":"%1",','');
//             RequestBody += STRSUBSTNO('"is_final_submission":"%1",','true');
//             RequestBody += STRSUBSTNO('"submission_date":"%1",',DELCHR(FORMAT(TODAY,0,9),'=','-'));
//             RequestBody += STRSUBSTNO('"submission_type":"%1",','D');
//             RequestBody += STRSUBSTNO('"template_version":"%1",','4');
//             RequestBody += STRSUBSTNO('"callback_url":"%1",','');
//             RequestBody += '"data": [';
//                 RequestBody+='{';
//                     RequestBody += STRSUBSTNO('"account_number":"%1",',Loan."Account No");
//                     RequestBody += STRSUBSTNO('"account_product_type":"%1",','');
//                     RequestBody += STRSUBSTNO('"account_status":"%1",',AStatus);
//                     RequestBody += STRSUBSTNO('"account_status_date":"%1",',DELCHR(FORMAT(TODAY,0,9),'=','-'));
//                     RequestBody += STRSUBSTNO('"current_balance_kes":"%1",', Loan."Outstanding Balance");
//                     RequestBody += STRSUBSTNO('"client_number":"%1",',"No.");
//                     RequestBody += STRSUBSTNO('"currency_facility":"%1",',"Currency Code");
//                     RequestBody += STRSUBSTNO('"current_balance":"%1",',Loan."Outstanding Balance");
//                     RequestBody += STRSUBSTNO('"days_arrears":"%1",',DaysArrears);
//                     RequestBody += STRSUBSTNO('"disbursement_date":"%1",',DELCHR(FORMAT(Loan."Loan Disbursement Date",0,9),'=','-'));
//                     RequestBody += STRSUBSTNO('"dob":"%1",',DELCHR(FORMAT("Date of Birth",0,9),'=','-'));
//                     RequestBody += STRSUBSTNO('"forename1":"%1",',Name);
//                     RequestBody += STRSUBSTNO('"forename2":"%1",',"Name 2");
//                     RequestBody += STRSUBSTNO('"forename3":"%1",','');
//                     RequestBody += STRSUBSTNO('"gender":"%1",',GenderAcc);
//                     RequestBody += STRSUBSTNO('"installment_amount":"%1",', Loan.Repayment);
//                     RequestBody += STRSUBSTNO('"installment_arrears":"%1",',InstallmentArrears);
//                     RequestBody += STRSUBSTNO('"installment_due_date":"%1",',DELCHR(FORMAT(Loan."Expected Date of Completion",0,9),'=','-'));
//                     RequestBody += STRSUBSTNO('"latest_payment_amount":"%1",','');
//                     RequestBody += STRSUBSTNO('"latest_payment_date":"%1",',DELCHR(FORMAT(Loan."Last Pay Date",0,9),'=','-'));
//                     RequestBody += STRSUBSTNO('"mobile_telephone_number":"%1",',"Mobile Phone No");
//                     RequestBody += STRSUBSTNO('"nationality":"%1",',"Country/Region Code");
//                     RequestBody += STRSUBSTNO('"original_amount":"%1",',Loan."Approved Amount");
//                     RequestBody += STRSUBSTNO('"overdue_balance":"%1",',Loan."Outstanding Penalty"-(Loan.Repayment+Loan.Repayment*Loan.Interest*0.01/12));
//                     IF InArrears THEN
//                     RequestBody2 += STRSUBSTNO('"overdue_date":"%1",', DELCHR(FORMAT(RepaymentDate2,0,9),'=','-'))
//                     ELSE
//                     RequestBody2 += STRSUBSTNO('"overdue_date":"%1",', DELCHR(FORMAT(NextRepaymentDate,0,9),'=','-'));
//                     RequestBody += STRSUBSTNO('"primary_id_doc_no":"%1",',"ID No.");
//                     RequestBody += STRSUBSTNO('"primary_id_doc_type":"%1",','001');
//                     RequestBody += STRSUBSTNO('"prudential_risk_classification":"%1",',Loan."Loans Category-SASRA");
//                     RequestBody += STRSUBSTNO('"repayment_period":"%1",',Loan.Installments);
//                     RequestBody2 += STRSUBSTNO('"surname":"%1",',"Name 2");
//                     RequestBody2 += STRSUBSTNO('"trading_as":"%1",',Occupation);
//                     RequestBody2 := DELCHR(RequestBody2,'>',',');
//                 RequestBody2+='},';
//                 RequestBody2+='{';
//                     RequestBody2 += STRSUBSTNO('"account_number":"%1",',Loan."Account No");
//                     RequestBody2 += STRSUBSTNO('"account_product_type":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"account_status":"%1",',AStatus);
//                     RequestBody2 += STRSUBSTNO('"account_status_date":"%1",',DELCHR(FORMAT(TODAY,0,9),'=','-'));
//                     RequestBody2 += STRSUBSTNO('"current_balance_kes":"%1",', Loan."Outstanding Balance");
//                     RequestBody2 += STRSUBSTNO('"client_number":"%1",',"No.");
//                     RequestBody2 += STRSUBSTNO('"currency_facility":"%1",',"Currency Code");
//                     RequestBody2 += STRSUBSTNO('"current_balance":"%1",',Loan."Outstanding Balance");
//                     RequestBody2 += STRSUBSTNO('"days_arrears":"%1",',DaysArrears);
//                     RequestBody2 += STRSUBSTNO('"disbursement_date":"%1",',DELCHR(FORMAT(Loan."Loan Disbursement Date",0,9),'=','-'));
//                     RequestBody2 += STRSUBSTNO('"dob":"%1",',DELCHR(FORMAT("Date of Birth",0,9),'=','-'));
//                     RequestBody2 += STRSUBSTNO('"forename1":"%1",',Name);
//                     RequestBody2 += STRSUBSTNO('"forename2":"%1",',"Name 2");
//                     RequestBody2 += STRSUBSTNO('"forename3":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"gender":"%1",',GenderAcc);
//                     RequestBody2 += STRSUBSTNO('"installment_amount":"%1",', Loan.Repayment);
//                     RequestBody2 += STRSUBSTNO('"installment_arrears":"%1",',InstallmentArrears);
//                     RequestBody2 += STRSUBSTNO('"installment_due_date":"%1",',DELCHR(FORMAT(Loan."Expected Date of Completion",0,9),'=','-'));
//                     RequestBody2 += STRSUBSTNO('"latest_payment_amount":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"latest_payment_date":"%1",',DELCHR(FORMAT(Loan."Last Pay Date",0,9),'=','-'));
//                     RequestBody2 += STRSUBSTNO('"mobile_telephone_number":"%1",',"Mobile Phone No");
//                     RequestBody2 += STRSUBSTNO('"nationality":"%1",',"Country/Region Code");
//                     RequestBody2 += STRSUBSTNO('"original_amount":"%1",',Loan."Approved Amount");
//                     RequestBody2 += STRSUBSTNO('"overdue_balance":"%1",',Loan."Outstanding Penalty"-(Loan.Repayment+Loan.Repayment*Loan.Interest*0.01/12));
//                     IF InArrears THEN
//                     RequestBody2 += STRSUBSTNO('"overdue_date":"%1",', DELCHR(FORMAT(RepaymentDate2,0,9),'=','-'))
//                     ELSE
//                     RequestBody2 += STRSUBSTNO('"overdue_date":"%1",', DELCHR(FORMAT(NextRepaymentDate,0,9),'=','-'));
//                     RequestBody2 += STRSUBSTNO('"primary_id_doc_no":"%1",',"ID No.");
//                     RequestBody2 += STRSUBSTNO('"primary_id_doc_type":"%1",','001');
//                     RequestBody2 += STRSUBSTNO('"prudential_risk_classification":"%1",',Loan."Loans Category-SASRA");
//                     RequestBody2 += STRSUBSTNO('"repayment_period":"%1",',Loan.Installments);
//                     RequestBody2 += STRSUBSTNO('"surname":"%1",',"Name 2");
//                     RequestBody2 += STRSUBSTNO('"trading_as":"%1",',Occupation);
//                     RequestBody2 := DELCHR(RequestBody2,'>',',');
//                 RequestBody2+='}';
//             RequestBody2+=']';
//         RequestBody2+='}';
//         Response:=COPYSTR(RequestBody,1,1024)+COPYSTR(RequestBody2,1,1024);
//          EXIT(Response);
//          END;
//         END;
//         END;*/

//     end;


//     procedure DailyHistoricalCreditInformation(Loan: Record Loans; CallbackURL: Text) Response: Text
//     var
//         RequestBody: Text[1024];
//         RequestBody2: Text[1024];
//         RequestBody3: Text[1024];
//         RequestBody4: Text[1024];
//         RequestBody5: Text[1024];
//     begin
//         /*WITH Members DO BEGIN
//           WITH Members DO BEGIN
//            Members.RESET;
//           Members.SETRANGE("No.", Loan."Client Code");
//           IF Members.FIND('-') THEN BEGIN

//             IF Status= Status::Blocked THEN AStatus := 'F'
//            ELSE
//            IF Status= Status::Dormant THEN AStatus := 'B'
//            ELSE
//            IF Status= Status::"Re-instated" THEN AStatus := 'K'
//            ELSE
//            IF Status= Status::Deceased THEN AStatus := 'C'
//            ELSE
//            IF Status= Status::Withdrawn THEN AStatus := 'H'
//            ELSE
//            IF Status= Status::Retired THEN AStatus := 'L'
//             ELSE
//            IF Status= Status::Termination THEN AStatus := 'M'
//            ELSE
//            IF Status= Status::Resigned THEN AStatus := 'A';

//             //Arrears Calculation begin
//           LoanRepayment.RESET;
//           LoanRepayment.SETRANGE("Loan No.", Loan."Loan  No.");
//           LoanRepayment.SETFILTER("Repayment Date",'%1..%2', CALCDATE('-CM',TODAY), CALCDATE('CM',TODAY));
//           IF LoanRepayment.FIND('-') THEN BEGIN
//             EVALUATE(RepayCode1,LoanRepayment."Repayment Code");
//             RepaymentDate1:= LoanRepayment."Repayment Date";
//            END;

//           LoanRepayment.RESET;
//           LoanRepayment.SETRANGE("Loan No.", Loan."Loan  No.");
//           LoanRepayment.SETFILTER("Loan Amount",'>=%1',Loan."Outstanding Balance");
//           IF LoanRepayment.FIND('-') THEN BEGIN
//             EVALUATE(CurrCode,LoanRepayment."Repayment Code");
//             RepaymentDate2:= LoanRepayment."Repayment Date";
//            END;

//           //Installments
//           IF (CurrCode-RepayCode1) < 0 THEN BEGIN
//             InstallmentArrears:= (CurrCode-RepayCode1)*-1;
//              //Number of days
//             DaysArrears:= SaccoTrans.CalculateDays(RepaymentDate2,TODAY);
//             //End
//             InArrears:= TRUE;
//           END ELSE BEGIN
//             RepaymentDate1:=TODAY;
//              //Repayment Frequency
//             IF Loan."Repayment Frequency"=Loan."Repayment Frequency"::Daily THEN
//             NextRepaymentDate:=CALCDATE('1D',RepaymentDate1)
//             ELSE IF Loan."Repayment Frequency"=Loan."Repayment Frequency"::Weekly THEN
//             NextRepaymentDate:=CALCDATE('1W',RepaymentDate1)
//             ELSE IF Loan."Repayment Frequency"=Loan."Repayment Frequency"::Monthly THEN
//             NextRepaymentDate:=CALCDATE('1M+CM',RepaymentDate1)
//             ELSE IF Loan."Repayment Frequency"=Loan."Repayment Frequency"::Quaterly THEN
//             NextRepaymentDate:=CALCDATE('1Q',RepaymentDate1)
//             ELSE IF Loan."Repayment Frequency"=Loan."Repayment Frequency"::Yearly THEN
//             NextRepaymentDate:=CALCDATE('6M',RepaymentDate1)
//             ELSE IF Loan."Repayment Frequency"=Loan."Repayment Frequency"::"5" THEN
//             NextRepaymentDate:=CALCDATE('1Y',RepaymentDate1)
//           END;

//         RequestBody+='{';
//             RequestBody += STRSUBSTNO('"data_ref":"%1",','FC');
//             RequestBody += STRSUBSTNO('"institution_ref":"%1",','');
//             RequestBody += STRSUBSTNO('"is_final_submission":"%1",','true');
//             RequestBody += STRSUBSTNO('"submission_date":"%1",',DELCHR(FORMAT(TODAY,0,9),'=','-'));
//             RequestBody += STRSUBSTNO('"submission_type":"%1",','D');
//             RequestBody += STRSUBSTNO('"template_version":"%1",','4');
//             RequestBody += STRSUBSTNO('"callback_url":"%1",','');
//             RequestBody += '"data": [';
//                 RequestBody+='{';
//                     RequestBody += STRSUBSTNO('"account_number":"%1",',Loan."Account No");
//                     RequestBody += STRSUBSTNO('"account_product_type":"%1",','');
//                     RequestBody += STRSUBSTNO('"account_status":"%1",',AStatus);
//                     RequestBody += STRSUBSTNO('"additional_info":"%1",','');
//                     RequestBody += STRSUBSTNO('"client_type":"%1",','A');
//                     RequestBody += STRSUBSTNO('"currency_facility":"%1",',"Currency Code");
//                     RequestBody += STRSUBSTNO('"current_balance":"%1",','');
//                     RequestBody += STRSUBSTNO('"days_arrears":"%1",',DaysArrears);
//                     RequestBody += STRSUBSTNO('"forename1":"%1",',Name);
//                     RequestBody += STRSUBSTNO('"forename2":"%1",',"Name 2");
//                     RequestBody += STRSUBSTNO('"forename3":"%1",','');
//                     RequestBody += STRSUBSTNO('"installment_amount":"%1",', Loan.Repayment);
//                     RequestBody += STRSUBSTNO('"installment_arrears":"%1",',InstallmentArrears);
//                     RequestBody += STRSUBSTNO('"latest_payment_date":"%1",',DELCHR(FORMAT(Loan."Last Pay Date",0,9),'=','-'));
//                     RequestBody += STRSUBSTNO('"original_amount":"%1",',Loan."Approved Amount");
//                     RequestBody += STRSUBSTNO('"overdue_balance":"%1",',Loan."Outstanding Penalty"-(Loan.Repayment+Loan.Repayment*Loan.Interest*0.01/12));
//                     RequestBody += STRSUBSTNO('"pin_number":"%1",',Pin);
//                     RequestBody += STRSUBSTNO('"primary_id_doc_no":"%1",',"ID No.");
//                     RequestBody += STRSUBSTNO('"primary_id_doc_type":"%1",','001');
//                     RequestBody += STRSUBSTNO('"prudential_risk_classification":"%1",',Loan."Loans Category-SASRA");
//                     RequestBody += STRSUBSTNO('"registered_name":"%1",',CompanyInfo.Name);
//                     RequestBody += STRSUBSTNO('"snapshot_date":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"surname":"%1",',"Name 2");
//                     RequestBody2 += STRSUBSTNO('"trading_name":"%1",','');
//                     RequestBody2 := DELCHR(RequestBody2,'>',',');
//                 RequestBody2+='},';
//                 RequestBody2+='{';
//                     RequestBody2 += STRSUBSTNO('"account_number":"%1",',Loan."Account No");
//                     RequestBody2 += STRSUBSTNO('"account_product_type":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"account_status":"%1",',AStatus);
//                     RequestBody2 += STRSUBSTNO('"additional_info":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"client_type":"%1",','A');
//                     RequestBody2 += STRSUBSTNO('"currency_facility":"%1",',"Currency Code");
//                     RequestBody2 += STRSUBSTNO('"current_balance":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"days_arrears":"%1",',DaysArrears);
//                     RequestBody2 += STRSUBSTNO('"forename1":"%1",',Name);
//                     RequestBody2 += STRSUBSTNO('"forename2":"%1",',"Name 2");
//                     RequestBody2 += STRSUBSTNO('"forename3":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"installment_amount":"%1",', Loan.Repayment);
//                     RequestBody2 += STRSUBSTNO('"installment_arrears":"%1",',InstallmentArrears);
//                     RequestBody2 += STRSUBSTNO('"latest_payment_date":"%1",',DELCHR(FORMAT(Loan."Last Pay Date",0,9),'=','-'));
//                     RequestBody2 += STRSUBSTNO('"original_amount":"%1",',Loan."Approved Amount");
//                     RequestBody2 += STRSUBSTNO('"overdue_balance":"%1",',Loan."Outstanding Penalty"-(Loan.Repayment+Loan.Repayment*Loan.Interest*0.01/12));
//                     RequestBody2 += STRSUBSTNO('"pin_number":"%1",',Pin);
//                     RequestBody2 += STRSUBSTNO('"primary_id_doc_no":"%1",',"ID No.");
//                     RequestBody2 += STRSUBSTNO('"primary_id_doc_type":"%1",','001');
//                     RequestBody2 += STRSUBSTNO('"prudential_risk_classification":"%1",',Loan."Loans Category-SASRA");
//                     RequestBody2 += STRSUBSTNO('"registered_name":"%1",',CompanyInfo.Name);
//                     RequestBody2 += STRSUBSTNO('"snapshot_date":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"surname":"%1",',"Name 2");
//                     RequestBody2 += STRSUBSTNO(' "trading_name":"%1",',CompanyInfo.Name);
//                     RequestBody2 := DELCHR(RequestBody2,'>',',');
//                RequestBody2+='}';
//             RequestBody2+=']';
//         RequestBody2+='}';
//         Response:=COPYSTR(RequestBody,1,1024)+COPYSTR(RequestBody2,1,1024);
//          EXIT(Response);
//         END;
//         END;
//         END;
//         */

//     end;


//     procedure DailyContactUpload(Loan: Record Loans; CallbackURL: Text) Response: Text
//     var
//         RequestBody: Text[1024];
//         RequestBody2: Text[1024];
//         RequestBody3: Text[1024];
//         RequestBody4: Text[1024];
//         RequestBody5: Text[1024];
//     begin
//         /*WITH Members DO BEGIN
//         WITH Members DO BEGIN
//           WITH Members DO BEGIN
//            Members.RESET;
//           Members.SETRANGE("No.", Loan."Client Code");
//           IF Members.FIND('-') THEN BEGIN

//         RequestBody+='{';
//             RequestBody += STRSUBSTNO('"data_ref":"%1",','CU');
//             RequestBody += STRSUBSTNO('"institution_ref":"%1",','');
//             RequestBody += STRSUBSTNO('"is_final_submission":"%1",','true');
//             RequestBody += STRSUBSTNO('"submission_date":"%1",',DELCHR(FORMAT(TODAY,0,9),'=','-'));
//             RequestBody += STRSUBSTNO('"submission_type":"%1",','D');
//             RequestBody += STRSUBSTNO('"template_version":"%1",','4');
//             RequestBody += STRSUBSTNO('"callback_url":"%1",','');
//             RequestBody += '"data": [';
//                 RequestBody+='{';
//                     RequestBody += STRSUBSTNO('"account_number":"%1",',Loan."Account No");
//                     RequestBody += STRSUBSTNO('"client_type":"%1",','A');
//                     RequestBody += STRSUBSTNO('"company_name":"%1",','');
//                     RequestBody += STRSUBSTNO('"email":"%1",',"E-Mail");
//                     RequestBody += STRSUBSTNO('"forename1":"%1",',Name);
//                     RequestBody += STRSUBSTNO('"forename2":"%1",',"Name 2");
//                     RequestBody += STRSUBSTNO('"forename3":"%1",','');
//                     RequestBody += STRSUBSTNO('"home_telephone_number":"%1",','');
//                     RequestBody += STRSUBSTNO('"location_country":"%1",',"Country/Region Code");
//                     RequestBody += STRSUBSTNO('"location_town":"%1",',City);
//                     RequestBody += STRSUBSTNO('"mobile_telephone_number":"%1",','');
//                     RequestBody += STRSUBSTNO('"physical_address1":"%1",',County);
//                     RequestBody += STRSUBSTNO('"physical_address2":"%1",','');
//                     RequestBody += STRSUBSTNO('"physical_address_date":"%1",','');
//                     RequestBody += STRSUBSTNO('"plot_number":"%1",','');
//                     RequestBody += STRSUBSTNO('"post_code":"%1",',"Post Code");
//                     RequestBody += STRSUBSTNO('"postal_address1":"%1",',County);
//                     RequestBody += STRSUBSTNO('"postal_address2":"%1",','');
//                     RequestBody += STRSUBSTNO('"postal_location_country":"%1",',"Country/Region Code");
//                     RequestBody += STRSUBSTNO('"postal_location_town":"%1",',City);
//                     RequestBody += STRSUBSTNO('"primary_id_doc_no":"%1",',"ID No.");
//                     RequestBody += STRSUBSTNO('"primary_id_doc_type":"%1",','001');
//                     RequestBody += STRSUBSTNO('"snapshot_date":"%1",','');
//                     RequestBody += STRSUBSTNO('"surname":"%1",',"Name 2");
//                     RequestBody2 += STRSUBSTNO('"work_telephone_number":"%1",',"Mobile Phone No");
//                     RequestBody2 := DELCHR(RequestBody2,'>',',');
//                 RequestBody2+='},';
//                 RequestBody2+='{';
//                     RequestBody2 += STRSUBSTNO('"account_number":"%1",',Loan."Account No");
//                     RequestBody2 += STRSUBSTNO('"client_type":"%1",','A');
//                     RequestBody2 += STRSUBSTNO('"company_name":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"email":"%1",',"E-Mail");
//                     RequestBody2 += STRSUBSTNO('"forename1":"%1",',Name);
//                     RequestBody2 += STRSUBSTNO('"forename2":"%1",',"Name 2");
//                     RequestBody2 += STRSUBSTNO('"forename3":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"home_telephone_number":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"location_country":"%1",',"Country/Region Code");
//                     RequestBody2 += STRSUBSTNO('"location_town":"%1",',City);
//                     RequestBody2 += STRSUBSTNO('"mobile_telephone_number":"%1",',"Mobile Phone No");
//                     RequestBody2 += STRSUBSTNO('"physical_address1":"%1",',County);
//                     RequestBody2 += STRSUBSTNO('"physical_address2":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"physical_address_date":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"plot_number":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"post_code":"%1",',"Post Code");
//                     RequestBody2 += STRSUBSTNO('"postal_address1":"%1",',County);
//                     RequestBody2 += STRSUBSTNO('"postal_address2":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"postal_location_country":"%1",',"Country/Region Code");
//                     RequestBody2 += STRSUBSTNO('"postal_location_town":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"primary_id_doc_no":"%1",',"ID No.");
//                     RequestBody2 += STRSUBSTNO('"primary_id_doc_type":"%1",','001');
//                     RequestBody2 += STRSUBSTNO('"snapshot_date":"%1",','');
//                     RequestBody2 += STRSUBSTNO('"surname":"%1",',"Name 2");
//                     RequestBody2 += STRSUBSTNO('"work_telephone_number":"%1",',"Mobile Phone No");
//                     RequestBody2 := DELCHR(RequestBody2,'>',',');
//                 RequestBody2+='}';
//             RequestBody2+=']';
//         RequestBody2+='}';
//         Response:=COPYSTR(RequestBody,1,1024)+COPYSTR(RequestBody2,1,1024);
//          EXIT(Response);
//         END;
//         END;
//         END;
//         END;*/

//     end;


//     procedure DailyDelinkId(Loan: Record Loans; CallbackURL: Text) Response: Text
//     var
//         RequestBody: Text[1024];
//         RequestBody2: Text[1024];
//         RequestBody3: Text[1024];
//         RequestBody4: Text[1024];
//         RequestBody5: Text[1024];
//     begin
//         /*WITH Members DO BEGIN
//         RequestBody+='{';
//             RequestBody += STRSUBSTNO('"data_ref":"%1",','DI');
//             RequestBody += STRSUBSTNO('"institution_ref":"%1",','');
//             RequestBody += STRSUBSTNO('"is_final_submission":"%1",','true');
//             RequestBody += STRSUBSTNO('"submission_date":"%1",',DELCHR(FORMAT(TODAY,0,9),'=','-'));
//             RequestBody += STRSUBSTNO('"submission_type":"%1",','D');
//             RequestBody += STRSUBSTNO('"template_version":"%1",','4');
//             RequestBody += STRSUBSTNO('"callback_url":"%1",','');
//             RequestBody += '"data": [';
//                 RequestBody+='{';
//                     RequestBody += STRSUBSTNO('"account_number":"%1",',Loan."Account No");
//                     RequestBody += STRSUBSTNO('"forename1":"%1",',Name);
//                     RequestBody += STRSUBSTNO('"forename2":"%1",',"Name 2");
//                     RequestBody += STRSUBSTNO('"forename3":"%1",','');
//                     RequestBody += STRSUBSTNO('"primary_id_doc_no_delink":"%1",',"ID No.");
//                     RequestBody += STRSUBSTNO('"primary_id_doc_no_link":"%1",','');
//                     RequestBody += STRSUBSTNO('"primary_id_doc_type_delink":"%1",','');
//                     RequestBody += STRSUBSTNO('"primary_id_doc_type_link":"%1",','');
//                     RequestBody += STRSUBSTNO('"surname":"%1",',"Name 2");
//                     RequestBody := DELCHR(RequestBody,'>',',');
//                 RequestBody+='},';
//                 RequestBody+='{';
//                     RequestBody += STRSUBSTNO('"account_number":"%1",',Loan."Account No");
//                     RequestBody += STRSUBSTNO('"forename1":"%1",',Name);
//                     RequestBody += STRSUBSTNO('"forename2":"%1",',"Name 2");
//                     RequestBody += STRSUBSTNO('"forename3":"%1",','');
//                     RequestBody += STRSUBSTNO('"primary_id_doc_no_delink":"%1",','');
//                     RequestBody += STRSUBSTNO('"primary_id_doc_no_link":"%1",','');
//                     RequestBody += STRSUBSTNO('"primary_id_doc_type_delink":"%1",','');
//                     RequestBody += STRSUBSTNO('"primary_id_doc_type_link":"%1",','');
//                     RequestBody += STRSUBSTNO('"surname":"%1",',"Name 2");
//                     RequestBody := DELCHR(RequestBody,'>',',');
//                 RequestBody+='}';
//             RequestBody+=']';
//         RequestBody+='}';
//         Response:=COPYSTR(RequestBody,1,1024)+COPYSTR(RequestBody2,1,1024);
//          EXIT(Response);
//          END;*/

//     end;


//     procedure DailyLinkDIlinkId(Loan: Record Loans; CallbackURL: Text) Response: Text
//     var
//         RequestBody: Text[1024];
//         RequestBody2: Text[1024];
//         RequestBody3: Text[1024];
//         RequestBody4: Text[1024];
//         RequestBody5: Text[1024];
//     begin
//         begin
//             RequestBody += '{';
//             RequestBody += StrSubstNo('"data_ref":"%1",', 'LI');
//             RequestBody += StrSubstNo('"institution_ref":"%1",', '');
//             RequestBody += StrSubstNo('"is_final_submission":"%1",', 'true');
//             RequestBody += StrSubstNo('"submission_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//             RequestBody += StrSubstNo('"submission_type":"%1",', 'D');
//             RequestBody += StrSubstNo('"template_version":"%1",', '4');
//             RequestBody += StrSubstNo('"callback_url":"%1",', '');
//             RequestBody += '"data": [';
//             RequestBody += '{';
//             RequestBody += StrSubstNo('"function":"%1",', '');
//             RequestBody += StrSubstNo('"id_doc_no1":"%1",', '');
//             RequestBody += StrSubstNo(' "id_doc_no2":"%1",', '');
//             RequestBody += StrSubstNo('"id_doc_type1":"%1",', '');
//             RequestBody += StrSubstNo('"id_doc_type2":"%1",', '');
//             RequestBody := DelChr(RequestBody, '>', ',');
//             RequestBody += '},';
//             RequestBody += '{';
//             RequestBody += StrSubstNo('"function":"%1",', '');
//             RequestBody += StrSubstNo('"id_doc_no1":"%1",', '');
//             RequestBody += StrSubstNo('"id_doc_no2":"%1",', '');
//             RequestBody += StrSubstNo('"id_doc_type1":"%1",', '');
//             RequestBody += StrSubstNo('"id_doc_type2":"%1",', '');
//             RequestBody := DelChr(RequestBody, '>', ',');
//             RequestBody += '},';
//             RequestBody += '{';
//             RequestBody += StrSubstNo('"function":"%1",', '');
//             RequestBody += StrSubstNo('"id_doc_no1":"%1",', '');
//             RequestBody += StrSubstNo('"id_doc_no2":"%1",', '');
//             RequestBody += StrSubstNo('"id_doc_type1":"%1",', '');
//             RequestBody += StrSubstNo('"id_doc_type2":"%1",', '');
//             RequestBody := DelChr(RequestBody, '>', ',');
//             RequestBody += '}';
//             RequestBody += ']';
//             RequestBody += '}';
//             Response := CopyStr(RequestBody, 1, 1024) + CopyStr(RequestBody2, 1, 1024);
//             exit(Response);
//         end;
//     end;


//     procedure DailyAccountsMerger(Loan: Record Loans; CallbackURL: Text) Response: Text
//     var
//         RequestBody: Text[1024];
//         RequestBody2: Text[1024];
//         RequestBody3: Text[1024];
//         RequestBody4: Text[1024];
//         RequestBody5: Text[1024];
//     begin
//         /*WITH Members DO BEGIN
//         RequestBody+='{';
//             RequestBody += STRSUBSTNO('"data_ref":"%1",','ME');
//             RequestBody += STRSUBSTNO('"institution_ref":"%1",','');
//             RequestBody += STRSUBSTNO('"is_final_submission":"%1",','true');
//             RequestBody += STRSUBSTNO('"submission_date":"%1",',DELCHR(FORMAT(TODAY,0,9),'=','-'));
//             RequestBody += STRSUBSTNO('"submission_type":"%1",','D');
//             RequestBody += STRSUBSTNO('"template_version":"%1",','4');
//             RequestBody += STRSUBSTNO('"callback_url":"%1",','');
//             RequestBody +='"data": [';
//                 RequestBody+='{';
//                    RequestBody += STRSUBSTNO(' "forename1":"%1",',Name);
//                     RequestBody += STRSUBSTNO('"forename2":"%1",',"Name 2");
//                     RequestBody += STRSUBSTNO('"forename3":"%1",','');
//                     RequestBody += STRSUBSTNO('"id_doc_no":"%1",',"ID No.");
//                     RequestBody += STRSUBSTNO('"id_doc_type":"%1",','001');
//                     RequestBody += STRSUBSTNO('"new_account_number":"%1",',"No.");
//                     RequestBody += STRSUBSTNO('"old_account_number":"%1",','');
//                     RequestBody += STRSUBSTNO('"surname":"%1",',"Name 2");
//                     RequestBody := DELCHR(RequestBody,'>',',');
//                 RequestBody+='},';
//                 RequestBody+='{';
//                     RequestBody += STRSUBSTNO('"forename1":"%1",',Name);
//                     RequestBody += STRSUBSTNO('"forename2":"%1",',"Name 2");
//                     RequestBody += STRSUBSTNO('"forename3":"%1",','');
//                     RequestBody += STRSUBSTNO('"id_doc_no":"%1",',"ID No.");
//                     RequestBody += STRSUBSTNO('"id_doc_type":"%1",','001');
//                     RequestBody += STRSUBSTNO('"new_account_number":"%1",',"No.");
//                     RequestBody += STRSUBSTNO('"old_account_number":"%1",','');
//                     RequestBody += STRSUBSTNO('"surname":"%1",',"Name 2");
//                     RequestBody := DELCHR(RequestBody,'>',',');
//                 RequestBody+='}';
//             RequestBody+=']';
//         RequestBody+='}';
//         Response:=COPYSTR(RequestBody,1,1024)+COPYSTR(RequestBody2,1,1024);
//          EXIT(Response);
//         END;*/

//     end;


//     procedure DailyDeletion(Loan: Record Loans; CallbackURL: Text) Response: Text
//     var
//         RequestBody: Text[1024];
//         RequestBody2: Text[1024];
//         RequestBody3: Text[1024];
//         RequestBody4: Text[1024];
//         RequestBody5: Text[1024];
//     begin
//         /*WITH Members DO BEGIN
//         RequestBody+='{';
//             RequestBody += STRSUBSTNO('"data_ref":"%1",','DE');
//             RequestBody += STRSUBSTNO('"institution_ref":"%1",','');
//             RequestBody += STRSUBSTNO('"is_final_submission":"%1",','true');
//             RequestBody += STRSUBSTNO('"submission_date":"%1",', DELCHR(FORMAT(TODAY,0,9),'=','-'));
//             RequestBody += STRSUBSTNO('"submission_type":"%1",','D');
//             RequestBody += STRSUBSTNO('"template_version":"%1",','4');
//             RequestBody += STRSUBSTNO('"callback_url":"%1",','');
//             RequestBody += '"data": [';
//                 RequestBody+='{';
//                     RequestBody += STRSUBSTNO('"account_number":"%1",',Loan."Account No");
//                     RequestBody += STRSUBSTNO('"forename1":"%1",',Name);
//                     RequestBody += STRSUBSTNO('"forename2":"%1",',"Name 2");
//                     RequestBody += STRSUBSTNO('"forename3":"%1",','');
//                     RequestBody += STRSUBSTNO('"function_type":"%1",','A');
//                     RequestBody += STRSUBSTNO('"id_doc_no":"%1",',"ID No.");
//                     RequestBody += STRSUBSTNO('"id_doc_type":"%1",','001');
//                     RequestBody += STRSUBSTNO('"new_day_arrears":"%1",','');
//                     RequestBody += STRSUBSTNO('"snapshot_date":"%1",','');
//                     RequestBody += STRSUBSTNO('"surname":"%1",',"Name 2");
//                      RequestBody := DELCHR(RequestBody,'>',',');
//                 RequestBody+='},';
//                 RequestBody+='{';
//                     RequestBody += STRSUBSTNO('"account_number":"%1",',Loan."Account No");
//                     RequestBody += STRSUBSTNO('"forename1":"%1",',Name);
//                     RequestBody += STRSUBSTNO('"forename2":"%1",',"Name 2");
//                     RequestBody += STRSUBSTNO('"forename3":"%1",','');
//                     RequestBody += STRSUBSTNO('"function_type":"%1",','A');
//                     RequestBody += STRSUBSTNO('"id_doc_no":"%1",',"ID No.");
//                     RequestBody += STRSUBSTNO('"id_doc_type":"%1",','001');
//                     RequestBody += STRSUBSTNO('"new_day_arrears":"%1",','');
//                     RequestBody += STRSUBSTNO('"snapshot_date":"%1",','');
//                     RequestBody += STRSUBSTNO('"surname":"%1",',"Name 2");
//                      RequestBody := DELCHR(RequestBody,'>',',');
//                 RequestBody+='}';
//             RequestBody+=']';
//         RequestBody+='}';
//         Response:=COPYSTR(RequestBody,1,1024)+COPYSTR(RequestBody2,1,1024);
//          EXIT(Response);
//         END;*/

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
//         RequestBody += '}';
//         Response := CopyStr(RequestBody, 1, 1024);

//         exit(Response);
//     end;


//     procedure GetValidationRequest(trx_id: Text) Response: Text
//     var
//         RequestBody: Text[1024];
//     begin
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"request_code":"%1",', trx_id);
//         RequestBody := DelChr(RequestBody, '>', ',');
//         RequestBody += '},';
//         Response := CopyStr(RequestBody, 1, 1024);
//         exit(Response);
//     end;


//     procedure GetJSONErrorListRequest() Response: Text
//     var
//         RequestBody: Text[1024];
//     begin
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"request_code":"%1",', '');
//         RequestBody := DelChr(RequestBody, '>', ',');
//         RequestBody += '},';
//         Response := CopyStr(RequestBody, 1, 1024);
//         exit(Response);
//     end;


//     procedure GetReferenceCode(Txr_id: Text[50])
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
//         length: Integer;
//         position: Integer;
//         Newres: Text;
//         ApiResponseObject1: dotnet JObject;
//         ApiResponseObjectArray: dotnet JArray;
//         ReferenceCode: Record "Payment Terms";
//     begin
//         ApiUrl := RootURL + '/datasubmission/upload/file?request_code=' + Txr_id;

//         InitializeWebRequest3(HttpWebRequestMgt, ApiUrl, GetAuthorizedToken);

//         TempBlob.DeleteAll;

//         TempBlob.Init;
//         TempBlob.Blob.CreateOutstream(OutStream);


//         //error(GetValidationRequest(Txr_id));


//         TempBlob.Insert;
//         TempBlob.CalcFields(Blob);
//         HttpWebRequestMgt.AddBodyBlob(TempBlob);
//         TempBlob.Init;
//         TempBlob.Blob.CreateInstream(ResponseInStream);
//         if HttpWebRequestMgt.GetResponse(ResponseInStream, HttpStatusCode, ResponseHeaders) then begin
//             if TempBlob.ReadAsText('', Textencoding::UTF8) <> '' then begin
//                 ApiResponseObject1 := ApiResponseObject1.Parse(TempBlob.ReadAsText('', Textencoding::UTF8));
//                 if ApiResponseObject1.HasValues then begin
//                     result := Format(ApiResponseObject1.SelectToken('data'));
//                     // MESSAGE(result);
//                     position := 2;
//                     length := StrLen(result);
//                     Newres := CopyStr(result, position, length - 2);
//                     //  message(newres);


//                     ApiResponseObject1 := ApiResponseObject1.Parse(Newres);

//                     if not ReferenceCode.Get(ApiResponseObject1.SelectToken('reference_code')) then begin
//                         /* ReferenceCode.INIT;
//                          ReferenceCode."Reference Code":=FORMAT(ApiResponseObject1.SelectToken('reference_code'));
//                          ReferenceCode."Date Generated":= TODAY;
//                          ReferenceCode.INSERT;*/

//                     end;
//                     Message('Inserted Successfully!');

//                 end else
//                     Error(PayloadError);
//             end;
//         end else begin

//             HttpWebRequestMgt.ProcessFaultResponse(ApiUrl);

//         end;

//     end;


//     procedure GetValidationStatus(Txr_id: Text[50])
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
//         ApiResponseObject1: dotnet JObject;
//     begin
//         ApiUrl := RootURL + '/datasubmission/upload/file?request_code=' + Txr_id;

//         InitializeWebRequest3(HttpWebRequestMgt, ApiUrl, GetAuthorizedToken);

//         TempBlob.DeleteAll;

//         TempBlob.Init;
//         TempBlob.Blob.CreateOutstream(OutStream);


//         //error(GetValidationRequest(Txr_id));
//         TempBlob.Insert;
//         TempBlob.CalcFields(Blob);
//         HttpWebRequestMgt.AddBodyBlob(TempBlob);
//         TempBlob.Init;
//         TempBlob.Blob.CreateInstream(ResponseInStream);
//         if HttpWebRequestMgt.GetResponse(ResponseInStream, HttpStatusCode, ResponseHeaders) then begin
//             if TempBlob.ReadAsText('', Textencoding::UTF8) <> '' then begin
//                 ApiResponseObject1 := ApiResponseObject1.Parse(TempBlob.ReadAsText('', Textencoding::UTF8));
//                 if ApiResponseObject1.HasValues then begin
//                     result := Format(ApiResponseObject1.SelectToken('api_code_description'));
//                 end else
//                     Error(PayloadError);
//             end;
//         end else begin

//             HttpWebRequestMgt.ProcessFaultResponse(ApiUrl);

//         end;
//     end;


//     procedure GetErrorList(Txr_id: Text[50])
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
//         length: Integer;
//         position: Integer;
//         Newres: Text;
//         ApiResponseObject1: dotnet JObject;
//         ApiResponseObjectArray: dotnet JArray;
//         ReferenceCode: Record "Payment Terms";
//     begin
//         ApiUrl := RootURL + '/datasubmission/error/geterrorlist?reference_code=' + Txr_id;


//         InitializeWebRequest3(HttpWebRequestMgt, ApiUrl, GetAuthorizedToken);

//         TempBlob.DeleteAll;

//         TempBlob.Init;
//         TempBlob.Blob.CreateOutstream(OutStream);


//         //error(GetValidationRequest(Txr_id));


//         TempBlob.Insert;
//         TempBlob.CalcFields(Blob);
//         HttpWebRequestMgt.AddBodyBlob(TempBlob);
//         TempBlob.Init;
//         TempBlob.Blob.CreateInstream(ResponseInStream);
//         if HttpWebRequestMgt.GetResponse(ResponseInStream, HttpStatusCode, ResponseHeaders) then begin
//             if TempBlob.ReadAsText('', Textencoding::UTF8) <> '' then begin
//                 ApiResponseObject1 := ApiResponseObject1.Parse(TempBlob.ReadAsText('', Textencoding::UTF8));
//                 if ApiResponseObject1.HasValues then begin
//                     result := Format(ApiResponseObject1.SelectToken('data'));
//                     Message(result);
//                     /* position:=2;
//                      length:= STRLEN(result);
//                      Newres:= COPYSTR(result, position,length-2);*/
//                     //  message(newres);


//                     /* ApiResponseObject1 := ApiResponseObject1.Parse(Newres);

//                      IF NOT ReferenceCode.GET(ApiResponseObject1.SelectToken('reference_code')) THEN BEGIN
//                        ReferenceCode.INIT;
//                        ReferenceCode."Reference Code":=FORMAT(ApiResponseObject1.SelectToken('reference_code'));
//                        ReferenceCode."Date Generated":= TODAY;
//                        ReferenceCode.INSERT;

//                      END;
//                      MESSAGE('Inserted Successfully!');*/

//                 end else
//                     Error(PayloadError);
//             end;
//         end else begin

//             HttpWebRequestMgt.ProcessFaultResponse(ApiUrl);

//         end;

//     end;
// }
