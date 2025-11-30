// #pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
// Codeunit 51532055 IPRS2
// {
//     Permissions = TableData "Sales Invoice Header" = rimd,
//                   TableData TempBlob = rimd;

//     trigger OnRun()
//     begin

//         Message(GenerateToken(''));//27842314'));
//         //MESSAGE(iprsPayLoadBody('35989255'));//MINV009939'));//SINV0044'));
//         //MESSAGE(MiniStatementRequest())
//         //TempBlob.DELETEALL;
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
//         AMOUNT11: Text;
//         AMOUNT222: Text;
//         AMOUNT333: Text;
//         AMOUNT: Decimal;
//         //ImarikaAPI: Codeunit "Imarika API";
//         responsee3: Text;
//         entryno: Integer;
//         StartPos: Integer;
//         JSONString: Text;
//         Status: Code[10];
//         endpos: Integer;
//         TempStr: Text;
//         StatusMessage: Text;
//         credits: Text;
//         cost: Text;
//         Surname: Text;
//         OtherName: Text;
//         FirstName: Text;
//         IdNumber: Text;
//         Gender: Text;
//         MobileBanking: Codeunit MobileBanking;
//         dbirth: Text;
//         delpos: Integer;
//         fullname: Text;
//         chpos: Integer;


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


//     procedure InitializeWebRequest2(var HttpWebRequestMgt: Codeunit "Http Web Request Mgt."; ApiUrl: Text[200])
//     var
//         SecurityProtocolType: dotnet SecurityProtocolType;
//         ServicePointManager: dotnet ServicePointManager;
//         UserToken: Text;
//     begin
//         InitializeJSON;
//         UserToken := ImarikaAPI.GenerateToken();
//         //UserToken:='ZxZoaZMUQbUJDljA7kTExQ==';
//         HttpWebRequestMgt.Initialize(ApiUrl);
//         HttpWebRequestMgt.SetMethod('POST');
//         HttpWebRequestMgt.SetContentType('application/json');
//         HttpWebRequestMgt.SetReturnType('application/json');
//         HttpWebRequestMgt.AddHeader('cache-control', 'no-cache');
//         //HttpWebRequestMgt.AddHeader('Authorization', 'Bearer '+UserToken);
//         HttpWebRequestMgt.AddHeader('Authorization', 'Bearer ' + UserToken);

//         //For secure connection
//         ServicePointManager.SecurityProtocol := SecurityProtocolType.Tls12;
//     end;


//     procedure GenerateToken(DocumentNo: Text) AccessToken: Text
//     var
//         ApiUrl: Text;
//         HttpWebRequestMgt: Codeunit "Http Web Request Mgt.";
//         Payload: Text;
//         ResponseInStream: InStream;
//         HttpStatusCode: dotnet HttpStatusCode;
//         ResponseHeaders: dotnet NameValueCollection;
//         ApiResponseText: Text;
//         ApiResponseObject: dotnet JObject;
//         OutStream: OutStream;
//         FaultResponse: Text;
//         WebRequestHelper: Codeunit "Web Request Helper";
//         WebException: dotnet WebException;
//         DAYPART: Text;
//         MONTHPART: Text;
//         YEARPART: Text;
//         TestDate: Date;
//         TestString: Text;
//         MonthT: Text;
//         DayT: Text;
//         yearT: Text;
//         Month: Integer;
//         Day: Integer;
//         Year: Integer;
//         dbirth22: Text;
//     begin
//         //Generate Token

//         ApiUrl := 'https://cloud.coretec.co.ke:2020/IPRS/api/kyc';//https://cloud.coretec.co.ke:2020/IPRS/kyc/';//http://197.156.145.139:8084/api/sign?invoice+1';//http://197.248.179.158:8084/api/sign?invoice+2';

//         InitializeWebRequest2(HttpWebRequestMgt, ApiUrl);//'https://7d90-41-139-135-171.ngrok-free.app/receive-json');
//                                                          // Payload := '';
//         PayLoadBody := '';
//         // //PermissionSet.deleteblob;
//         //Payload := '{ "username": "Waumini", "password": "531d38d37777c5ff8888e1c86d8af4e83533995e9d2710ad98ba3f7b276d35d4" }';

//         TempBlob.DeleteAll;
//         TempBlob.Init;
//         TempBlob.Blob.CreateOutstream(OutStream);
//         OutStream.WriteText(iprsPayLoadBody(DocumentNo));
//         TempBlob.Insert;
//         TempBlob.CalcFields(Blob);
//         HttpWebRequestMgt.AddBodyBlob(TempBlob);
//         TempBlob.Init;
//         TempBlob.Blob.CreateInstream(ResponseInStream);
//         // MESSAGE('done');
//         // MESSAGE(AccessToken);
//         if HttpWebRequestMgt.GetResponse(ResponseInStream, HttpStatusCode, ResponseHeaders) then begin
//             ApiResponseText := TempBlob.ReadAsText('', Textencoding::UTF8);
//             //  ApiResponseText:='{  "surname": "AKWONI2",  "other_Name": null,  "first_Name": "BONFACE2",  "id_Number": "359892585",  "gender": "M",'+
//             //   ' "date_Of_Birth": "7/30/1997 12:00:00 AM",  "citizenship": "Kenyan",  "photo": null,  "search_Type": 4,  "serial_Number": "242526965",  "date_of_Issue": null}';
//             //SLEEP(3000);
//             if ApiResponseText <> '' then begin
//                 // MESSAGE('response',ApiResponseText);
//                 ApiResponseObject := ApiResponseObject.Parse(ApiResponseText);
//                 if ApiResponseObject.HasValues then begin
//                     //JsonBuffer.GetPropertyValue(statustxt, 'status_Message');
//                     //  JsonBuffer.GetPropertyValue(SearchResulttxt, 'search_Result');
//                     responseee1 := Format(ApiResponseObject.SelectToken('statustxt'));
//                     // responseee2:=FORMAT(ApiResponseObject.SelectToken('status_Message'));
//                     responsee3 := Format(ApiResponseObject.SelectToken('search_Result'));
//                     //QueryIPRSEndPoint(DocumentNo,responseee1,responsee3,responsee3);//
//                     responseee1 := Format(ApiResponseObject.SelectToken('statustxt'));
//                     responseee2 := Format(ApiResponseObject.SelectToken('Requested_ID_Nuber'));
//                     responsee3 := Format(ApiResponseObject.SelectToken('search_Result'));
//                     // QueryIPRSEndPoint(DocumentNo,responseee1,responsee3,responsee3);//
//                     /*        JsonBuffer.ReadFromText(ResponseString);
//               //        JsonBuffer.GetPropertyValue(statustxt, 'status_Message');
//               //        JsonBuffer.GetPropertyValue(SearchResulttxt, 'search_Result');*/
//                     AccessToken := responseee1 + responseee2 + responsee3;//FORMAT(ApiResponseObject.SelectToken('cu_invoice_number|cu_serial_number'));

//                     //  MESSAGE('R1 %1 R2 %2',responseee2,responsee3);
//                 end else
//                     //      ERROR(PayloadError);re
//                     responsee3 := ApiResponseText;
//             end;
//             //END ELSE BEGIN
//             // //  //Return status if Get Response returns empty
//             //  FaultResponse := WebRequestHelper.GetWebResponseError(WebException, ApiUrl);
//             //   IF NOT ISNULL(WebException.Response) THEN BEGIN
//             //    ResponseInStream := WebException.Response.GetResponseStream;
//             //    //StreamToLog(Instr,"Function" + ' Response');
//             //   END;
//             // ERROR(FaultResponse);
//         end;
//         //insert responses
//         // MESSAGE('R1 %1 R2 %2',responseee2,responsee3);
//         JSONString := responsee3;//AccessToken;
//                                  // Parse "status"
//         StartPos := StrPos(JSONString, 'status') + 9;
//         endpos := StrPos(JSONString, ',') + StartPos;
//         if StartPos > 0 then begin
//             TempStr := CopyStr(JSONString, StartPos, endpos - StartPos);
//         end;
//         Evaluate(TempStr, Status);

//         // Parse "status_Message"
//         StartPos := StrPos(JSONString, 'status_Message') + 18;
//         endpos := StrPos(JSONString, '"') + StartPos;
//         if StartPos > 0 then begin
//             StatusMessage := CopyStr(JSONString, StartPos, endpos - StartPos);
//         end;

//         //MESSAGE('photo %1',JSONString);

//         //photo
//         StartPos := StrPos(JSONString, 'photo') + 9;
//         endpos := StrPos(JSONString, 'search_Type') - 7;
//         if (StartPos > 0) and (endpos > StartPos) then begin
//             StatusMessage := CopyStr(JSONString, StartPos, endpos - StartPos);
//         end;
//         // MESSAGE('photo22 %1',StatusMessage);
//         // Parse "credits"
//         StartPos := StrPos(JSONString, 'credits') + 10;
//         endpos := StrPos(JSONString, ',') + StartPos;
//         if StartPos > 0 then begin
//             TempStr := CopyStr(JSONString, StartPos, endpos - StartPos);
//         end;
//         Evaluate(TempStr, credits);

//         // Parse "cost"
//         StartPos := StrPos(JSONString, 'cost') + 7;
//         endpos := StrPos(JSONString, ',') + StartPos;
//         if StartPos > 0 then begin
//             TempStr := CopyStr(JSONString, StartPos, endpos - StartPos);
//         end;
//         Evaluate(TempStr, cost);

