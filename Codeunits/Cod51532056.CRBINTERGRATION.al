codeunit 51532056 "CRB INTERGRATION" 
{

    trigger OnRun()
    begin
        //Message(GetAuthorizedToken);
        //Message(GetBearer(GetAuthorizedToken));
        // Message(retrieveDataCRB('770000077'));
        //Message(Format(test2));
    end;

    var
        HttpClient, HttpClient2, HttpClientSubmittedFiles, HttpClientSubmittedFiles2, HttpClientSubmittedFiles1 : HttpClient;

        HttpHeaders, HttpHeaders2, HttpHeadersSubmittedFiles, HttpHeadersSubmittedFiles2, HttpHeadersSubmittedFiles1 : HttpHeaders;
        HttpContent, HttpContent2, HttpContentSubmittedFiles, HttpContentSubmittedFiles2, HttpContentSubmittedFiles1 : HttpContent;
        HttpRequestMessage, HttpRequestMessage2, HttpRequestMessageSubmittedFiles, HttpRequestMessageSubmittedFiles2, HttpRequestMessageSubmittedFiles1 : HttpRequestMessage;
        HttpResponseMessage, HttpResponseMessage2, HttpResponseMessageSubmittedFiles, HttpResponseMessageSubmittedFiles2, HttpResponseMessageSubmittedFiles1 : HttpResponseMessage;

        JsonObject, JsonObject2, JsonObjectSubmittedFiles, JsonObjectSubmittedFiles2, JsonObjectSubmittedFiles1 : JsonObject;
        JSonTokenValue, JSonTokenValue2, JSonTokenValueSubmittedFiles, JSonTokenValueSubmittedFiles2, JSonTokenValueSubmittedFiles1 : JsonToken;
        TokenValue, TokenValue2 : Text;
        Members: Record Members;
        CompanyInfo: Record "Company Information";

        CRBSubmittedInformation: Record "CRB Submitted Information";

        TransactionCharges: Record "Transaction Charges";
        timeHelper: Codeunit "Type Helper";
        CryptographyManagement: codeunit "Cryptography Management";
        HashAlgorithmType: Option MD5,SHA1,SHA256,SHA384,SHA512;

        TypeHelper: Codeunit "Type Helper";
        UTC: Text;
        Timestamp: Text;


        AccountNoValue: Code[20];
        AcountStatusValue: Code[20];
        CurrentBalanceValue: Decimal;
        DateOpened: Code[20];
        DaysinArrears: Integer;
        Deliquency: Code[20];
        HighestDaysArrear: Integer;
        IsYourAccount: Boolean;
        LastPaymentAmount: Decimal;
        LastPaymentDate: Code[20];
        LoadedAt: Code[20];
        OriginalAmount: Decimal;
        OverdueBalance: Decimal;
        OverdueDate: Code[20];
        ProductType: Integer;
        EntryNo: Integer;
        JsonString: Text;

        AccountNoToken: JsonToken;
        AcountStatusToken: JsonToken;
        CurrentBalanceToken: JsonToken;
        DateOpenedToken: JsonToken;
        DaysinArrearsToken: JsonToken;
        DeliquencyToken: JsonToken;
        HighestDaysArrearToken: JsonToken;
        IsYourAccountToken: JsonToken;
        LastPaymentAmountToken: JsonToken;
        LastPaymentDateToken: JsonToken;
        LoadedAtToken: JsonToken;
        OriginalAmountToken: JsonToken;
        OverdueBalanceToken: JsonToken;
        OverdueDateToken: JsonToken;
        ProductTypeToken: JsonToken;
        CRBDetails: Record "CRB Details";



    procedure GetAuthorizedToken() BearerToken: Text
    var
        URL: Label 'https://api.metropol.co.ke:5558/api/v1/datasubmission/authenticate?grant_type=client_credentials';
        Response: Text;
        Values: Text;
        BasicAuth: Text;

    begin
        BasicAuth := AddHttpBasicAuthHeader('1XAWB2rS2g71o3QIJoqvdiuX2pJ082tN', 'b5RaWzzpXAWzZm5k');
        HttpRequestMessage.SetRequestUri(URL);
        HttpRequestMessage.Method('POST');
        HttpClient.DefaultRequestHeaders().Add('Authorization', BasicAuth);
        HttpRequestMessage.GetHeaders(HttpHeaders);
        HttpContent.WriteFrom(payload());
        HttpContent.GetHeaders(HttpHeaders);
        HttpHeaders.Remove('Content-Type');
        HttpHeaders.Add('Content-Type', 'application/json');

        HttpContent.GetHeaders(HttpHeaders);
        HttpRequestMessage.Content(HttpContent);
        if HttpClient.Send(HttpRequestMessage, HttpResponseMessage) then begin
            HttpResponseMessage.Content.ReadAs(Response);
            if HttpResponseMessage.IsSuccessStatusCode then begin
                HttpResponseMessage.Content.ReadAs(Response);
                // Message(Response);
                JsonObject.ReadFrom(Response);
                if not JsonObject.Get('access_token', JSonTokenValue) then begin
                    Error('Error reading name record');
                end;
                TokenValue := GetJSONTextField(JsonObject, 'access_token');
                Exit(TokenValue);
            end else
                Error('Error %1', Response)

        end;
        exit(TokenValue);
    end;



    procedure GetBearer(AccessToken: Text) Response: Text
    begin
        Response := StrSubstNo('Bearer %1', AccessToken);
        exit(Response);
    end;

    procedure SubmitData(Loan: Record Loans; MemberNo: Text[100]; Monthly: Boolean) Response: Text;
    var
        URL: Label 'https://api.metropol.co.ke:5558/api/v1/datasubmission/submit/data';
        Mbr: Record Members;
        MbrName: Text[50];
        SubmissionType: Option D,M;
    begin
        HttpRequestMessage2.SetRequestUri(URL);
        HttpRequestMessage2.Method('POST');
        HttpClient2.DefaultRequestHeaders().Add('Authorization', GetBearer(GetAuthorizedToken));
        HttpRequestMessage2.GetHeaders(HttpHeaders2);
        IF Monthly THEN BEGIN
            HttpContent2.WriteFrom(IndividualMonthlyConsumer(Loan, 'https://api.metropol.co.ke:5558/api/v1/datasubmission/upload/requests'));
            SubmissionType := SubmissionType::M;
        END ELSE BEGIN
            HttpContent2.WriteFrom(DailyPayment(Loan, 'https://api.metropol.co.ke:5558/api/v1/datasubmission/upload/requests'));
            SubmissionType := SubmissionType::D;
        END;
        // HttpContent2.WriteFrom(payload2);
        HttpContent2.GetHeaders(HttpHeaders2);
        HttpHeaders2.Remove('Content-Type');
        HttpHeaders2.Add('Content-Type', 'application/json');

        HttpContent2.GetHeaders(HttpHeaders2);
        HttpRequestMessage2.Content(HttpContent2);
        if HttpClient2.Send(HttpRequestMessage2, HttpResponseMessage2) then begin
            HttpResponseMessage2.Content.ReadAs(Response);
            if HttpResponseMessage2.IsSuccessStatusCode then begin
                HttpResponseMessage2.Content.ReadAs(Response);
                // Message(Response);
                JsonObject2.ReadFrom(Response);
                if not JsonObject2.Get('api_code_description', JSonTokenValue2) then begin
                    Error('Error reading name record');
                end;
                TokenValue2 := GetJSONTextField(JsonObject2, 'api_code_description');

                IF NOT CRBSubmittedInformation.GET(FORMAT(GetJSONTextField(JsonObject2, 'trx_id'))) THEN BEGIN
                    if Mbr.Get(MemberNo) then MbrName := Mbr.Name;

                    CRBSubmittedInformation.INIT;
                    CRBSubmittedInformation.Trx_id := FORMAT(GetJSONTextField(JsonObject2, 'trx_id'));
                    CRBSubmittedInformation.Description := FORMAT(GetJSONTextField(JsonObject2, 'api_code_description'));
                    CRBSubmittedInformation.Api_code := FORMAT(GetJSONTextField(JsonObject2, 'api_code'));
                    CRBSubmittedInformation.Has_Error := FALSE;
                    CRBSubmittedInformation.Success := TRUE;
                    CRBSubmittedInformation."Member No." := MemberNo;
                    CRBSubmittedInformation."Member Name" := MbrName;
                    CRBSubmittedInformation.SubmissionType := SubmissionType;
                    CRBSubmittedInformation.INSERT;
                    Message(TokenValue2);
                END;

            end else
                Error('Error %1', Response)

        end else
            Error('Nothing');
    end;


    procedure payload() Response: Text
    var
        RequestBody: Text[1024];
        RequestBody1: Text[1024];
    begin
        RequestBody += '{';
        RequestBody += STRSUBSTNO('"grant_type":"%1",', 'client_credentials');
        RequestBody := DELCHR(RequestBody, '>', ',');
        RequestBody += '}';

        Response := COPYSTR(RequestBody, 1, 1024);
        EXIT(Response);

    end;

    procedure GetFilesRequest(trx_id: Text; submission_type: Text; page: Text; page_size: Text) Response: Text
    var
        RequestBody: Text;
    begin
        RequestBody += '{';
        RequestBody += STRSUBSTNO('"request_code":"%1",', trx_id);
        RequestBody += STRSUBSTNO('"submission_type":"%1",', submission_type);
        RequestBody += STRSUBSTNO('"page":"%1",', page);
        RequestBody += STRSUBSTNO('"page_size":"%1",', page_size);
        RequestBody := DELCHR(RequestBody, '>', ',');
        RequestBody += '},';
        Response := COPYSTR(RequestBody, 1, 1024);
        EXIT(Response);
    end;

    procedure GetSubmittedFiles(Txr_id: Text[50]) Response: Text;
    var
        ApiUrlGetFiles: Text;
        CRBInfo: Record "CRB Submitted Information";
    begin
        ApiUrlGetFiles := 'https://api.metropol.co.ke:5558/api/v1/datasubmission/upload/requests';

        HttpRequestMessageSubmittedFiles.SetRequestUri(ApiUrlGetFiles);
        HttpRequestMessageSubmittedFiles.Method('GET');
        HttpClientSubmittedFiles.DefaultRequestHeaders().Add('Authorization', GetBearer(GetAuthorizedToken));
        HttpRequestMessageSubmittedFiles.GetHeaders(HttpHeadersSubmittedFiles);

        if CRBInfo.Get(Txr_id) then
            HttpContentSubmittedFiles.WriteFrom(GetFilesRequest(Txr_id, Format(CRBInfo.SubmissionType), '', ''));

        // HttpContent2.WriteFrom(payload2);
        HttpContentSubmittedFiles.GetHeaders(HttpHeadersSubmittedFiles);
        HttpHeadersSubmittedFiles.Remove('Content-Type');
        HttpHeadersSubmittedFiles.Add('Content-Type', 'application/json');

        HttpContentSubmittedFiles.GetHeaders(HttpHeadersSubmittedFiles);
        HttpRequestMessageSubmittedFiles.Content(HttpContentSubmittedFiles);
        if HttpClientSubmittedFiles.Get(ApiUrlGetFiles, HttpResponseMessageSubmittedFiles) then begin
            HttpResponseMessageSubmittedFiles.Content.ReadAs(Response);
            if HttpResponseMessageSubmittedFiles.IsSuccessStatusCode then begin
                HttpResponseMessageSubmittedFiles.Content.ReadAs(Response);
                //Message(Response);
                JsonObjectSubmittedFiles.ReadFrom(Response);
                if not JsonObjectSubmittedFiles.Get('api_code_description', JSonTokenValueSubmittedFiles) then begin
                    Error('Error reading name record');
                end;
                Message(GetJSONTextField(JsonObjectSubmittedFiles, 'api_code_description'));

            end else
                Error('Error %1', Response)

        end else
            Error('Nothing');
    end;


    procedure ValidationStatus(Txr_id: Text[50]) Response: Text;
    var
        ApiUrlGetFiles: Text;
    begin
        ApiUrlGetFiles := 'https://api.metropol.co.ke:5558/api/v1/datasubmission/upload/file?request_code=' + Txr_id;

        HttpRequestMessageSubmittedFiles.SetRequestUri(ApiUrlGetFiles);
        HttpRequestMessageSubmittedFiles.Method('GET');
        HttpClientSubmittedFiles.DefaultRequestHeaders().Add('Authorization', GetBearer(GetAuthorizedToken));
        HttpRequestMessageSubmittedFiles.GetHeaders(HttpHeadersSubmittedFiles);

        //if CRBInfo.Get(Txr_id) then
        HttpContentSubmittedFiles.WriteFrom(GetValidateParam(Txr_id));

        // HttpContent2.WriteFrom(payload2);
        HttpContentSubmittedFiles.GetHeaders(HttpHeadersSubmittedFiles);
        HttpHeadersSubmittedFiles.Remove('Content-Type');
        HttpHeadersSubmittedFiles.Add('Content-Type', 'application/json');

        HttpContentSubmittedFiles.GetHeaders(HttpHeadersSubmittedFiles);
        HttpRequestMessageSubmittedFiles.Content(HttpContentSubmittedFiles);
        if HttpClientSubmittedFiles.Get(ApiUrlGetFiles, HttpResponseMessageSubmittedFiles) then begin
            HttpResponseMessageSubmittedFiles.Content.ReadAs(Response);
            if HttpResponseMessageSubmittedFiles.IsSuccessStatusCode then begin
                HttpResponseMessageSubmittedFiles.Content.ReadAs(Response);
                JsonObjectSubmittedFiles.ReadFrom(Response);
                if not JsonObjectSubmittedFiles.Get('api_code_description', JSonTokenValueSubmittedFiles) then begin
                    Error('Error reading name record');
                end;

                Message(GetJSONTextField(JsonObjectSubmittedFiles, 'api_code_description'));

            end else
                Error('Error %1', Response)

        end else
            Error('Nothing');
    end;

    //Get Reference Code
    procedure GetReferenceCode(Txr_id: Text[50])
    var
        ApiUrlGetFiles: Text;
        Response: Text;
    begin
        ApiUrlGetFiles := 'https://api.metropol.co.ke:5558/api/v1/datasubmission/upload/file?request_code=' + Txr_id;

        HttpRequestMessageSubmittedFiles1.SetRequestUri(ApiUrlGetFiles);
        HttpRequestMessageSubmittedFiles1.Method('GET');
        HttpClientSubmittedFiles1.DefaultRequestHeaders().Add('Authorization', GetBearer(GetAuthorizedToken));
        HttpRequestMessageSubmittedFiles1.GetHeaders(HttpHeadersSubmittedFiles1);

        //if CRBInfo.Get(Txr_id) then
        HttpContentSubmittedFiles1.WriteFrom(GetValidateParam(Txr_id));

        // HttpContent2.WriteFrom(payload2);
        HttpContentSubmittedFiles1.GetHeaders(HttpHeadersSubmittedFiles1);
        HttpHeadersSubmittedFiles1.Remove('Content-Type');
        HttpHeadersSubmittedFiles1.Add('Content-Type', 'application/json');

        HttpContentSubmittedFiles1.GetHeaders(HttpHeadersSubmittedFiles1);
        HttpRequestMessageSubmittedFiles1.Content(HttpContentSubmittedFiles1);
        if HttpClientSubmittedFiles1.Get(ApiUrlGetFiles, HttpResponseMessageSubmittedFiles1) then begin
            HttpResponseMessageSubmittedFiles1.Content.ReadAs(Response);
            if HttpResponseMessageSubmittedFiles1.IsSuccessStatusCode then begin
                HttpResponseMessageSubmittedFiles1.Content.ReadAs(Response);
                JsonObjectSubmittedFiles1.ReadFrom(Response);
                if not JsonObjectSubmittedFiles1.Get('api_code_description', JSonTokenValueSubmittedFiles1) then begin
                    Error('Error reading name record');
                end;
                readNestedJSON(Response)
            end else
                Error('Error %1', Response)

        end else
            Error('Nothing');
    end;
    //End

    procedure readNestedJSON(JsonString: Text)
    var
        JsonResponse: JsonObject;
        JsonTokenValue: JsonToken;
        JsonArrayLines: JsonArray;
        JsonTokenLine: JsonToken;
        JsonObjectLine: JsonObject;
        ReferenceCodes: Record "Reference Codes";
    begin
        if JsonResponse.ReadFrom(JsonString) then begin
            JsonResponse.Get('data', JsonTokenValue);
            JsonArrayLines := JsonTokenValue.AsArray();
            foreach JsonTokenLine in JsonArrayLines do begin
                JsonObjectLine := JsonTokenLine.AsObject();
                if not ReferenceCodes.Get(GetJSONTextField(JsonObjectLine, 'reference_code')) then begin
                    ReferenceCodes.Init;
                    ReferenceCodes."Reference Code" := GetJSONTextField(JsonObjectLine, 'reference_code');
                    ReferenceCodes."Date Generated" := Today;
                    ReferenceCodes.Insert();
                end;
            end;
        end;
        Message('Reference Code Generated Successfully!');
    end;

    procedure GetJSONTextField(O: JsonObject; MemberTxt: Text): Text
    var
        Result: JsonToken;
    begin
        if O.Get(MemberTxt, Result) then
            exit(Result.AsValue().AsText());
    end;

    procedure GetErrorList(Ref_code: Text[50]) RepsonseStatus: Text;
    var
        ApiUrlGetFiles: Text;
        Response: Text;
        ReferenceCodesRec: Record "Reference Codes";
    begin
        ApiUrlGetFiles := 'https://api.metropol.co.ke:5558/api/v1/datasubmission/error/geterrorlist?reference_code=' + Ref_code;

        HttpRequestMessageSubmittedFiles2.SetRequestUri(ApiUrlGetFiles);
        HttpRequestMessageSubmittedFiles2.Method('GET');
        HttpClientSubmittedFiles2.DefaultRequestHeaders().Add('Authorization', GetBearer(GetAuthorizedToken));
        HttpRequestMessageSubmittedFiles2.GetHeaders(HttpHeadersSubmittedFiles2);

        //if CRBInfo.Get(Txr_id) then
        HttpContentSubmittedFiles2.WriteFrom(GetValidateParamError(Ref_code));

        // HttpContent2.WriteFrom(payload2);
        HttpContentSubmittedFiles2.GetHeaders(HttpHeadersSubmittedFiles2);
        HttpHeadersSubmittedFiles2.Remove('Content-Type');
        HttpHeadersSubmittedFiles2.Add('Content-Type', 'application/json');

        HttpContentSubmittedFiles2.GetHeaders(HttpHeadersSubmittedFiles2);
        HttpRequestMessageSubmittedFiles2.Content(HttpContentSubmittedFiles2);
        if HttpClientSubmittedFiles2.Get(ApiUrlGetFiles, HttpResponseMessageSubmittedFiles2) then begin
            HttpResponseMessageSubmittedFiles2.Content.ReadAs(Response);
            if HttpResponseMessageSubmittedFiles2.IsSuccessStatusCode then begin
                HttpResponseMessageSubmittedFiles2.Content.ReadAs(Response);
                JsonObjectSubmittedFiles2.ReadFrom(Response);
                if not JsonObjectSubmittedFiles2.Get('api_code_description', JSonTokenValueSubmittedFiles2) then begin
                    Error('Error reading name record');
                end;
                RepsonseStatus := Format(GetJSONTextField(JsonObjectSubmittedFiles2, 'api_code_description'));
            end else
                Error('Error %1', Response)

        end else
            Error('Nothing Found');
    end;

    procedure GetValidateParamError(trx_id: Text) Response: Text
    var
        RequestBody: Text;
    begin
        RequestBody += '{';
        RequestBody += STRSUBSTNO('"request_code":"%1",', trx_id);
        RequestBody := DELCHR(RequestBody, '>', ',');
        RequestBody += '},';
        Response := COPYSTR(RequestBody, 1, 1024);
        EXIT(Response);
    end;

    procedure GetValidateParam(trx_id: Text) Response: Text
    var
        RequestBody: Text;
    begin
        RequestBody += '{';
        RequestBody += STRSUBSTNO('"request_code":"%1",', trx_id);
        RequestBody := DELCHR(RequestBody, '>', ',');
        RequestBody += '},';
        Response := COPYSTR(RequestBody, 1, 1024);
        EXIT(Response);
    end;


    procedure CalculateDays(FromDate: Date; ToDate: Date) DiffDays: Integer
    var
    begin
        ToDate := (ToDate - 30);
        EXIT((CALCDATE('+30D', ToDate) - FromDate));
    end;

    procedure AddHttpBasicAuthHeader(PubKey: Text[50]; SecKey: Text[50]) AuthToken: Text
    var
        AuthString: Text;
        Base64Convert: Codeunit "Base64 Convert";

    begin
        AuthString := STRSUBSTNO('%1:%2', PubKey, SecKey);
        AuthString := Base64Convert.ToBase64(AuthString);
        AuthString := STRSUBSTNO('Basic %1', AuthString);

        exit(AuthString);
        // HttpClient.DefaultRequestHeaders().Add('Authorization', AuthString);
    end;

    procedure GetCurrentUtcTime() Timestamp: Text;
    var
        DateTime: DateTime;
        TempTime: Text;
    begin
        UTC := TypeHelper.GetCurrUTCDateTimeISO8601();
        Timestamp := DelChr(UTC, '=', ':,-,T,Z');

    end;

    procedure concString(PrivateKey: Text; PublicKey: Text; objectJson: Text; TimeStamp: Text) Response: Text
    begin
        exit(PrivateKey + objectJson + PublicKey + format(TimeStamp));
    end;

    procedure getJsonObject(IdNumber: Text[100]) Json_Object: Text
    begin
        exit(STRSUBSTNO('{"report_type":5,"identity_number":"%1","identity_type":"001","loan_amount":2000,"report_reason":1}', IdNumber));
    end;

    procedure getSHA256(IdNumber: Text[100]) Response: Text
    var
        PrivateKey: Text;
        ApiKey: Text;
        Hash: Text;
    begin
        PrivateKey := 'qiCDlrZzgzHjsFkktfgzfFLdscWmAE';
        ApiKey := 'sfwQGtwlqhPmHmSOkfeUWqgEWpsVHkdUZXUsRDwjUUxrKvnZriUkPzGDCQfD';
        exit(LowerCase(CryptographyManagement.GenerateHash(ConcatenateStrings(PrivateKey, getJsonObject(IdNumber), ApiKey, GetCurrentUtcTime), HashAlgorithmType::SHA256)));
    end;

    procedure retrieveDataCRB(IdNumber: Text[100]) Response: Text
    var
        URL: Label 'https://api.metropol.co.ke:5555/v2_1/report/json';
        HttpRequestMessage: HttpRequestMessage;
        HttpHeaders: HttpHeaders;
        HttpContent: HttpContent;
        HttpClient: HttpClient;
        HttpResponseMessage: HttpResponseMessage;
        JSonTokenValue: JsonToken;
        JsonObject: JsonObject;
        JsonArray: JsonArray;
        AccountNoToken: JsonToken;
        AccountNoValue: code[100];
        TokenValue, TokenValue2 : Text;
        IdNo: Text[10];
    begin

        HttpRequestMessage.SetRequestUri(URL);
        HttpRequestMessage.Method('POST');
        HttpContent.WriteFrom(getJsonObject(IdNumber));
        HttpRequestMessage.GetHeaders(HttpHeaders);
        HttpContent.GetHeaders(HttpHeaders);
        HttpHeaders.Remove('Content-Type');
        HttpHeaders.Add('Content-Type', 'application/json');
        HttpHeaders.Add('X-METROPOL-REST-API-KEY', 'sfwQGtwlqhPmHmSOkfeUWqgEWpsVHkdUZXUsRDwjUUxrKvnZriUkPzGDCQfD');
        HttpHeaders.Add('X-METROPOL-REST-API-HASH', getSHA256(IdNumber));
        HttpHeaders.Add('X-METROPOL-REST-API-TIMESTAMP', GetCurrentUtcTime);
        HttpContent.GetHeaders(HttpHeaders);
        HttpRequestMessage.Content(HttpContent);
        if HttpClient.Send(HttpRequestMessage, HttpResponseMessage) then begin
            HttpResponseMessage.Content.ReadAs(Response);
            if HttpResponseMessage.IsSuccessStatusCode then begin
                HttpResponseMessage.Content.ReadAs(Response);
                if JsonObject.ReadFrom(Response) then begin
                    //Get ID Nos:
                    if JsonObject.Get('identity_number', JSonTokenValue) then begin
                        JsonObject.ReadFrom(Response);
                        IdNo := Format(GetJSONTextField(JsonObject, 'identity_number'));
                    end;
                end;

                if JsonObject.Get('account_info', JSonTokenValue) then begin
                    JsonObject.ReadFrom(Response);
                    if JSonTokenValue.IsArray() then begin
                        JsonArray := JSonTokenValue.AsArray();
                        foreach JSonTokenValue in JsonArray do begin
                            JsonObject := JSonTokenValue.AsObject();
                            Message(format(JsonObject));
                            // Extract individual fields from the JSON object
                            if JsonObject.Get('account_number', AccountNoToken) then
                                AccountNoValue := AccountNoToken.AsValue().AsCode();

                            if JsonObject.Get('account_status', AcountStatusToken) then
                                AcountStatusValue := AcountStatusToken.AsValue().AsCode();

                            if JsonObject.Get('current_balance', CurrentBalanceToken) then
                                CurrentBalanceValue := CurrentBalanceToken.AsValue().AsDecimal();

                            if JsonObject.Get('date_opened', DateOpenedToken) then
                                DateOpened := DateOpenedToken.AsValue().AsCode();

                            if JsonObject.Get('days_in_arrears', DaysinArrearsToken) then
                                DaysinArrears := DaysinArrearsToken.AsValue().AsInteger();

                            if JsonObject.Get('delinquency_code', DeliquencyToken) then
                                Deliquency := DeliquencyToken.AsValue().AsCode();

                            if JsonObject.Get('highest_days_in_arrears', HighestDaysArrearToken) then
                                HighestDaysArrear := HighestDaysArrearToken.AsValue().AsInteger();

                            if JsonObject.Get('is_your_account', IsYourAccountToken) then
                                IsYourAccount := IsYourAccountToken.AsValue().AsBoolean();

                            if JsonObject.Get('last_payment_amount', LastPaymentAmountToken) then
                                LastPaymentAmount := LastPaymentAmountToken.AsValue().AsDecimal();

                            // if JsonObject.Get('original_amount', OriginalAmountToken) then
                            //     if OriginalAmountToken.IsValue then
                            //         originalAmount := OriginalAmountToken.AsValue().AsDecimal();

                            if JsonObject.Get('overdue_balance', OverdueBalanceToken) then
                                OverdueBalance := OverdueBalanceToken.AsValue().AsDecimal();

                            /*if JsonObject.Get('overdue_date', OverdueDateToken) then
                                OverdueDate := OverdueDateToken.AsValue().AsCode();*/

                            if JsonObject.Get('product_type_id', ProductTypeToken) then
                                ProductType := ProductTypeToken.AsValue().AsInteger();
                            insertIntoCRBDetails(
                            AccountNoValue,
                            AcountStatusValue,
                            CurrentBalanceValue,
                            DateOpened,
                            DaysinArrears,
                            Deliquency, HighestDaysArrear,
                            IsYourAccount,
                            LastPaymentAmount,
                            LastPaymentDate,
                            LoadedAt,
                            OriginalAmount,
                            OverdueBalance,
                            OverdueDate,
                            ProductType, IdNo)
                        end;
                    end;
                end;
                // Message(TokenValue);
            end else
                Error('There is an error in processing this information. Contact Admin');
        end;
    end;

    local procedure ConcatenateStrings(PrivateKey: Text; JsonObject: Text; PublicKey: Text; Timestamp: Text): Text
    var
        ConcatenatedString: Text;
    begin
        ConcatenatedString := PrivateKey + JsonObject + PublicKey + Timestamp;
        exit(ConcatenatedString);
    end;



    procedure insertIntoCRBDetails(AccountNoValue: Code[20]; AcountStatusValue: Code[20]; CurrentBalanceValue: Decimal; DateOpened: Code[20]; DaysinArrears: Integer; Deliquency: Code[20]; HighestDaysArrear: Integer; IsYourAccount: Boolean; LastPaymentAmount: Decimal; LastPaymentDate: Code[20]; LoadedAt: Code[20]; OriginalAmount: Decimal; OverdueBalance: Decimal; OverdueDate: Code[20]; ProductType: Integer; IdNumber: Text[10])
    begin
        CRBDetails.Reset();
        EntryNo := CRBDetails.Count();

        CRBDetails.Init();
        CRBDetails."Entry No" := EntryNo + 1;
        CRBDetails."Account No." := AccountNoValue;
        CRBDetails."Account Status" := AcountStatusValue;
        CRBDetails."Current Balance" := CurrentBalanceValue;
        CRBDetails."Date Opened" := DateOpened;
        CRBDetails."Days in Arrears" := DaysinArrears;
        CRBDetails."Delinquency Code" := Deliquency;
        CRBDetails.highest_days_in_arrears := HighestDaysArrear;
        CRBDetails.is_your_account := IsYourAccount;
        CRBDetails.last_payment_amount := LastPaymentAmount;
        CRBDetails.last_payment_date := LastPaymentDate;
        CRBDetails.loaded_at := LoadedAt;
        CRBDetails.original_amount := OriginalAmount;
        CRBDetails.overdue_balance := OverdueBalance;
        CRBDetails.overdue_date := OverdueDate;
        CRBDetails.product_type_id := ProductType;
        CRBDetails."Id No." := IdNumber;
        CRBDetails."Reference Date" := Today();
        CRBDetails.Insert();
    end;

    procedure IndividualMonthlyConsumer(Loan: Record Loans; CallbackURL: Text) Response: Text;
    var
        HeaderJSONObject: JsonObject;
        Line1JSONObject: JsonObject;
        Line1JSONObject1: JsonObject;
        JSONArray: JsonArray;
        InstallmentArrears: Integer;
        DaysArrears: Integer;
        GenderAcc: Code[50];
        LoanRepayment: Record "Loan Repayment Schedule";
        RepayCode1: Integer;
        CurrCode: Integer;
        RepaymentDate1: Date;
        RepaymentDate2: Date;
        NextRepaymentDate: Date;
        InArrears: Boolean;
        Mstatus: Code[50];
        AStatus: Code[50];
        IncomeAmount: Decimal;
    begin

        WITH Members DO BEGIN
            Members.RESET;
            Members.SETRANGE("No.", Loan."Member No.");
            IF Members.FIND('-') THEN BEGIN

                Loan.CALCFIELDS("Outstanding Balance");
                CompanyInfo.GET();

                IF Gender = Gender::Male THEN GenderAcc := 'M' ELSE GenderAcc := 'F';

                IF "Marital Status" = "Marital Status"::Single THEN
                    Mstatus := 'S' ELSE
                    IF "Marital Status" = "Marital Status"::Married THEN
                        Mstatus := 'M' ELSE
                        IF "Marital Status" = "Marital Status"::Divorced THEN
                            Mstatus := 'D';
                //ELSE
                //  IF ("Marital Status" = "Marital Status"::Widow) THEN Mstatus := 'W';


                IF Status = Status::Active THEN
                    AStatus := 'F'
                ELSE
                    IF Status = Status::Dormant THEN
                        AStatus := 'B'
                    ELSE
                        IF Status = Status::Frozen THEN
                            AStatus := 'K'
                        ELSE
                            IF Status = Status::"Withdrawal Application" THEN
                                AStatus := 'C'
                            ELSE
                                IF Status = Status::Withdrawn THEN
                                    AStatus := 'H'
                                ELSE
                                    IF Status = Status::Deceased THEN
                                        AStatus := 'L'
                                    ELSE
                                        IF Status = Status::Defaulter THEN
                                            AStatus := 'M'
                                        ELSE
                                            IF Status = Status::Closed THEN AStatus := 'A';


                //Arrears Calculation begin
                LoanRepayment.RESET;
                LoanRepayment.SETRANGE("Loan No.", Loan."Loan No.");
                LoanRepayment.SETFILTER("Repayment Date", '%1..%2', CALCDATE('-CM', TODAY), CALCDATE('CM', TODAY));
                IF LoanRepayment.FIND('-') THEN BEGIN
                    EVALUATE(RepayCode1, LoanRepayment."Repayment Code");
                    RepaymentDate1 := LoanRepayment."Repayment Date";
                END;

                LoanRepayment.RESET;
                LoanRepayment.SETRANGE("Loan No.", Loan."Loan No.");
                LoanRepayment.SETFILTER("Loan Amount", '>=%1', Loan."Outstanding Balance");
                IF LoanRepayment.FIND('-') THEN BEGIN
                    EVALUATE(CurrCode, LoanRepayment."Repayment Code");
                    RepaymentDate2 := LoanRepayment."Repayment Date";
                END;

                //Installments
                IF (CurrCode - RepayCode1) < 0 THEN BEGIN
                    InstallmentArrears := (CurrCode - RepayCode1) * -1;
                    //Number of days
                    DaysArrears := CalculateDays(RepaymentDate2, TODAY);
                    //End
                    InArrears := TRUE;
                END ELSE BEGIN
                    RepaymentDate1 := TODAY;
                    //Repayment Frequency
                    IF Loan."Repayment Frequency" = Loan."Repayment Frequency"::Daily THEN
                        NextRepaymentDate := CALCDATE('1D', RepaymentDate1)
                    ELSE
                        IF Loan."Repayment Frequency" = Loan."Repayment Frequency"::Weekly THEN
                            NextRepaymentDate := CALCDATE('1W', RepaymentDate1)
                        ELSE
                            IF Loan."Repayment Frequency" = Loan."Repayment Frequency"::Monthly THEN
                                NextRepaymentDate := CALCDATE('1M+CM', RepaymentDate1)
                            ELSE

                                IF Loan."Repayment Frequency" = Loan."Repayment Frequency"::Yearly THEN
                                    NextRepaymentDate := CALCDATE('1Y', RepaymentDate1)
                END;


                //End Arrears

                //Income Amount
                IncomeAmount := Loan.Repayment + ((Loan."Approved Amount" * (Loan.Interest / 100)) / 12);
                //End


                HeaderJSONObject.Add('data_ref', 'CE');
                HeaderJSONObject.Add('institution_ref', 'B');
                HeaderJSONObject.Add('is_final_submission', 'true');
                HeaderJSONObject.Add('submission_date', DELCHR(FORMAT(TODAY, 0, 9), '=', '-'));
                HeaderJSONObject.Add('submission_type', 'M');
                HeaderJSONObject.Add('template_version', '4');
                HeaderJSONObject.Add('callback_url', CallbackURL);

                Clear(Line1JSONObject);



                Line1JSONObject.Add('account_closure_reason', '');

                if Members."Group Account" then
                    Line1JSONObject.Add('account_indicator', 'J')
                else
                    Line1JSONObject.Add('account_indicator', 'S');

                Line1JSONObject.Add('account_number', Loan."Disbursement Account No");
                Line1JSONObject.Add('account_product_type', Loan."Loan Product Type");
                Line1JSONObject.Add('account_status', AStatus);
                Line1JSONObject.Add('account_status_date', DELCHR(FORMAT(TODAY, 0, 9), '=', '-'));
                Line1JSONObject.Add('current_balance_kes', Loan."Outstanding Balance");
                Line1JSONObject.Add('client_number', "No.");
                Line1JSONObject.Add('consumer_email', "E-Mail");
                Line1JSONObject.Add('currency_facility', "Currency Code");
                Line1JSONObject.Add('current_balance', Loan."Outstanding Balance");
                Line1JSONObject.Add('date_account_opened', DELCHR(FORMAT("Registration Date", 0, 9), '=', '-'));
                Line1JSONObject.Add('days_arrears', DaysArrears);
                Line1JSONObject.Add('deferred_payment_amount', '');
                Line1JSONObject.Add('deferred_payment_date', '');
                Line1JSONObject.Add('disbursement_date', DELCHR(FORMAT(Loan."Disbursement Date", 0, 9), '=', '-'));
                Line1JSONObject.Add('dob', DELCHR(FORMAT("Date of Birth", 0, 9), '=', '-'));
                Line1JSONObject.Add('employer_name', "Employer Code");
                Line1JSONObject.Add('employment_date', '');
                Line1JSONObject.Add('employment_type', '');
                Line1JSONObject.Add('forename1', "First Name");
                Line1JSONObject.Add('forename2', "Last Name");
                Line1JSONObject.Add('forename3', '');
                Line1JSONObject.Add('gender', GenderAcc);
                Line1JSONObject.Add('group_id', '');
                Line1JSONObject.Add('home_telephone_number', "Mobile Phone No");
                Line1JSONObject.Add('income_amount', IncomeAmount);
                Line1JSONObject.Add('industry_type', '');
                Line1JSONObject.Add('installment_amount', Loan.Repayment);
                Line1JSONObject.Add('installment_arrears', InstallmentArrears);
                Line1JSONObject.Add('installment_due_date', DELCHR(FORMAT(Loan."Expected Date of Completion", 0, 9), '=', '-'));
                Line1JSONObject.Add('latest_payment_amount', '');
                Line1JSONObject.Add('latest_payment_date', DELCHR(FORMAT('', 0, 9), '=', '-'));
                Line1JSONObject.Add('lenders_branch_code', "Global Dimension 2 Code");
                Line1JSONObject.Add('lenders_branch_name', "Global Dimension 2 Code");
                Line1JSONObject.Add('lenders_registered_name', CompanyInfo.Name);
                Line1JSONObject.Add('lenders_trading_name', CompanyInfo.Name);
                Line1JSONObject.Add('location_country', Nationality);
                Line1JSONObject.Add('location_town', City);
                Line1JSONObject.Add('marital_status', Mstatus);
                Line1JSONObject.Add('mobile_telephone_number', "Mobile Phone No");
                Line1JSONObject.Add('nationality', Nationality);
                Line1JSONObject.Add('old_account_number', "Old Member No.");
                Line1JSONObject.Add('original_amount', Loan."Approved Amount");
                // Line1JSONObject.Add('other_id_doc_no', "Tax Identification No.");
                Line1JSONObject.Add('other_id_doc_no', "ID No.");
                Line1JSONObject.Add('other_id_doc_type', '');
                Line1JSONObject.Add('overdue_balance', Loan."Outstanding Bills" - (Loan.Repayment + Loan.Repayment * Loan.Interest * 0.01 / 12));
                if InArrears then
                    Line1JSONObject.Add('overdue_date', DELCHR(FORMAT(RepaymentDate2, 0, 9), '=', '-'))
                else
                    Line1JSONObject.Add('overdue_date', DELCHR(FORMAT(NextRepaymentDate, 0, 9), '=', '-'));

                Line1JSONObject.Add('passport_country_code', Nationality);
                Line1JSONObject.Add('payment_frequency', Loan."Repayment Frequency");
                Line1JSONObject.Add('physical_address1', County);
                Line1JSONObject.Add('physical_address2', "Current Address");
                Line1JSONObject.Add('pin_number', '');
                Line1JSONObject.Add('plot_number', '');
                Line1JSONObject.Add('post_code', "Post Code");
                Line1JSONObject.Add('postal_address1', County);
                Line1JSONObject.Add('postal_address2', "Current Address");
                Line1JSONObject.Add('postal_location_country', Nationality);
                Line1JSONObject.Add('postal_location_town', City);
                //  Line1JSONObject.Add('primary_id_doc_no', "Tax Identification No.");
                Line1JSONObject.Add('primary_id_doc_no', "ID No.");
                Line1JSONObject.Add('primary_id_doc_type', '001');
                Line1JSONObject.Add('prudential_risk_classification', '');
                Line1JSONObject.Add('repayment_period', Format(Loan."Installment Period"));
                Line1JSONObject.Add('residence_type', '');
                Line1JSONObject.Add('secondary_id_doc_no', '');
                Line1JSONObject.Add('secondary_id_doc_type', '');
                Line1JSONObject.Add('security_type', 'U');
                Line1JSONObject.Add('surname', "Last Name");
                Line1JSONObject.Add('trading_as', "Nature of Business");
                Line1JSONObject.Add('work_telephone_number', "Mobile Phone No");
                JSONArray.Add(Line1JSONObject);


                Clear(Line1JSONObject1);
                Line1JSONObject1.Add('account_closure_reason', '');
                if Members."Group Account" then
                    Line1JSONObject1.Add('account_indicator', 'J')
                else
                    Line1JSONObject1.Add('account_indicator', 'S');

                Line1JSONObject1.Add('account_number', Loan."Disbursement Account No");
                Line1JSONObject1.Add('account_product_type', Loan."Loan Product Type");
                Line1JSONObject1.Add('account_status', AStatus);
                Line1JSONObject1.Add('account_status_date', DELCHR(FORMAT(TODAY, 0, 9), '=', '-'));
                Line1JSONObject1.Add('current_balance_kes', Loan."Outstanding Balance");
                Line1JSONObject1.Add('client_number', "No.");
                Line1JSONObject1.Add('consumer_email', "E-Mail");
                Line1JSONObject1.Add('currency_facility', "Currency Code");
                Line1JSONObject1.Add('current_balance', Loan."Outstanding Balance");
                Line1JSONObject1.Add('date_account_opened', DELCHR(FORMAT("Registration Date", 0, 9), '=', '-'));
                Line1JSONObject1.Add('days_arrears', DaysArrears);
                Line1JSONObject1.Add('deferred_payment_amount', '');
                Line1JSONObject1.Add('deferred_payment_date', '');
                Line1JSONObject1.Add('disbursement_date', DELCHR(FORMAT(Loan."Disbursement Date", 0, 9), '=', '-'));
                Line1JSONObject1.Add('dob', DELCHR(FORMAT("Date of Birth", 0, 9), '=', '-'));
                Line1JSONObject1.Add('employer_name', "Employer Code");
                Line1JSONObject1.Add('employment_date', '');
                Line1JSONObject1.Add('employment_type', '');
                Line1JSONObject1.Add('forename1', "First Name");
                Line1JSONObject1.Add('forename2', "Last Name");
                Line1JSONObject1.Add('forename3', '');
                Line1JSONObject1.Add('gender', GenderAcc);
                Line1JSONObject1.Add('group_id', '');
                Line1JSONObject1.Add('home_telephone_number', "Mobile Phone No");
                Line1JSONObject1.Add('income_amount', IncomeAmount);
                Line1JSONObject1.Add('industry_type', '');
                Line1JSONObject1.Add('installment_amount', Loan.Repayment);
                Line1JSONObject1.Add('installment_arrears', InstallmentArrears);
                Line1JSONObject1.Add('installment_due_date', DELCHR(FORMAT(Loan."Expected Date of Completion", 0, 9), '=', '-'));
                Line1JSONObject1.Add('latest_payment_amount', '');
                Line1JSONObject1.Add('latest_payment_date', DELCHR(FORMAT('', 0, 9), '=', '-'));
                Line1JSONObject1.Add('lenders_branch_code', "Global Dimension 2 Code");
                Line1JSONObject1.Add('lenders_branch_name', "Global Dimension 2 Code");
                Line1JSONObject1.Add('lenders_registered_name', CompanyInfo.Name);
                Line1JSONObject1.Add('lenders_trading_name', CompanyInfo.Name);
                Line1JSONObject1.Add('location_country', Nationality);
                Line1JSONObject1.Add('location_town', City);
                Line1JSONObject1.Add('marital_status', Mstatus);
                Line1JSONObject1.Add('mobile_telephone_number', '');
                Line1JSONObject1.Add('nationality', Nationality);
                Line1JSONObject1.Add('old_account_number', '');
                Line1JSONObject1.Add('original_amount', Loan."Approved Amount");
                //  Line1JSONObject1.Add('other_id_doc_no', "Tax Identification No.");
                Line1JSONObject1.Add('other_id_doc_no', "ID No.");
                Line1JSONObject1.Add('other_id_doc_type', '');
                Line1JSONObject1.Add('overdue_balance', Loan."Outstanding Bills" - (Loan.Repayment + Loan.Repayment * Loan.Interest * 0.01 / 12));
                if InArrears then
                    Line1JSONObject1.Add('overdue_date', DELCHR(FORMAT(RepaymentDate2, 0, 9), '=', '-'))
                else
                    Line1JSONObject1.Add('overdue_date', DELCHR(FORMAT(NextRepaymentDate, 0, 9), '=', '-'));

                Line1JSONObject1.Add('passport_country_code', '');
                Line1JSONObject1.Add('payment_frequency', Loan."Repayment Frequency");
                Line1JSONObject1.Add('physical_address1', County);
                Line1JSONObject1.Add('physical_address2', "Current Address");
                Line1JSONObject1.Add('pin_number', '');
                Line1JSONObject1.Add('plot_number', '');
                Line1JSONObject1.Add('post_code', "Post Code");
                Line1JSONObject1.Add('postal_address1', County);
                Line1JSONObject1.Add('postal_address2', "Current Address");
                Line1JSONObject1.Add('postal_location_country', Nationality);
                Line1JSONObject1.Add('postal_location_town', City);
                // Line1JSONObject1.Add('primary_id_doc_no', "Tax Identification No.");
                Line1JSONObject1.Add('primary_id_doc_no', "ID No.");
                Line1JSONObject1.Add('primary_id_doc_type', '001');
                Line1JSONObject1.Add('prudential_risk_classification', '');
                Line1JSONObject1.Add('repayment_period', Format(Loan."Installment Period"));
                Line1JSONObject1.Add('residence_type', '');
                Line1JSONObject1.Add('secondary_id_doc_no', '');
                Line1JSONObject1.Add('secondary_id_doc_type', '');
                Line1JSONObject1.Add('security_type', 'U');
                Line1JSONObject1.Add('surname', "Last Name");
                Line1JSONObject1.Add('trading_as', "Nature of Business");
                Line1JSONObject1.Add('work_telephone_number', "Mobile Phone No");
                JSONArray.Add(Line1JSONObject1);


                HeaderJSONObject.Add('data', JSONArray);

                HeaderJSONObject.WriteTo(Response)

            end;


        end;
    end;

    procedure DailyPayment(Loan: Record Loans; CallbackURL: Text) Response: Text
    var
        HeaderJSONObject: JsonObject;
        Line1JSONObject: JsonObject;
        Line1JSONObject1: JsonObject;
        JSONArray: JsonArray;
        InstallmentArrears: Integer;
        DaysArrears: Integer;
        GenderAcc: Code[50];
        LoanRepayment: Record "Loan Repayment Schedule";
        RepayCode1: Integer;
        CurrCode: Integer;
        RepaymentDate1: Date;
        RepaymentDate2: Date;
        NextRepaymentDate: Date;
        InArrears: Boolean;
        Mstatus: Code[50];
        AStatus: Code[50];
    begin
        WITH Members DO BEGIN
            Members.RESET;
            Members.SETRANGE("No.", Loan."Member No.");
            IF Members.FIND('-') THEN BEGIN

                Loan.CALCFIELDS(Loan."Outstanding Balance");

                //Arrears Calculation begin
                LoanRepayment.RESET;
                LoanRepayment.SETRANGE("Loan No.", Loan."Loan No.");
                LoanRepayment.SETFILTER("Repayment Date", '%1..%2', CALCDATE('-CM', TODAY), CALCDATE('CM', TODAY));
                IF LoanRepayment.FIND('-') THEN BEGIN
                    EVALUATE(RepayCode1, LoanRepayment."Repayment Code");
                    RepaymentDate1 := LoanRepayment."Repayment Date";
                END;

                LoanRepayment.RESET;
                LoanRepayment.SETRANGE("Loan No.", Loan."Loan No.");
                LoanRepayment.SETFILTER("Loan Amount", '>=%1', Loan."Outstanding Balance");
                IF LoanRepayment.FIND('-') THEN BEGIN
                    EVALUATE(CurrCode, LoanRepayment."Repayment Code");
                    RepaymentDate2 := LoanRepayment."Repayment Date";
                END;

                //Installments
                IF (CurrCode - RepayCode1) < 0 THEN BEGIN
                    InstallmentArrears := (CurrCode - RepayCode1) * -1;
                    //Number of days
                    DaysArrears := CalculateDays(RepaymentDate2, TODAY);
                    //End
                    InArrears := TRUE;
                END ELSE BEGIN
                    RepaymentDate1 := TODAY;
                    IF Loan."Repayment Frequency" = Loan."Repayment Frequency"::Daily THEN
                        NextRepaymentDate := CALCDATE('1D', RepaymentDate1)
                    ELSE
                        IF Loan."Repayment Frequency" = Loan."Repayment Frequency"::Weekly THEN
                            NextRepaymentDate := CALCDATE('1W', RepaymentDate1)
                        ELSE
                            IF Loan."Repayment Frequency" = Loan."Repayment Frequency"::Monthly THEN
                                NextRepaymentDate := CALCDATE('1M', RepaymentDate1)

                            ELSE
                                IF Loan."Repayment Frequency" = Loan."Repayment Frequency"::"Bi-Annual" THEN
                                    NextRepaymentDate := CALCDATE('6M', RepaymentDate1)
                                ELSE
                                    IF Loan."Repayment Frequency" = Loan."Repayment Frequency"::Yearly THEN
                                        NextRepaymentDate := CALCDATE('1Y', RepaymentDate1)

                END;

                HeaderJSONObject.Add('data_ref', 'CE');
                HeaderJSONObject.Add('institution_ref', 'B');
                HeaderJSONObject.Add('is_final_submission', 'true');
                HeaderJSONObject.Add('submission_date', DELCHR(FORMAT(TODAY, 0, 9), '=', '-'));
                HeaderJSONObject.Add('submission_type', 'D');
                HeaderJSONObject.Add('template_version', '4');
                HeaderJSONObject.Add('callback_url', CallbackURL);

                Clear(Line1JSONObject);
                Line1JSONObject.Add('account_number', Loan."Disbursement Account No");

                if Members."Group Account" then
                    Line1JSONObject.Add('account_indicator', 'J')
                else
                    Line1JSONObject.Add('account_indicator', 'S');

                Line1JSONObject.Add('client_type', 'A');
                Line1JSONObject.Add('company_name', '');
                Line1JSONObject.Add('currency_facility', "Currency Code");
                Line1JSONObject.Add('current_balance', Loan."Outstanding Balance");
                Line1JSONObject.Add('days_arrears', DaysArrears);
                Line1JSONObject.Add('forename1', "First Name");
                Line1JSONObject.Add('forename2', Name);
                Line1JSONObject.Add('forename3', "Last Name");
                Line1JSONObject.Add('installment_arrears', InstallmentArrears);
                Line1JSONObject.Add('original_amount', Loan."Approved Amount");
                Line1JSONObject.Add('payment_amount', Loan.Repayment);
                Line1JSONObject.Add('payment_date', DELCHR(FORMAT(Loan."Expected Date of Completion", 0, 9), '=', '-'));
                // Line1JSONObject.Add('primary_id_doc_no', "Tax Identification No.");
                Line1JSONObject.Add('primary_id_doc_no', "ID No.");
                Line1JSONObject.Add('primary_id_doc_type', '001');
                Line1JSONObject.Add('snapshot_date', DELCHR(FORMAT(TODAY, 0, 9), '=', '-'));
                Line1JSONObject.Add('surname', "Last Name");
                JSONArray.Add(Line1JSONObject);

                Clear(Line1JSONObject1);
                Line1JSONObject1.Add('account_number', Loan."Disbursement Account No");

                if Members."Group Account" then
                    Line1JSONObject1.Add('account_indicator', 'J')
                else
                    Line1JSONObject1.Add('account_indicator', 'S');

                Line1JSONObject1.Add('client_type', 'A');
                Line1JSONObject1.Add('company_name', '');
                Line1JSONObject1.Add('currency_facility', "Currency Code");
                Line1JSONObject1.Add('current_balance', Loan."Outstanding Balance");
                Line1JSONObject1.Add('days_arrears', DaysArrears);
                Line1JSONObject1.Add('forename1', "First Name");
                Line1JSONObject1.Add('forename2', Name);
                Line1JSONObject1.Add('forename3', "Last Name");
                Line1JSONObject1.Add('installment_arrears', InstallmentArrears);
                Line1JSONObject1.Add('original_amount', Loan."Approved Amount");
                Line1JSONObject1.Add('payment_amount', Loan.Repayment);
                Line1JSONObject1.Add('payment_date', DELCHR(FORMAT(Loan."Expected Date of Completion", 0, 9), '=', '-'));
                // Line1JSONObject1.Add('primary_id_doc_no', "Tax Identification No.");
                Line1JSONObject1.Add('primary_id_doc_no', "ID No.");
                Line1JSONObject1.Add('primary_id_doc_type', '001');
                Line1JSONObject1.Add('snapshot_date', DELCHR(FORMAT(TODAY, 0, 9), '=', '-'));
                Line1JSONObject1.Add('surname', "Last Name");
                JSONArray.Add(Line1JSONObject1);

                HeaderJSONObject.Add('data', JSONArray);

                HeaderJSONObject.WriteTo(Response)

            end;
        end;
    end;



}