//         // Parse "search_Result"
//         StartPos := StrPos(JSONString, 'search_Result') + 17;
//         endpos := StrPos(JSONString, '}') + StartPos;
//         if StartPos > 0 then begin
//             TempStr := CopyStr(JSONString, StartPos, endpos - StartPos);
//         end;
//         Surname := '';
//         // Parse "surname"
//         StartPos := StrPos(JSONString, 'surname') + 11;
//         endpos := StrPos(JSONString, 'surname') + StartPos + 1;
//         if StartPos > 0 then begin
//             Surname := CopyStr(JSONString, StartPos, endpos - StartPos);
//             Surname := CopyStr(JSONString, StartPos, endpos - StartPos);
//         end;
//         // Parse "other_Name"
//         OtherName := '';
//         StartPos := StrPos(JSONString, 'other_Name') + 14;
//         endpos := StrPos(JSONString, 'other_Name') + StartPos + 1;
//         if StartPos > 0 then begin
//             OtherName := CopyStr(JSONString, StartPos, endpos - StartPos);
//         end;
//         // Parse "first_Name"
//         FirstName := '';
//         StartPos := StrPos(JSONString, 'first_Name') + 14;
//         endpos := StrPos(JSONString, 'id_Number') + StartPos + 1;
//         if StartPos > 0 then begin
//             FirstName := CopyStr(JSONString, StartPos, endpos - StartPos);
//             FirstName := CopyStr(JSONString, StartPos, endpos - StartPos);
//         end;
//         //  IF ApiResponseObject.s('first_name',ApiResponseObject) THEN
//         //  FirstName:=ApiResponseText;
//         // Parse "id_Number"
//         IdNumber := '';
//         StartPos := StrPos(JSONString, 'id_Number') + 12;
//         endpos := StrPos(JSONString, 'id_Number') + StartPos + 1;
//         if StartPos > 0 then begin
//             IdNumber := CopyStr(JSONString, StartPos, endpos - StartPos);
//         end;
//         // Parse "gender"
//         Gender := '';
//         StartPos := StrPos(JSONString, 'gender') + 10;
//         endpos := StrPos(JSONString, 'gender') + StartPos + 1;
//         if StartPos > 0 then begin
//             Gender := CopyStr(JSONString, StartPos, endpos - StartPos);
//         end;
//         Gender := Format(Gender, 1);
//         // Parse "date of birth"
//         StartPos := StrPos(JSONString, 'date_Of_Birth') + 17;
//         endpos := StrPos(JSONString, 'date_Of_Birth') + 27;
//         if StartPos > 0 then begin
//             TempStr := CopyStr(JSONString, StartPos, endpos - StartPos);
//         end;
//         //MESSAGE('done %1',TempStr);
//         delpos := StrPos(TempStr, ' ');
//         if delpos > 0 then begin
//             TempStr := DelStr(TempStr, delpos, 250);
//         end;
//         dbirth := TempStr;
//         TestString := dbirth;
//         MonthT := SplitString(TestString, '-');
//         DayT := SplitString(TestString, '-');
//         yearT := SplitString(TestString, '-');
//         // MESSAGE('d %1 m%2 y %3',DayT,MonthT,yearT);
//         if MonthT <> '' then Evaluate(Month, MonthT);
//         if DayT <> '' then Evaluate(Day, DayT);
//         if yearT <> '' then Evaluate(Year, yearT);
//         // MESSAGE('d %1 m%2 y %3',DayT,MonthT,yearT);
//         // MESSAGE(FORMAT(DMY2DATE(Day,Month,Year)));
//         if Day = 0 then Day := 1;
//         if Month = 0 then Month := 1;
//         if Year = 0 then Year := 1;
//         TestString := Format(Day) + Format(Month) + Format(Year);

//         dbirth22 := (Format(Dmy2date(Day, Month, Year)));
//         /*OriginalDate := DMY2DATE(11, 4, 2025); // Example input: 11/04/2025

//       // Extract day, month, year
//       DayPart := DATE2DMY(OriginalDate, 1);   // 1 = Day
//       MonthPart := DATE2DMY(OriginalDate, 2); // 2 = Month
//       YearPart := DATE2DMY(OriginalDate, 3);  // 3 = Year

//       // Swap day and month
//       SwappedDate := DMY2DATE(MonthPart, DayPart, YearPart); // e.g., becomes 04/11/2025

//       MESSAGE('Swapped Date: %1', FORMAT(SwappedDate));
//       */
//         dbirth := TempStr;
//         delpos := StrPos(TempStr, '/');
//         if delpos > 0 then begin
//             DAYPART := CopyStr(TempStr, delpos, 2);
//             //END;
//             // TempStr:=DELCHR(TempStr,'=','/');

//             TempStr := TempStr;
//             DAYPART := CopyStr(TempStr, 1, 1);
//             MONTHPART := CopyStr(TempStr, 2, 2);
//             YEARPART := CopyStr(TempStr, 4, 6);
//         end;
//         // IF DAYPART='1'
//         //  TempStr:=MONTHPART+DAYPART+YEARPART+'D';
//         //   MESSAGE('BIRTH %1, DAYK %2 MONT %3 YEAR %4',TempStr,DAYPART,MONTHPART,YEARPART);
//         //EVALUATE(JSONString,dbirth);
//         //EVALUATE(dbirth,FORMAT(TempStr,12));

//         delpos := StrPos(FirstName, '",');
//         // Now, insert the data into the table //first_Nam
//         if delpos > 1 then begin
//             FirstName := DelStr(FirstName, delpos, 250);
//         end;

//         FirstName := Format(FirstName, 20);
//         chpos := StrPos(Surname, '",');
//         if chpos > 0 then begin
//             Surname := DelChr(Surname, '=', '",');
//         end;
//         Surname := Format(Surname, 20);//",
//         delpos := StrPos(OtherName, ',');
//         if delpos > 0 then begin
//             OtherName := DelStr(OtherName, delpos, 250);
//         end;
//         OtherName := Format(OtherName, 20);

//         if OtherName = 'ull' then OtherName := '';
//         // MESSAGE('NAME %1',OtherName);
//         chpos := StrPos(OtherName, '"');
//         if chpos > 0 then begin
//             OtherName := DelChr(OtherName, '=', '"');
//         end;
//         //fullname
//         fullname := '';
//         fullname := FirstName + Surname + OtherName;
//         chpos := StrPos(FirstName, '  ');
//         if chpos > 0 then begin
//             FirstName := DelChr(FirstName, '=', '  ');
//         end;
//         chpos := StrPos(OtherName, '  ');
//         if chpos > 0 then begin
//             Surname := DelChr(Surname, '=', '  ');
//         end;
//         chpos := StrPos(OtherName, '  ');
//         if chpos > 0 then begin
//             OtherName := DelChr(OtherName, '=', '  ');
//         end;
//         chpos := StrPos(OtherName, 'ull');
//         if chpos > 0 then begin
//             OtherName := DelStr(OtherName, chpos, 15);
//         end;
//         MobileBanking.VirtualRegistrations2('', DocumentNo, FirstName, FirstName + ' ' + Surname + ' ' + OtherName, dbirth22, '', 'kenyan', Gender, 'kenya', 'Lainisha', 'membeR', 'null', StatusMessage);
//         Commit;
//         //END;
//         //  MESSAGE('R1 %1 R2 %2',responseee2,responsee3);
//         //MESSAGE('doneee%1',AccessToken);
//         exit(AccessToken);
//         //MESSAGE(AccessToken);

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
//         RequestBody2: Text[1024];
//     begin
//         //Refresh Token

//         ApiUrl := 'https://imarika.mzawadi.com/api/refresh_token';

//         //InitializeWebRequest2(HttpWebRequestMgt,ApiUrl,GenerateToken);

//         RequestBody += '{';
//         //RequestBody += STRSUBSTNO('"token":"%1",',GenerateToken);
//         RequestBody := DelChr(RequestBody, '>', ',');
//         RequestBody += '},';




//         TempBlob.DeleteAll;

//         TempBlob.Init;
//         TempBlob.Blob.CreateOutstream(OutStream);
//         OutStream.WriteText(RequestBody);
//         TempBlob.Insert;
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
//                     //MESSAGE('Success %1', ApiResponseObject);
//                 end else
//                     Error(PayloadError);
//             end;
//         end else
//             Error(TXT50001, HttpStatusCode);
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

//         //InitializeWebRequest2(HttpWebRequestMgt,ApiUrl,GenerateToken);

//         //Reward referrer
//         if (MemberApplication."Recruited by Type" = MemberApplication."recruited by type"::Others) then
//             if MemberApplication."Recruited By" <> '' then begin
//                 Referred := true;
//                 if Mmbr.Get(MemberApplication."Recruited By") then
//                     TriggerReward(Mmbr."No.", Commandid::alternative_channel, '', '', 3800);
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

//         TempBlob.Init;
//         TempBlob.Blob.CreateOutstream(OutStream);
//         OutStream.WriteText(RequestBody);
//         TempBlob.Insert;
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
//                         Message(Msg);
//                     end else begin
//                         Msg := Format(ApiResponseObject.SelectToken('message'));
//                         Error(Msg);
//                     end;

//                 end else
//                     Error(PayloadError);
//             end;
//         end else begin
//             //Return status if Get Response returns empty
//             FaultResponse := WebRequestHelper.GetWebResponseError(WebException, ApiUrl);
//             Error(FaultResponse);
//         end;



//         exit(Msg);
//     end;


//     procedure TriggerReward(ClientCode: Text; CommandId: Option alternative_channel,transaction,upward_share_variation,upward_savings_variation,ontime_loan_repayment,cross_product,loan_repayment,capitalization_of_dividends,change_of_paypoint,domant_account; TransactionType: Text; Channel: Text; Amount: Decimal) Msg: Text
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

//         //InitializeWebRequest2(HttpWebRequestMgt,ApiUrl,GenerateToken);

//         RequestBody += '{';
//         RequestBody += StrSubstNo('"client_code":"%1",', ClientCode);
//         RequestBody += StrSubstNo('"command_id":"%1",', CommandId);
//         RequestBody += StrSubstNo('"transaction_type":"%1",', TransactionType);
//         RequestBody += StrSubstNo('"channel":"%1",', Channel);
//         RequestBody += StrSubstNo('"transaction_amount":"%1",', Amount);
//         RequestBody := DelChr(RequestBody, '>', ',');
//         RequestBody += '}';


//         TempBlob.DeleteAll;

//         TempBlob.Init;
//         TempBlob.Blob.CreateOutstream(OutStream);
//         OutStream.WriteText(RequestBody);
//         TempBlob.Insert;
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
//                         Message(Msg);
//                     end else begin
//                         Msg := Format(ApiResponseObject.SelectToken('message'));
//                         Error(Msg);
//                     end;
//                 end else
//                     Error(PayloadError);
//             end;
//         end else begin
//             //Return status if Get Response returns empty
//             FaultResponse := WebRequestHelper.GetWebResponseError(WebException, ApiUrl);
//             Error(FaultResponse);
//         end;

//         exit(Msg);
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
//     begin

//         ApiUrl := RootURL + '/datasubmission/authenticate?grant_type=client_credentials';
//         AuthToken := BasicAuthHeader('ZxZoaZMUQbUJDljA7kTExQ==', 'Bearer');

//         InitializeWebRequestForDataSubmit(HttpWebRequestMgt, ApiUrl, AuthToken);
//         //now

//         //PayloadBdy := '{ "grant_type": "client_credentials" }';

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
//             if TempBlob.ReadAsText('', Textencoding::UTF8) <> '' then begin
//                 ApiResponseObject := ApiResponseObject.Parse(TempBlob.ReadAsText('', Textencoding::UTF8));
//                 if ApiResponseObject.HasValues then begin
//                     exit(StrSubstNo(Format(ApiResponseObject.SelectToken('access_token'))));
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

//         //InitializeWebRequest2(HttpWebRequestMgt,ApiUrl,GetAuthorizedToken);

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
//                     result := Format(ApiResponseObject.SelectToken('api_code_description'));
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
//             Loan.CalcFields("Outstanding Balance");
//             CompanyInfo.Get();

//             if Members.Gender = Members.Gender::Male then GenderAcc := 'M' else GenderAcc := 'F';

//             if Members."Marital Status" = Members."marital status"::Single then
//                 Mstatus := 'S' else if Members."Marital Status" = Members."marital status"::Married then
//                                    Mstatus := 'M' else if Members."Marital Status" = Members."marital status"::Divorced
// then
//                                                       Mstatus := 'D' else if (Members."Marital Status" = Members."marital status"::Widower) or (Members."Marital Status" = Members."marital status"::Widow) then Mstatus := 'W';

//             if Members.Status = Members.Status::Active then
//                 AStatus := 'F'
//             else
//                 if Members.Status = Members.Status::Dormant then
//                     AStatus := 'B'
//                 else
//                     if Members.Status = Members.Status::Frozen then
//                         AStatus := 'K'
//                     else
//                         if Members.Status = Members.Status::"Withdrawal Application" then
//                             AStatus := 'C'
//                         else
//                             if Members.Status = Members.Status::Withdrawn then
//                                 AStatus := 'H'
//                             else
//                                 if Members.Status = Members.Status::Deceased then
//                                     AStatus := 'L'
//                                 else
//                                     if Members.Status = Members.Status::Defaulter then
//                                         AStatus := 'M'
//                                     else
//                                         if Members.Status = Members.Status::Closed then AStatus := 'A';

//             //Arrears Calculation begin
//             LoanRepayment.Reset;
//             LoanRepayment.SetRange("Loan No.", Loan."Loan No.");
//             LoanRepayment.SetFilter("Repayment Date", '%1..%2', CalcDate('-CM', Today), CalcDate('CM', Today));
//             if LoanRepayment.Find('-') then begin
//                 Evaluate(RepayCode1, LoanRepayment."Repayment Code");
//                 RepaymentDate1 := LoanRepayment."Repayment Date";
//             end;

//             LoanRepayment.Reset;
//             LoanRepayment.SetRange("Loan No.", Loan."Loan No.");
//             LoanRepayment.SetFilter("Loan Amount", '>=%1', Loan."Outstanding Balance");
//             if LoanRepayment.Find('-') then begin
//                 Evaluate(CurrCode, LoanRepayment."Repayment Code");
//                 RepaymentDate2 := LoanRepayment."Repayment Date";
//             end;

//             //Installments
//             if (CurrCode - RepayCode1) < 0 then begin
//                 InstallmentArrears := (CurrCode - RepayCode1) * -1;
//                 InArrears := true;
//             end else begin
//                 //Repayment Frequency
//                 if Loan."Repayment Frequency" = Loan."repayment frequency"::Daily then
//                     NextRepaymentDate := CalcDate('1D', RepaymentDate1)
//                 else if Loan."Repayment Frequency" = Loan."repayment frequency"::Weekly then
//                     NextRepaymentDate := CalcDate('1W', RepaymentDate1)
//                 else if Loan."Repayment Frequency" = Loan."repayment frequency"::Monthly then
//                     NextRepaymentDate := CalcDate('1M+CM', RepaymentDate1)
//                 else if Loan."Repayment Frequency" = Loan."repayment frequency"::Quarterly then
//                     NextRepaymentDate := CalcDate('1Q', RepaymentDate1)
//                 else if Loan."Repayment Frequency" = Loan."repayment frequency"::"Bi-Annual" then
//                     NextRepaymentDate := CalcDate('6M', RepaymentDate1)
//                 else if Loan."Repayment Frequency" = Loan."repayment frequency"::Yearly then
//                     NextRepaymentDate := CalcDate('1Y', RepaymentDate1)
//             end;


//             //Number of days
//             // DaysArrears:= SaccoTrans.CalculateDays(RepaymentDate2,TODAY);

//             //End Arrears

//             //Income Amount
//             IncomeAmount := Loan.Repayment + ((Loan."Approved Amount" * (Loan.Interest / 100)) / 12);
//             //End

//             RequestBody += '{';
//             RequestBody += StrSubstNo('"data_ref": "%1",', 'CE');
//             RequestBody += StrSubstNo('"institution_ref": "%1",', 'B');
//             RequestBody += StrSubstNo('"is_final_submission": "%1",', 'true');
//             RequestBody += StrSubstNo('"submission_date": "%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//             RequestBody += StrSubstNo('"submission_type":"%1",', 'M');
//             RequestBody += StrSubstNo('"template_version":"%1",', '4');
//             RequestBody += StrSubstNo('"callback_url":"%1",', CallbackURL);
//             RequestBody += '"data": [';
//             RequestBody += '{';
//             RequestBody += StrSubstNo('"account_closure_reason": "%1",', '');
//             if Members."Group Account" then
//                 RequestBody += StrSubstNo('"account_indicator":"%1",', 'J')
//             else
//                 RequestBody += StrSubstNo('"account_indicator":"%1",', 'S');


//             RequestBody += StrSubstNo('"account_number":"%1",', Loan."Disbursement Account No");
//             RequestBody += StrSubstNo('"account_product_type":"%1",', Loan."Loan Product Type");
//             RequestBody += StrSubstNo('"account_status":"%1",', AStatus);
//             RequestBody += StrSubstNo('"account_status_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//             RequestBody += StrSubstNo('"current_balance_kes":"%1",', Loan."Outstanding Balance");
//             RequestBody += StrSubstNo('"client_number":"%1",', Members."No.");
//             RequestBody += StrSubstNo('"consumer_email":"%1",', Members."E-Mail");
//             RequestBody += StrSubstNo('"currency_facility":"%1",', Members."Currency Code");
//             RequestBody += StrSubstNo('"current_balance":"%1",', Loan."Outstanding Balance");
//             RequestBody += StrSubstNo('"date_account_opened":"%1",', DelChr(Format(Members."Registration Date", 0, 9), '=', '-'));
//             RequestBody += StrSubstNo('"days_arrears":"%1",', DaysArrears);
//             RequestBody += StrSubstNo('"deferred_payment_amount":"%1",', '');
//             RequestBody += StrSubstNo('"deferred_payment_date":"%1",', '');
//             RequestBody += StrSubstNo('"disbursement_date":"%1",', DelChr(Format(Loan."Disbursement Date", 0, 9), '=', '-'));
//             RequestBody += StrSubstNo('"dob":"%1",', DelChr(Format(Members."Date of Birth", 0, 9), '=', '-'));
//             RequestBody += StrSubstNo('"employer_name":"%1",', Members."Employer Code");
//             RequestBody += StrSubstNo('"employment_date":"%1",', '');
//             RequestBody += StrSubstNo('"employment_type":"%1",', '');
//             RequestBody += StrSubstNo('"forename1":"%1",', Members."First Name");
//             RequestBody += StrSubstNo('"forename2":"%1",', Members."Last Name");
//             RequestBody2 += StrSubstNo('"forename3":"%1",', '');
//             RequestBody2 += StrSubstNo('"gender":"%1",', GenderAcc);
//             RequestBody2 += StrSubstNo('"group_id":"%1",', Members."Group Account No.");
//             RequestBody2 += StrSubstNo('"home_telephone_number":"%1",', Members."Phone No.");
//             RequestBody2 += StrSubstNo('"income_amount":"%1",', IncomeAmount);
//             RequestBody2 += StrSubstNo('"industry_type":"%1",', Members."Employment / Occupation Detail");
//             RequestBody2 += StrSubstNo('"installment_amount":"%1",', Loan.Repayment);
//             RequestBody2 += StrSubstNo('"installment_arrears":"%1",', InstallmentArrears);
//             RequestBody2 += StrSubstNo('"installment_due_date":"%1",', DelChr(Format(Loan."Expected Date of Completion", 0, 9), '=', '-'));
//             RequestBody2 += StrSubstNo('"latest_payment_amount":"%1",', '');
//             RequestBody2 += StrSubstNo('"latest_payment_date":"%1",', DelChr(Format(Loan."Village/Estate", 0, 9), '=', '-'));
//             RequestBody2 += StrSubstNo('"lenders_branch_code":"%1",', Members."Global Dimension 2 Code");
//             RequestBody2 += StrSubstNo('"lenders_branch_name":"%1",', Members."Global Dimension 2 Code");
//             RequestBody2 += StrSubstNo('"lenders_registered_name":"%1",', CompanyInfo.Name);
//             RequestBody2 += StrSubstNo('"lenders_trading_name":"%1",', CompanyInfo.Name);
//             RequestBody2 += StrSubstNo('"location_country":"%1",', Members.Nationality);
//             RequestBody2 += StrSubstNo('"location_town":"%1",', Members.City);
//             RequestBody2 += StrSubstNo('"marital_status": "%1",', Mstatus);
//             RequestBody2 += StrSubstNo('"mobile_telephone_number":"%1",', Members."Mobile Phone No");
//             RequestBody2 += StrSubstNo('"nationality":"%1",', Members.Nationality);
//             RequestBody2 += StrSubstNo('"old_account_number":"%1",', '');
//             RequestBody2 += StrSubstNo('"original_amount":"%1",', Loan."Approved Amount");
//             RequestBody2 += StrSubstNo('"other_id_doc_no":"%1",', '');
//             RequestBody2 += StrSubstNo('"other_id_doc_type":"%1",', '');
//             RequestBody2 += StrSubstNo('"overdue_balance":"%1",', Loan."Outstanding Bills" - (Loan.Repayment + Loan.Repayment * Loan.Interest * 0.01 / 12));

//             if InArrears then
//                 RequestBody2 += StrSubstNo('"overdue_date":"%1",', DelChr(Format(RepaymentDate2, 0, 9), '=', '-'))
//             else
//                 RequestBody2 += StrSubstNo('"overdue_date":"%1",', DelChr(Format(NextRepaymentDate, 0, 9), '=', '-'));

//             RequestBody2 += StrSubstNo('"passport_country_code":"%1",', '');
//             RequestBody2 += StrSubstNo('"payment_frequency":"%1",', Loan."Repayment Frequency");
//             RequestBody2 += StrSubstNo('"physical_address1":"%1",', Members.County);
//             RequestBody2 += StrSubstNo('"physical_address2":"%1",', Members."Current Address");
//             RequestBody2 += StrSubstNo('"pin_number":"%1",', Members."P.I.N Number");
//             RequestBody2 += StrSubstNo('"plot_number":"%1",', '');
//             RequestBody2 += StrSubstNo('"post_code": "%1",', Members."Post Code");
//             RequestBody2 += StrSubstNo('"postal_address1":"%1",', Members.County);
//             RequestBody2 += StrSubstNo('"postal_address2":"%1",', Members."Current Address");
//             RequestBody2 += StrSubstNo('"postal_location_country":"%1",', Members.Nationality);
//             RequestBody2 += StrSubstNo('"postal_location_town":"%1",', Members.City);
//             RequestBody2 += StrSubstNo('"primary_id_doc_no":"%1",', Members."ID No.");
//             RequestBody2 += StrSubstNo('"primary_id_doc_type":"%1",', '001');
//             RequestBody2 += StrSubstNo('"prudential_risk_classification":"%1",', Loan."Loans Category-SASRA");
//             RequestBody2 += StrSubstNo('"repayment_period":"%1",', Loan."Installment Period");
//             RequestBody2 += StrSubstNo('"residence_type":"%1",', '');
//             RequestBody3 += StrSubstNo('"secondary_id_doc_no":"%1",', '');
//             RequestBody3 += StrSubstNo('"secondary_id_doc_type":"%1",', '');
//             RequestBody3 += StrSubstNo('"security_type":"%1",', 'U');
//             RequestBody3 += StrSubstNo('"surname":"%1",', Members."Last Name");
//             RequestBody3 += StrSubstNo('"trading_as": "%1",', Members."Nature of Business");
//             RequestBody3 += StrSubstNo('"work_telephone_number":"%1",', Members."Mobile Phone No");
//             RequestBody3 := DelChr(RequestBody3, '>', ',');

//             RequestBody3 += '},';
//             RequestBody3 += '{';
//             RequestBody3 += StrSubstNo('"account_closure_reason":"%1",', '');
//             if Members."Group Account" then
//                 RequestBody += StrSubstNo('"account_indicator":"%1",', 'J')
//             else
//                 RequestBody += StrSubstNo('"account_indicator":"%1",', 'S');

//             RequestBody3 += StrSubstNo('"account_number":"%1",', Loan."Disbursement Account No");
//             RequestBody3 += StrSubstNo('"account_product_type":"%1",', Loan."Loan Product Type");
//             RequestBody3 += StrSubstNo('"account_status":"%1",', AStatus);
//             RequestBody3 += StrSubstNo('"account_status_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//             RequestBody3 += StrSubstNo('"current_balance_kes":"%1",', Loan."Outstanding Balance");
//             RequestBody3 += StrSubstNo('"client_number":"%1",', Members."No.");
//             RequestBody3 += StrSubstNo('"consumer_email": "%1",', Members."E-Mail");
//             RequestBody3 += StrSubstNo('"currency_facility":"%1",', Members."Currency Code");
//             RequestBody3 += StrSubstNo('"current_balance":"%1",', Loan."Outstanding Balance");
//             RequestBody3 += StrSubstNo('"date_account_opened":"%1",', DelChr(Format(Members."Registration Date", 0, 9), '=', '-'));
//             RequestBody3 += StrSubstNo('"days_arrears":"%1",', DaysArrears);
//             RequestBody3 += StrSubstNo('"deferred_payment_amount":"%1",', '');
//             RequestBody3 += StrSubstNo('"deferred_payment_date":"%1",', '');
//             RequestBody3 += StrSubstNo('"disbursement_date":"%1",', DelChr(Format(Loan."Disbursement Date", 0, 9), '=', '-'));
//             RequestBody3 += StrSubstNo('"dob":"%1",', DelChr(Format(Members."Date of Birth", 0, 9), '=', '-'));
//             RequestBody3 += StrSubstNo('"employer_name":"%1",', Members."Employer Code");
//             RequestBody3 += StrSubstNo('"employment_date":"%1",', '');
//             RequestBody3 += StrSubstNo('"employment_type":"%1",', '');
//             RequestBody3 += StrSubstNo('"forename1":"%1",', Members."First Name");
//             RequestBody3 += StrSubstNo('"forename2":"%1",', Members."Last Name");
//             RequestBody3 += StrSubstNo('"forename3":"%1",', '');
//             RequestBody3 += StrSubstNo('"gender":"%1",', GenderAcc);
//             RequestBody3 += StrSubstNo('"group_id":"%1",', Members."Group Account No.");
//             RequestBody3 += StrSubstNo('"home_telephone_number":"%1",', Members."Phone No.");
//             RequestBody3 += StrSubstNo('"income_amount":"%1",', IncomeAmount);
//             RequestBody3 += StrSubstNo('"industry_type":"%1",', Members."Employment / Occupation Detail");
//             RequestBody3 += StrSubstNo('"installment_amount":"%1",', Loan.Repayment);
//             RequestBody3 += StrSubstNo('"installment_arrears":"%1",', InstallmentArrears);
//             RequestBody3 += StrSubstNo('"installment_due_date":"%1",', DelChr(Format(Loan."Expected Date of Completion", 0, 9), '=', '-'));
//             RequestBody3 += StrSubstNo('"latest_payment_amount":"%1",', '');
//             RequestBody4 += StrSubstNo('"latest_payment_date":"%1",', DelChr(Format(Loan."Village/Estate", 0, 9), '=', '-'));
//             RequestBody4 += StrSubstNo('"lenders_branch_code":"%1",', Members."Global Dimension 2 Code");
//             RequestBody4 += StrSubstNo('"lenders_branch_name":"%1",', Members."Global Dimension 2 Code");
//             RequestBody4 += StrSubstNo('"lenders_registered_name":"%1",', CompanyInfo.Name);
//             RequestBody4 += StrSubstNo('"lenders_trading_name":"%1",', CompanyInfo.Name);
//             RequestBody4 += StrSubstNo('"location_country":"%1",', Members.Nationality);
//             RequestBody4 += StrSubstNo('"location_town":"%1",', Members.City);
//             RequestBody4 += StrSubstNo('"marital_status":"%1",', Mstatus);
//             RequestBody4 += StrSubstNo('"mobile_telephone_number":"%1",', '');
//             RequestBody4 += StrSubstNo('"nationality":"%1",', Members.Nationality);
//             RequestBody4 += StrSubstNo('"old_account_number":"%1",', '');
//             RequestBody4 += StrSubstNo('"original_amount": "%1",', Loan."Approved Amount");
//             RequestBody4 += StrSubstNo('"other_id_doc_no":"%1",', '');
//             RequestBody4 += StrSubstNo('"other_id_doc_type": "%1",', '');
//             RequestBody4 += StrSubstNo('"overdue_balance": "%1",', Loan."Outstanding Bills" - (Loan.Repayment + Loan.Repayment * Loan.Interest * 0.01 / 12));

//             if InArrears then
//                 RequestBody2 += StrSubstNo('"overdue_date":"%1",', DelChr(Format(RepaymentDate2, 0, 9), '=', '-'))
//             else
//                 RequestBody2 += StrSubstNo('"overdue_date":"%1",', DelChr(Format(NextRepaymentDate, 0, 9), '=', '-'));

//             RequestBody4 += StrSubstNo('"passport_country_code":"%1",', '');
//             RequestBody4 += StrSubstNo('"payment_frequency":"%1",', Loan."Repayment Frequency");
//             RequestBody4 += StrSubstNo('"physical_address1":"%1",', Members.County);
//             RequestBody4 += StrSubstNo('"physical_address2":"%1",', Members."Current Address");
//             RequestBody4 += StrSubstNo('"pin_number": "%1",', Members."P.I.N Number");
//             RequestBody4 += StrSubstNo('"plot_number": "%1",', '');
//             RequestBody4 += StrSubstNo('"post_code":"%1",', Members."Post Code");
//             RequestBody4 += StrSubstNo('"postal_address1":"%1",', Members.County);
//             RequestBody4 += StrSubstNo('"postal_address2": "%1",', Members."Current Address");
//             RequestBody4 += StrSubstNo('"postal_location_country": "%1",', Members.Nationality);
//             RequestBody4 += StrSubstNo('"postal_location_town": "%1",', Members.City);
//             RequestBody4 += StrSubstNo('"primary_id_doc_no": "%1",', Members."ID No.");
//             RequestBody4 += StrSubstNo('"primary_id_doc_type": "%1",', '001');
//             RequestBody4 += StrSubstNo('"prudential_risk_classification": "%1",', Loan."Loans Category-SASRA");
//             RequestBody4 += StrSubstNo('"repayment_period": "%1",', Loan."Installment Period");
//             RequestBody4 += StrSubstNo('"residence_type": "%1",', '');
//             RequestBody4 += StrSubstNo('"secondary_id_doc_no": "%1",', '');
//             RequestBody4 += StrSubstNo('"secondary_id_doc_type": "%1",', '');
//             RequestBody4 += StrSubstNo('"security_type": "%1",', 'U');
//             RequestBody4 += StrSubstNo('"surname": "%1",', Members."Last Name");
//             RequestBody4 += StrSubstNo('"trading_as": "%1",', Members."Nature of Business");
//             RequestBody4 += StrSubstNo('"work_telephone_number": "%1",', Members."Mobile Phone No");
//             RequestBody4 := DelChr(RequestBody4, '>', ',');
//             RequestBody4 += '}';
//             RequestBody4 += ']';
//             RequestBody4 += '}';

//             Response := CopyStr(RequestBody, 1, 1024) + CopyStr(RequestBody2, 1, 1024) + CopyStr(RequestBody3, 1, 1024) + CopyStr(RequestBody4, 1, 1024);

//             exit(Response);
//         end;
//     end;


//     procedure DailyPayment(Loan: Record Loans; CallbackURL: Text) Response: Text
//     var
//         RequestBody: Text[1024];
//         RequestBody2: Text[1024];
//         RequestBody3: Text[1024];
//         RequestBody4: Text[1024];
//         Members: Record Members;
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
//             Loan.CalcFields(Loan."Outstanding Balance");

//             //Arrears Calculation begin
//             LoanRepayment.Reset;
//             LoanRepayment.SetRange("Loan No.", Loan."Loan No.");
//             LoanRepayment.SetFilter("Repayment Date", '%1..%2', CalcDate('-CM', Today), CalcDate('CM', Today));
//             if LoanRepayment.Find('-') then begin
//                 Evaluate(RepayCode1, LoanRepayment."Repayment Code");
//                 RepaymentDate1 := LoanRepayment."Repayment Date";
//             end;

//             LoanRepayment.Reset;
//             LoanRepayment.SetRange("Loan No.", Loan."Loan No.");
//             LoanRepayment.SetFilter("Loan Amount", '>=%1', Loan."Outstanding Balance");
//             if LoanRepayment.Find('-') then begin
//                 Evaluate(CurrCode, LoanRepayment."Repayment Code");
//                 RepaymentDate2 := LoanRepayment."Repayment Date";
//             end;

//             //Installments
//             if (CurrCode - RepayCode1) < 0 then begin
//                 InstallmentArrears := (CurrCode - RepayCode1) * -1;
//                 InArrears := true;
//             end else begin
//                 if Loan."Repayment Frequency" = Loan."repayment frequency"::Daily then
//                     NextRepaymentDate := CalcDate('1D', RepaymentDate1)
//                 else if Loan."Repayment Frequency" = Loan."repayment frequency"::Weekly then
//                     NextRepaymentDate := CalcDate('1W', RepaymentDate1)
//                 else if Loan."Repayment Frequency" = Loan."repayment frequency"::Monthly then
//                     NextRepaymentDate := CalcDate('1M', RepaymentDate1)
//                 else if Loan."Repayment Frequency" = Loan."repayment frequency"::Quarterly then
//                     NextRepaymentDate := CalcDate('1Q', RepaymentDate1)
//                 else if Loan."Repayment Frequency" = Loan."repayment frequency"::"Bi-Annual" then
//                     NextRepaymentDate := CalcDate('6M', RepaymentDate1)
//                 else if Loan."Repayment Frequency" = Loan."repayment frequency"::Yearly then
//                     NextRepaymentDate := CalcDate('1Y', RepaymentDate1)

//             end;

//             //Number of days
//             //DaysArrears:= SaccoTrans.CalculateDays(RepaymentDate2,TODAY);


//             //End Arrears

//             RequestBody += '{';
//             RequestBody += StrSubstNo('"data_ref": "%1",', 'DP');
//             RequestBody += StrSubstNo('"institution_ref": "%1",', 'B');
//             RequestBody += StrSubstNo('"is_final_submission": "%1",', 'true');
//             RequestBody += StrSubstNo('"submission_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//             RequestBody += StrSubstNo('"submission_type": "%1",', 'D');
//             RequestBody += StrSubstNo('"template_version":"%1",', '4');
//             RequestBody += StrSubstNo('"callback_url":"%1",', CallbackURL);
//             RequestBody += '"data": [';
//             RequestBody += '{';
//             RequestBody += StrSubstNo('"account_number":"%1",', Loan."Disbursement Account No");
//             if Members."Group Account" then
//                 RequestBody += StrSubstNo('"account_indicator":"%1",', 'J')
//             else
//                 RequestBody += StrSubstNo('"account_indicator":"%1",', 'S');

//             RequestBody += StrSubstNo('"client_type":"%1",', 'A');
//             RequestBody += StrSubstNo('"company_name":"%1",', '');
//             RequestBody += StrSubstNo('"currency_facility":"%1",', Members."Currency Code");
//             RequestBody += StrSubstNo('"current_balance":"%1",', Loan."Outstanding Balance");
//             RequestBody += StrSubstNo('"days_arrears": "%1",', DaysArrears);
//             RequestBody += StrSubstNo('"forename1":"%1",', Members."First Name");
//             RequestBody += StrSubstNo('"forename2":"%1",', Members.Name);
//             RequestBody += StrSubstNo('"forename3":"%1",', Members."Last Name");
//             RequestBody += StrSubstNo('"installment_arrears":"%1",', InstallmentArrears);
//             RequestBody += StrSubstNo('"original_amount":"%1",', Loan."Approved Amount");
//             RequestBody += StrSubstNo('"payment_amount":"%1",', Loan.Repayment);
//             RequestBody += StrSubstNo('"payment_date":"%1",', DelChr(Format(Loan."Expected Date of Completion", 0, 9), '=', '-'));
//             RequestBody += StrSubstNo('"primary_id_doc_no":"%1",', Members."ID No.");
//             RequestBody += StrSubstNo('"primary_id_doc_type":"%1",', '001');
//             RequestBody += StrSubstNo('"snapshot_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//             RequestBody += StrSubstNo('"surname":"%1",', Members."Last Name");
//             RequestBody := DelChr(RequestBody, '>', ',');
//             RequestBody += '},';
//             RequestBody += '{';
//             RequestBody += StrSubstNo('"account_number":"%1",', Loan."Disbursement Account No");
//             if Members."Group Account" then
//                 RequestBody += StrSubstNo('"account_indicator":"%1",', 'J')
//             else
//                 RequestBody += StrSubstNo('"account_indicator":"%1",', 'S');

//             RequestBody += StrSubstNo('"client_type": "%1",', 'A');
//             RequestBody += StrSubstNo('"company_name": "%1",', '');
//             RequestBody += StrSubstNo('"currency_facility":"%1",', Members."Currency Code");
//             RequestBody += StrSubstNo('"current_balance":"%1",', Loan."Outstanding Balance");
//             RequestBody += StrSubstNo('"days_arrears":"%1",', DaysArrears);
//             RequestBody += StrSubstNo('"forename1":"%1",', Members."First Name");
//             RequestBody += StrSubstNo('"forename2":"%1",', Members.Name);
//             RequestBody += StrSubstNo('"forename3":"%1",', Members."Last Name");
//             RequestBody2 += StrSubstNo('"installment_arrears":"%1",', InstallmentArrears);
//             RequestBody2 += StrSubstNo('"original_amount":"%1",', Loan."Approved Amount");
//             RequestBody2 += StrSubstNo('"payment_amount":"%1",', Loan.Repayment);
//             RequestBody2 += StrSubstNo('"payment_date":"%1",', DelChr(Format(Loan."Expected Date of Completion", 0, 9), '=', '-'));
//             RequestBody2 += StrSubstNo('"primary_id_doc_no": "%1",', Members."ID No.");
//             RequestBody2 += StrSubstNo('"primary_id_doc_type":"%1",', '001');
//             RequestBody2 += StrSubstNo('"snapshot_date":"%1",', DelChr(Format(Today, 0, 9), '=', '-'));
//             RequestBody2 += StrSubstNo('"surname":"%1",', Members."Last Name");
//             RequestBody2 := DelChr(RequestBody2, '>', ',');

//             RequestBody2 += '}';

//             RequestBody2 += ']';
//             RequestBody2 += '}';

//             Response := CopyStr(RequestBody, 1, 1024) + CopyStr(RequestBody2, 1, 1024);
//             exit(Response);
//         end;
//     end;


//     procedure BalanceEnquiryRequest() Response: Text
//     var
//         RequestBody: Text[1024];
//         RequestBody1: Text[1024];
//         RequestBody3: Text[1024];
//         Text000: label '''';
//     begin
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"serviceName":"%1",', 'Balance');
//         RequestBody += StrSubstNo('"messageID":"%1",', 'test_003');
//         RequestBody += '"Connection": {';
//         RequestBody += StrSubstNo('"connectionID":"%1",', '');
//         RequestBody += StrSubstNo('"connectionPassword":"%1",', '');
//         RequestBody := DelChr(RequestBody, '>', ',');
//         RequestBody += '},';
//         RequestBody += '"getBalanceRequest": {';
//         RequestBody += '"OperationParameters": {';
//         RequestBody += StrSubstNo('"TransactionDate":"%1",', '2018-02-09T00:00:00');
//         RequestBody += StrSubstNo('"TerminalID":"%1",', '43');
//         RequestBody += StrSubstNo('"Channel":"%1",', 'POS');
//         RequestBody := DelChr(RequestBody, '>', ',');
//         RequestBody += '},';
//         RequestBody += '"Account": {';
//         RequestBody += StrSubstNo('"CreditAccount":"%1",', '0122232323');
//         RequestBody += StrSubstNo('"DebitAccount":"%1",', 'sacco_12345');
//         RequestBody := DelChr(RequestBody, '>', ',');
//         RequestBody += '},';
//         RequestBody += '"Institution": {';
//         RequestBody1 += StrSubstNo('"InstitutionCode":"%1",', '42993301');
//         RequestBody1 += StrSubstNo('"InstitutionName":"%1",', 'KENYA POLICE SACCO');
//         RequestBody1 := DelChr(RequestBody1, '>', ',');
//         RequestBody1 += '}';
//         RequestBody1 += ',';
//         RequestBody1 += '"Posting": {';
//         RequestBody1 += StrSubstNo('"ChargeAmount":"%1",', '20');
//         RequestBody1 += StrSubstNo('"ChargeCurrency":"%1",', 'KES');
//         RequestBody1 += StrSubstNo('"FeeAmount":"%1",', '10');
//         RequestBody1 += StrSubstNo('"FeeCurrency":"%1",', 'KES');
//         RequestBody1 += StrSubstNo('"Narrative":"%1",', 'Balance enquiry for account sacco_12345');
//         RequestBody1 := DelChr(RequestBody1, '>', ',');
//         RequestBody1 += '},';
//         RequestBody1 += '"AdditionalInfo": [';
//         RequestBody1 += '{';
//         RequestBody1 += StrSubstNo('"key":"%1",', 'rrn');
//         RequestBody1 += StrSubstNo('"value":"%1",', '5678');
//         RequestBody1 := DelChr(RequestBody1, '>', ',');
//         RequestBody1 += '}';
//         RequestBody1 += ']';
//         RequestBody1 += '}';
//         RequestBody1 += '}';

//         Response := CopyStr(RequestBody, 1, 1024) + CopyStr(RequestBody1, 1, 1024);
//         exit(Response);
//     end;


//     procedure FundsTransfer() Response: Text
//     var
//         RequestBody: Text[1024];
//         RequestBody1: Text[1024];
//         RequestBody3: Text[1024];
//     begin
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"serviceName":"%1",', 'FT');
//         RequestBody += StrSubstNo('"messageID":"%1",', 'test_004');
//         RequestBody += '"Connection":{';
//         RequestBody += StrSubstNo('"connectionID":"%1",', '');
//         RequestBody += StrSubstNo('"connectionPassword":"%1",', '');
//         RequestBody := DelChr(RequestBody, '>', ',');
//         RequestBody += '},';

//         RequestBody += '"sendFundsTransferRequest":{';
//         RequestBody += '"OperationParameters":{';
//         RequestBody += StrSubstNo('"TransactionDate":"%1",', '2018-02-09T00:00:00');
//         RequestBody += StrSubstNo('"TerminalID":"%1",', '43');
//         RequestBody += StrSubstNo('"Channel":"%1",', '');
//         RequestBody += StrSubstNo('"connectionMode":"%1",', '');
//         RequestBody += StrSubstNo('"TransactionType":"%1",', '0003');
//         RequestBody += StrSubstNo('"OriginalMessageID":"%1",', '');
//         RequestBody := DelChr(RequestBody, '>', ',');
//         RequestBody += '},';
//         RequestBody += '"Institution":{';
//         RequestBody += StrSubstNo('"InstitutionCode":"%1",', '42993301');
//         RequestBody += StrSubstNo('"InstitutionName":"%1",', 'KENYA POLICE SACCO');
//         RequestBody := DelChr(RequestBody, '>', ',');
//         RequestBody += '},';
//         RequestBody += '"Posting":{';
//         RequestBody += StrSubstNo('"DebitAccount":"%1",', 'sacco_12345');
//         RequestBody += StrSubstNo('"Amount":"%1",', '2000');
//         RequestBody += StrSubstNo('"Currency":"%1",', 'KES');
//         RequestBody1 += StrSubstNo('"CreditAccount":"%1",', '9876774');
//         RequestBody1 += StrSubstNo('"ChargeAmount":"%1",', '20');
//         RequestBody1 += StrSubstNo('"ChargeCurrency":"%1",', 'KES');
//         RequestBody1 += StrSubstNo('"FeeAmount":"%1",', '20');
//         RequestBody1 += StrSubstNo('"FeeCurrency":"%1",', 'KES');
//         RequestBody1 += StrSubstNo('"Narrative1":"%1",', 'Balance enquiry for account sacco_12345');
//         RequestBody1 += StrSubstNo('"Narrarive2":"%1",', '');
//         RequestBody1 := DelChr(RequestBody1, '>', ',');
//         RequestBody1 += '},';
//         RequestBody1 += '"AdditionalInfo":[';
//         RequestBody1 += '{';
//         RequestBody1 += StrSubstNo('"key":"%1",', 'rrn');
//         RequestBody1 += StrSubstNo('"value":"%1",', '5678');
//         RequestBody1 := DelChr(RequestBody1, '>', ',');
//         RequestBody1 += '},';
//         RequestBody1 += '{';
//         RequestBody1 += StrSubstNo('"key":"%1",', 'MPESATRX');
//         RequestBody1 += StrSubstNo('"value":"%1",', 'BG1212FR33');
//         RequestBody1 := DelChr(RequestBody1, '>', ',');
//         RequestBody1 += '}';
//         RequestBody1 += ']';
//         RequestBody1 += '}';
//         RequestBody1 += '}';

//         Response := CopyStr(RequestBody, 1, 1024) + CopyStr(RequestBody1, 1, 1024);
//         exit(Response);
//     end;


//     procedure MiniStatementRequest() Response: Text
//     var
//         RequestBody: Text[1024];
//         RequestBody1: Text[1024];
//         RequestBody3: Text[1024];
//     begin
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"serviceName":"%1",', 'MiniStatement');
//         RequestBody += StrSubstNo('"messageID":"%1",', 'test_004');
//         RequestBody += '"Connection":{';
//         RequestBody += StrSubstNo('"connectionID":"%1",', '');
//         RequestBody += StrSubstNo('"connectionPassword":"%1",', '');
//         RequestBody := DelChr(RequestBody, '>', ',');
//         RequestBody += '},';
//         RequestBody += '"ministatementRequest":{';
//         RequestBody += '"OperationParameters":{';
//         RequestBody += StrSubstNo('"TransactionDate":"%1",', '2018-02-09T00:00:00');
//         RequestBody += StrSubstNo('"MaxNumberRows":"%1",', '10');
//         RequestBody := DelChr(RequestBody, '>', ',');
//         RequestBody += '},';
//         RequestBody += '"Account":{';
//         RequestBody += StrSubstNo('"CreditAccount":"%1",', '0122232323');
//         RequestBody += StrSubstNo('"DebitAccount":"%1",', 'sacco_12345');
//         RequestBody += StrSubstNo('"MobileNumber":"%1",', '');
//         RequestBody := DelChr(RequestBody, '>', ',');

//         RequestBody1 += '},';
//         RequestBody1 += '"Institution":{';
//         RequestBody1 += StrSubstNo('"InstitutionCode":"%1",', '42993301');
//         RequestBody1 := DelChr(RequestBody1, '>', ',');
//         RequestBody1 += '},';
//         RequestBody1 += '"Posting":{';
//         RequestBody1 += StrSubstNo('"ChargeAmount":"%1",', '20');
//         RequestBody1 += StrSubstNo('"ChargeCurrency":"%1",', 'KES');
//         RequestBody1 += StrSubstNo('"FeeAmount":"%1",', '10');
//         RequestBody1 += StrSubstNo('"FeeCurrency":"%1",', 'KES');
//         RequestBody1 += StrSubstNo('"Narrative":"%1",', 'Balance enquiry for account sacco_12345');
//         RequestBody1 := DelChr(RequestBody1, '>', ',');
//         RequestBody1 += '},';
//         RequestBody1 += '"AdditionalInfo":[';
//         RequestBody1 += '{';
//         RequestBody1 += StrSubstNo('"key":"%1",', 'rrn');
//         RequestBody1 += StrSubstNo('"value":"%1",', '5678');
//         RequestBody1 := DelChr(RequestBody1, '>', ',');
//         RequestBody1 += '}';
//         RequestBody1 += ']';
//         RequestBody1 += '}';
//         RequestBody1 += '}';
//         Response := CopyStr(RequestBody, 1, 1024) + CopyStr(RequestBody1, 1, 1024);
//         exit(Response);
//     end;


//     procedure PayLoadBody(DocumentNo: Text) Response: Text
//     var
//         RequestBody: Text[1024];
//         RequestBody2: Text[1024];
//         SalesLine: Record "Sales Invoice Header";
//     begin
//         //WITH SalesLine  DO BEGIN
//         //now
//         /* grand_total = itemList.Sum(x => int.Parse(x.brut_price));
//          net_subtotal = (100.0 / 116.0) * grand_total;
//          tax_total = grand_total - net_subtotal;*/
//         SalesLine.Reset;
//         SalesLine.SetRange("Pre-Assigned No.", DocumentNo);
//         //SalesLine.SETRANGE("Posted to kra",FALSE);
//         if SalesLine.Find('-') then begin
//             SalesLine.CalcFields(Amount, "Amount Including VAT");
//             //FORMAT(SalesLine.Amount)
//             AMOUNT11 := Format(SalesLine."Amount Including VAT");
//             if SalesLine."Amount Including VAT" > 1000 then begin
//                 AMOUNT11 := CopyStr(AMOUNT11, StrPos(AMOUNT11, ','), 1);
//             end;
//             if SalesLine."Amount Including VAT" > 1000000 then begin
//                 AMOUNT11 := CopyStr(AMOUNT11, StrPos(AMOUNT11, ','), 1);
//             end;
//             AMOUNT222 := Format(SalesLine."Amount Including VAT" * (100 / 116));
//             if SalesLine."Amount Including VAT" * (100 / 116) > 1000 then begin
//                 AMOUNT222 := CopyStr(AMOUNT222, StrPos(AMOUNT222, ','), 1);
//             end;
//             if SalesLine."Amount Including VAT" * (100 / 116) > 1000000 then begin
//                 AMOUNT222 := CopyStr(AMOUNT222, StrPos(AMOUNT222, ','), 1);
//             end;
//             //AMOUNT222:=ROUND(ROUND(SalesLine."Amount Including VAT"*(100/116)));
//             //AMOUNT222:=FORMAT(AMOUNT222,0.00);
//             AMOUNT333 := (Format(SalesLine."Amount Including VAT" - (SalesLine."Amount Including VAT" * (100 / 116))));
//             // AMOUNT333:=FORMAT(AMOUNT333,0.00);
//             if (SalesLine."Amount Including VAT" - (SalesLine."Amount Including VAT" * (100 / 116))) > 1000 then begin
//                 AMOUNT333 := DelStr(AMOUNT333, StrPos(AMOUNT333, ','), 1);
//             end;
//             if (SalesLine."Amount Including VAT" - (SalesLine."Amount Including VAT" * (100 / 116))) > 1000000 then begin
//                 AMOUNT333 := DelStr(AMOUNT333, StrPos(AMOUNT333, ','), 1);
//             end;
//             //AMOUNT:=ROUND((SalesLine."Amount Including VAT"-(SalesLine."Amount Including VAT"*(100/116))));
//             //AMOUNT222:=FORMAT(AMOUNT,0.00);
//             //MESSAGE('DONE%1',AMOUNT);
//             RequestBody += '{';
//             RequestBody += StrSubstNo('"invoice_date":"%1",', SalesLine."Posting Date");
//             RequestBody += StrSubstNo('"invoice_number":"%1",', SalesLine."Pre-Assigned No.");
//             RequestBody += StrSubstNo('"invoice_pin":"%1",', 'P000598903C');//SalesLine."Pre-Assigned No.");
//             RequestBody += StrSubstNo('"customer_pin":"%1",', '');// SalesLine."No.");
//             RequestBody += StrSubstNo('"customer_exid":"%1",', '');
//             RequestBody += StrSubstNo('"grand_total":"%1",', AMOUNT11);//FORMAT((SalesLine."Amount Including VAT")));
//             RequestBody += StrSubstNo('"net_subtotal":"%1",', AMOUNT222);// FORMAT((SalesLine."Amount Including VAT"*(100/116))));
//             RequestBody += StrSubstNo('"tax_total":"%1",', AMOUNT333);//AMOUNT11-AMOUNT222);//FORMAT((SalesLine."Amount Including VAT"-(SalesLine."Amount Including VAT"*(100/116)))));
//             RequestBody += StrSubstNo('"net_discount_total":"%1",', '0.00');
//             RequestBody += StrSubstNo('"sel_currency":"%1",', 'KSH');
//             RequestBody += StrSubstNo('"rel_doc_number":"%1",', '');
//             RequestBody2 += StrSubstNo('"items_array": [');
//             RequestBody2 := DelChr(RequestBody2, '>', ',');
//             RequestBody2 += '{';
//             RequestBody2 += StrSubstNo('"name":"%1",', SalesLine."Posting Description");//"Meal Booking Description");
//             RequestBody2 += StrSubstNo('"hscode":"%1",', '');//SalesLine."Pre-Assigned No.");
//             RequestBody2 += StrSubstNo('"brut_price":"%1",', AMOUNT11);//FORMAT(SalesLine."Amount Including VAT"));
//             RequestBody2 += StrSubstNo('"quantity":"%1",', '1');//SalesLine."Doc. No. Occurrence");//"Quote Sent to Customer");
//             RequestBody2 := DelChr(RequestBody2, '>', ',');

//             RequestBody2 += ' }';
//             RequestBody2 += ' ]';
//             RequestBody2 += '}';
//             //MESSAGE('DONE%1',FORMAT(SalesLine."Amount Including VAT",0.00));
//             //MESSAGE('grand%1net%2tax%3',AMOUNT11,AMOUNT222,AMOUNT333);
//             //MESSAGE('grand%1net%2tax%3',ROUND(SalesLine."Amount Including VAT"),ROUND(SalesLine."Amount Including VAT"*(100/116)),ROUND(SalesLine."Amount Including VAT"-(SalesLine."Amount Including VAT"*(100/116))));
//             Response := CopyStr(RequestBody, 1, 1024) + CopyStr(RequestBody2, 1, 1024);
//             //SalesLine."kra codes":=Response;
//             //SalesLine."Posted to kra":=TRUE;

//             SalesLine.Modify;
//             exit(Response);
//         end;
//         /*"invoice_date": "01_08_2022",

//         "invoice_number": "INV0232035",

//         "invoice_pin": "P051201909L",

//         "customer_pin": "P051201909L",

//         "customer_exid": "1234",

//         "grand_total": "9860.00",

//         "net_subtotal": "8500.00",

//         "tax_total": "1360.00",

//         "net_discount_total": "0.00",

//         "sel_currency": "KSH",

//         "rel_doc_number": "",

//         "items_array": [

//         {

//         "name": "Monthly Rental Backup",

//         "hscode": "",

//         "brut_price": "9860.00",

//         "quantity": "1.00"

//         }*/

//     end;


//     procedure InitializeWebRequest22(var HttpWebRequestMgt: Codeunit "Http Web Request Mgt."; ApiUrl: Code[1000]; UserToken: Code[1000])
//     var
//         SecurityProtocolType: dotnet SecurityProtocolType;
//         ServicePointManager: dotnet ServicePointManager;
//     begin
//         InitializeJSON;
//         //UserToken:=
//         HttpWebRequestMgt.Initialize(ApiUrl);
//         HttpWebRequestMgt.SetMethod('get');
//         HttpWebRequestMgt.SetContentType('application/json');
//         HttpWebRequestMgt.SetReturnType('application/json');
//         HttpWebRequestMgt.AddHeader('cache-control', 'no-cache');
//         HttpWebRequestMgt.AddHeader('Authorization', 'Bearer ' + UserToken);

//         HttpWebRequestMgt.AddHeader('Content-Length', '0');

//         //For secure connection
//         ServicePointManager.SecurityProtocol := SecurityProtocolType.Tls12;
//     end;


//     procedure iprsPayLoadBody(DocumentNo: Text) Response: Text
//     var
//         RequestBody: Text[1024];
//         RequestBody2: Text[1024];
//         SalesLine: Record "Sales Invoice Header";
//     begin

//         //AMOUNT:=ROUND((SalesLine."Amount Including VAT"-(SalesLine."Amount Including VAT"*(100/116))));
//         //AMOUNT222:=FORMAT(AMOUNT,0.00);
//         //MESSAGE('DONE%1',AMOUNT);
//         RequestBody += '{';
//         RequestBody += StrSubstNo('"iD_Number" :"%1" ', DocumentNo);
//         //  RequestBody += STRSUBSTNO('"Password":"%1",','531d38d37777c5ff8888e1c86d8af4e83533995e9d2710ad98ba3f7b276d35d4');
//         //    RequestBody += STRSUBSTNO('"invoice_pin":"%1",', 'P000598903C');//SalesLine."Pre-Assigned No.");
//         //    RequestBody += STRSUBSTNO('"customer_pin":"%1",', '');// SalesLine."No.");
//         //    RequestBody += STRSUBSTNO('"customer_exid":"%1",',  '');
//         //    RequestBody += STRSUBSTNO('"grand_total":"%1",',AMOUNT11);//FORMAT((SalesLine."Amount Including VAT")));
//         //    RequestBody += STRSUBSTNO('"net_subtotal":"%1",',AMOUNT222);// FORMAT((SalesLine."Amount Including VAT"*(100/116))));
//         //    RequestBody += STRSUBSTNO('"tax_total":"%1",',AMOUNT333);//AMOUNT11-AMOUNT222);//FORMAT((SalesLine."Amount Including VAT"-(SalesLine."Amount Including VAT"*(100/116)))));
//         //    RequestBody += STRSUBSTNO('"net_discount_total":"%1",',  '0.00');
//         //    RequestBody += STRSUBSTNO('"sel_currency":"%1",',  'KSH');
//         //    RequestBody += STRSUBSTNO('"rel_doc_number":"%1",', '');
//         //    RequestBody2 += STRSUBSTNO('"items_array": [');
//         //    RequestBody2 := DELCHR(RequestBody2,'>',',');
//         //    RequestBody2+='{';
//         //            RequestBody2 += STRSUBSTNO('"name":"%1",',  SalesLine."Posting Description");//"Meal Booking Description");
//         //            RequestBody2 += STRSUBSTNO('"hscode":"%1",',  '');//SalesLine."Pre-Assigned No.");
//         //            RequestBody2 += STRSUBSTNO('"brut_price":"%1",',  AMOUNT11);//FORMAT(SalesLine."Amount Including VAT"));
//         //            RequestBody2 += STRSUBSTNO('"quantity":"%1",',  '1');//SalesLine."Doc. No. Occurrence");//"Quote Sent to Customer");
//         //             RequestBody2 := DELCHR(RequestBody2,'>',',');
//         //
//         //       RequestBody2+=' }';
//         //   RequestBody2+=' ]';
//         RequestBody2 += '}';
//         Response := CopyStr(RequestBody, 1, 1024) + CopyStr(RequestBody2, 1, 1024);
//         //END;
//         Message(Response);
//     end;


//     procedure GenerateToken22(DocumentNo: Text[1024]) AccessToken: Text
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

//         ApiUrl := 'https://cloud.coretec.co.ke:2020/IPRS/swagger/';//http://197.156.145.139:8084/api/sign?invoice+1';//http://197.248.179.158:8084/api/sign?invoice+2';

//         InitializeWebRequest2(HttpWebRequestMgt, ApiUrl);
//         PayLoadBody := '';
//         //PayLoadBody:='';
//         //PermissionSet.deleteblob;
//         TempBlob.DeleteAll;
//         //delete
//         TempBlob.Init;
//         TempBlob.Blob.CreateOutstream(OutStream);
//         OutStream.WriteText(iprsPayLoadBody(DocumentNo));
//         TempBlob.Insert;
//         TempBlob.CalcFields(Blob);

//         HttpWebRequestMgt.AddBodyBlob(TempBlob);
//         TempBlob.Init;
//         TempBlob.Blob.CreateInstream(ResponseInStream);
//         // MESSAGE('done');
//         // MESSAGE(AccessToken);
//         if HttpWebRequestMgt.GetResponse(ResponseInStream, HttpStatusCode, ResponseHeaders) then begin
//             ApiResponseText := TempBlob.ReadAsText('', Textencoding::UTF8);
//             //  MESSAGE(AccessToken);
//             //SLEEP(3000);
//             if ApiResponseText <> '' then begin
//                 ApiResponseObject := ApiResponseObject.Parse(ApiResponseText);
//                 if ApiResponseObject.HasValues then begin
//                     responseee1 := Format(ApiResponseObject.SelectToken('cu_serial_number'));
//                     responseee2 := Format(ApiResponseObject.SelectToken('cu_invoice_number'));
//                     AccessToken := responseee1 + responseee2;//FORMAT(ApiResponseObject.SelectToken('cu_invoice_number|cu_serial_number'));
//                                                              // MESSAGE(AccessToken);
//                 end else
//                     Error(PayloadError);
//             end;
//         end else begin
//             //Return status if Get Response returns empty
//             FaultResponse := WebRequestHelper.GetWebResponseError(WebException, ApiUrl);
//             // IF NOT ISNULL(WebException.Response) THEN BEGIN
//             //ResponseInStream := WebException.Response.GetResponseStream;
//             //StreamToLog(Instr,"Function" + ' Response');
//             //END;
//             Error(FaultResponse);
//         end;
//         //new now MOD res
//         // SalesHeader.RESET;
//         // SalesHeader.SETRANGE("Pre-Assigned No.",DocumentNo);
//         // IF SalesHeader.FIND('-') THEN BEGIN
//         //
//         // SalesHeader."Kra Codes":=responseee1;
//         // SalesHeader."cu invoice number":=responseee2;
//         // SalesHeader.MODIFY;
//         //END;
//         //MESSAGE(PayLoadBody(DocumentNo));
//         //MESSAGE('done%1',AccessToken);
//         exit(AccessToken);
//         //MESSAGE(AccessToken);
//     end;

//     local procedure QueryIPRSEndPoint(Requestedidno: Code[10]; status: Text; result: Text; search: Text)
//     var
//         IprsSetUp: Record "Iprs Set Up1";
//         StringBuilder: dotnet StringBuilder;
//         StringWriter: dotnet StringWriter;
//         StringReader: dotnet StringReader;
//         JsonTextWriter: dotnet JsonTextWriter;
//         ResponseMessage: dotnet HttpWebResponse;
//         StreamReader: dotnet StreamReader;
//         ApiResponseText: Text[200];
//         JOBJECT12: dotnet StringReader;
//         JsonText: Text;
//         RequestMessage: dotnet HttpWebRequest;
//         ResponseString: Text;
//         ContentHeaders: dotnet HttpRequestHeader;
//         Content12: dotnet HttpWebResponse;
//         Client: dotnet WebResponse;
//         IPRSAPICalls: Record "IPRS API Calls";
//         JOBJECT: dotnet JObject;
//         Content: dotnet JsonTextWriter;
//         AccessTokeN: Text;
//         JSonResponse: dotnet JObject;
//         CONTENT3: dotnet JTokenWriter;
//         token: Text;
//         OStream: OutStream;
//         ResultOStream: OutStream;
//     begin
//         entryno := 0;
//         IPRSAPICalls.Reset;
//         if IPRSAPICalls.Find('+') then
//             entryno := IPRSAPICalls."Entry No." + 1;
//         IPRSAPICalls.Init();
//         IPRSAPICalls."Entry No." := entryno;//0;
//         IPRSAPICalls."Request Status" := status;//'statustxt';
//         IPRSAPICalls."Request ID No." := Requestedidno;// RequestMessage;//'Requested_ID_Nuber';
//         IPRSAPICalls."Response Data".CreateOutstream(OStream);
//         OStream.WriteText(ResponseString);
//         IPRSAPICalls."Search Result".CreateOutstream(ResultOStream);
//         ResultOStream.WriteText(search);
//         IPRSAPICalls.Insert(true);
//         //end;
//     end;

//     local procedure MakeIPRSRequest(ID_No: Code[10])
//     var
//         Requests: Record "IPRS API Calls";
//     begin
//         Requests.Reset();
//         Requests.SetRange("Request ID No.", ID_No);
//         if Requests.FindLast() then begin
//             if Confirm('The request has already been attempted do you want to refresh?', false) then begin
//                 // QueryIPRSEndPoint(ID_No);
//                 GenerateToken(ID_No);
//             end else begin
//                 //Message(Requests."Search Result");
//                 // ReturnIPRSSearchResult(Requests);
//             end;
//         end else begin
//             // QueryIPRSEndPoint(ID_No);
//             GenerateToken(ID_No);
//             Requests.Reset();
//             Requests.SetRange("Request ID No.", ID_No);
//             if Requests.FindLast() then
//                 //  ReturnIPRSSearchResult(Requests);me
//                 Message('done');
//         end;
//         //end;
//     end;

//     local procedure ReturnIPRSSearchResult(IPRSCall: Record "IPRS API Calls"; IStream: InStream; SearchResult: Text)
//     begin
//         IPRSCall.CalcFields("Search Result", "Response Data");
//         if IPRSCall."Search Result".Hasvalue() or IPRSCall."Response Data".Hasvalue() then begin
//             if IPRSCall."Search Result".Hasvalue() then begin
//                 IPRSCall."Search Result".CreateInstream(IStream);
//                 IStream.ReadText(SearchResult);
//                 Message(SearchResult);
//             end else begin
//                 IPRSCall."Response Data".CreateInstream(IStream);
//                 IStream.ReadText(SearchResult);
//                 Message(SearchResult);
//             end;
//         end else
//             Message('Call Failed with status: ' + IPRSCall."Request Status");
//         Message(Format(IPRSCall."Response Data"));
//         //end;
//     end;

//     local procedure SplitString(var Text: Text; Separator: Text[1]) Token: Text
//     var
//         Pos: Integer;
//     begin
//         Pos := StrPos(Text, Separator);
//         if Pos > 0 then begin
//             Token := CopyStr(Text, 1, Pos - 1);
//             if Pos + 1 <= StrLen(Text) then
//                 Text := CopyStr(Text, Pos + 1)
//             else
//                 Text := '';
//         end else begin
//             Token := Text;
//             Text := '';
//         end;
//     end;
// }
