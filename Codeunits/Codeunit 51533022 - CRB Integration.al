Codeunit 51533022 "CRB Integration"
{

    trigger OnRun()
    var
    begin
        //Message('Authorized Token is %1', GetAuthorizedToken);
        //Message('Bearer Token is %1', GetBearer(GetAuthorizedToken));
        //Message(SubmitData);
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
        CurrentBalanceValue: Code[30];
        DateOpened: Code[20];
        DaysinArrears: Integer;
        Deliquency: Code[20];
        HighestDaysArrear: Integer;
        IsYourAccount: Boolean;
        LastPaymentAmount: Code[30];
        LastPaymentDate: Code[20];
        LoadedAt: Code[20];
        OriginalAmount: Code[30];
        OverdueBalance: Code[30];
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
        CRBDetails: Record "CRB Member Details";





    // procedure Test()
    // var
    //     URL: Label 'http://127.0.0.1:8000/api/books/2';
    //     Response: Text;
    // begin
    //     if HttpClient.get(URL, HttpResponseMessage) then begin
    //         HttpResponseMessage.Content.ReadAs(Response);
    //         Message(Response);
    //     end;
    // end;


    /*procedure GetAuthorizedToken() BearerToken: Text
    var
        //URL: Label 'https://api.metropol.co.ke:5558/api/v1/datasubmission/authenticate?grant_type=client_credentials';
        URL: Label 'https://api.metropol.co.ke:5558/api/v1/datasubmission/authenticate?grant_type=client_credentials';  // Changed port to 5558
        Response: Text;
        Values: Text;
        BasicAuth: Text;

    begin
        HttpHeaders.Clear();

        HttpContent.Clear();
        //BasicAuth := AddHttpBasicAuthHeader('sfwQGtwlqhPmHmSOkfeUWqgEWpsVHkdUZXUsRDwjUUxrKvnZriUkPzGDCQfD', 'qiCDlrZzgzHjsFkktfgzfFLdscWmAE');
        BasicAuth := AddHttpBasicAuthHeader('YYORn9uOYgYEFYwJdU2exnAY767sMDeQ', '5C35781HHdayapVG');  // Updated keys by Kife
        HttpRequestMessage.SetRequestUri(URL);
        HttpRequestMessage.Method('POST');
        HttpClient.DefaultRequestHeaders().Remove('Authorization');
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
    end;*/

    //Kife 09/03/2025
    procedure GetAuthorizedToken() BearerToken: Text
    var
        TestURL: Label 'https://api.metropol.co.ke:5558/api/v1/datasubmission/authenticate?grant_type=client_credentials'; // Fixed to use test port 5558
        Response: Text;
        BasicAuth: Text;
        HttpClient: HttpClient;
        HttpRequestMessage: HttpRequestMessage;
        HttpResponseMessage: HttpResponseMessage;
        HttpHeaders: HttpHeaders;
        HttpContent: HttpContent;
        JsonObject: JsonObject;
        JSonTokenValue: JsonToken;
        TokenValue: Text;
    begin
        // Clear any previous state
        Clear(HttpClient);
        Clear(HttpRequestMessage);
        Clear(HttpResponseMessage);
        Clear(HttpHeaders);
        Clear(HttpContent);

        // Use test credentials
        BasicAuth := AddHttpBasicAuthHeader('YYORn9uOYgYEFYwJdU2exnAY767sMDeQ', '5C35781HHdayapVG');

        HttpRequestMessage.SetRequestUri(TestURL);
        HttpRequestMessage.Method('POST');

        // Set headers
        HttpRequestMessage.GetHeaders(HttpHeaders);
        HttpHeaders.Add('Authorization', BasicAuth);

        HttpContent.WriteFrom(payload());
        HttpContent.GetHeaders(HttpHeaders);
        HttpHeaders.Remove('Content-Type');
        HttpHeaders.Add('Content-Type', 'application/json');

        HttpRequestMessage.Content(HttpContent);

        // Send with enhanced error handling
        if HttpClient.Send(HttpRequestMessage, HttpResponseMessage) then begin
            HttpResponseMessage.Content.ReadAs(Response);
            if HttpResponseMessage.IsSuccessStatusCode then begin
                JsonObject.ReadFrom(Response);

                if not JsonObject.Get('access_token', JSonTokenValue) then begin
                    Error('Authentication response missing access_token. Response: %1', Response);
                end;

                TokenValue := GetJSONTextField(JsonObject, 'access_token');
                Exit(TokenValue);
            end else begin
                Error('Authentication failed with status %1: %2', HttpResponseMessage.HttpStatusCode, Response);
            end;
        end else begin
            Error('Authentication request failed to send to: %1. Check network and endpoint availability.', TestURL);
        end;
    end;

    procedure GetJSONTextField(O: JsonObject; MemberTxt: Text): Text
    var
        Result: JsonToken;
    begin
        if O.Get(MemberTxt, Result) then
            exit(Result.AsValue().AsText());
    end;

    procedure GetBearer(AccessToken: Text) Response: Text
    begin
        Response := StrSubstNo('Bearer %1', AccessToken);
        exit(Response);
    end;

    /*procedure SubmitData(Loan: Record Loans; MemberNo: Text[100]; Monthly: Boolean) Response: Text;
    var
        //RootURL: label 'https://api.metropol.co.ke:5558/api/v1';
        RootURL: label 'https://api.metropol.co.ke:5558/api/v1';
        Mbr: Record Members;
        MbrName: Text[50];
        ApiUrl: text;
        SubmissionType: Option D,M;
    begin
        ApiUrl := RootURL + '/datasubmission/submit/data';
        HttpHeaders2.Clear();

        HttpContent2.Clear();

        HttpRequestMessage2.SetRequestUri(ApiUrl);
        HttpRequestMessage2.Method('POST');
        HttpClient2.DefaultRequestHeaders().Remove('Authorization');
        HttpClient2.DefaultRequestHeaders().Add('Authorization', GetBearer(GetAuthorizedToken));
        HttpRequestMessage2.GetHeaders(HttpHeaders2);
        IF Monthly THEN BEGIN
            HttpContent2.WriteFrom(IndividualMonthlyConsumer(Loan, RootURL + '/datasubmission/upload/requests'));
        END ELSE BEGIN
            HttpContent2.WriteFrom(DailyPayment(Loan, RootURL + '/datasubmission/upload/requests'));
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
                    Error('Missing "api_code_description" in response JSON.');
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
                    CRBSubmittedInformation.INSERT(true);
                    Message(TokenValue2);
                END;

            end else
                Error('HTTP error: %1 - %2', HttpResponseMessage2.HttpStatusCode, Response);

        end else
            Error('HTTP request failed to send.');
    end;*/

    //Kife 09/3/2025
    /*procedure SubmitData(Loan: Record Loans; MemberNo: Text[100]; Monthly: Boolean) Response: Text;
    var
        TestURL: label 'https://api.metropol.co.ke:5558/api/v1'; // Fixed to use test port 5558
        Mbr: Record Members;
        MbrName: Text[50];
        ApiUrl: text;
        SubmissionType: Option D,M;
        HttpClient: HttpClient;
        HttpRequestMessage: HttpRequestMessage;
        HttpResponseMessage: HttpResponseMessage;
        HttpHeaders: HttpHeaders;
        HttpContent: HttpContent;
        JsonObject: JsonObject;
        JSonTokenValue: JsonToken;
        TokenValue: Text;
    begin
        ApiUrl := TestURL + '/datasubmission/submit/data';

        // Clear any previous state
        Clear(HttpClient);
        Clear(HttpRequestMessage);
        Clear(HttpResponseMessage);
        Clear(HttpHeaders);
        Clear(HttpContent);

        HttpRequestMessage.SetRequestUri(ApiUrl);
        HttpRequestMessage.Method('POST');

        // Set authorization header
        HttpRequestMessage.GetHeaders(HttpHeaders);
        HttpHeaders.Add('Authorization', GetBearer(GetAuthorizedToken()));

        // Prepare content with correct callback URL
        IF Monthly THEN BEGIN
            HttpContent.WriteFrom(IndividualMonthlyConsumer(Loan, TestURL + '/datasubmission/upload/requests'));
            SubmissionType := SubmissionType::M;
        END ELSE BEGIN
            HttpContent.WriteFrom(DailyPayment(Loan, TestURL + '/datasubmission/upload/requests'));
            SubmissionType := SubmissionType::D;
        END;

        // Set content headers
        HttpContent.GetHeaders(HttpHeaders);
        HttpHeaders.Remove('Content-Type');
        HttpHeaders.Add('Content-Type', 'application/json');

        HttpRequestMessage.Content(HttpContent);

        // Send request with enhanced error handling
        if HttpClient.Send(HttpRequestMessage, HttpResponseMessage) then begin
            HttpResponseMessage.Content.ReadAs(Response);
            if HttpResponseMessage.IsSuccessStatusCode then begin
                JsonObject.ReadFrom(Response);

                if not JsonObject.Get('api_code_description', JSonTokenValue) then begin
                    Error('Missing "api_code_description" in response JSON: %1', Response);
                end;

                TokenValue := GetJSONTextField(JsonObject, 'api_code_description');

                IF NOT CRBSubmittedInformation.GET(FORMAT(GetJSONTextField(JsonObject, 'trx_id'))) THEN BEGIN
                    if Mbr.Get(MemberNo) then MbrName := Mbr.Name;

                    CRBSubmittedInformation.INIT;
                    CRBSubmittedInformation.Trx_id := FORMAT(GetJSONTextField(JsonObject, 'trx_id'));
                    CRBSubmittedInformation.Description := FORMAT(GetJSONTextField(JsonObject, 'api_code_description'));
                    CRBSubmittedInformation.Api_code := FORMAT(GetJSONTextField(JsonObject, 'api_code'));
                    CRBSubmittedInformation.Has_Error := FALSE;
                    CRBSubmittedInformation.Success := TRUE;
                    CRBSubmittedInformation."Member No." := MemberNo;
                    CRBSubmittedInformation."Member Name" := MbrName;
                    CRBSubmittedInformation.SubmissionType := SubmissionType;
                    CRBSubmittedInformation.INSERT(true);
                    Message(TokenValue);
                END;
            end else begin
                Error('HTTP error %1: %2', HttpResponseMessage.HttpStatusCode, Response);
            end;
        end else begin
            Error('HTTP request failed. Check: 1) Network connectivity 2) API endpoint: %1 3) Firewall settings 4) SSL/TLS configuration', ApiUrl);
        end;
    end;*/

    // Modify your EXISTING SubmitData procedure to add JSON logging:

    procedure SubmitData(Loan: Record Loans; MemberNo: Text[100]; Monthly: Boolean) Response: Text;
    var
        TestURL: label 'https://api.metropol.co.ke:5558/api/v1';
        Mbr: Record Members;
        MbrName: Text[50];
        ApiUrl: text;
        SubmissionType: Option D,M;
        HttpClient: HttpClient;
        HttpRequestMessage: HttpRequestMessage;
        HttpResponseMessage: HttpResponseMessage;
        HttpHeaders: HttpHeaders;
        HttpContent: HttpContent;
        JsonObject: JsonObject;
        JSonTokenValue: JsonToken;
        TokenValue: Text;
        RequestPayload: Text; // ADD THIS LINE
        CRBJSONStorage: Record "CRB JSON Data Storage"; // ADD THIS LINE
    begin
        ApiUrl := TestURL + '/datasubmission/submit/data';

        // Clear any previous state
        Clear(HttpClient);
        Clear(HttpRequestMessage);
        Clear(HttpResponseMessage);
        Clear(HttpHeaders);
        Clear(HttpContent);

        HttpRequestMessage.SetRequestUri(ApiUrl);
        HttpRequestMessage.Method('POST');

        // Set authorization header
        HttpRequestMessage.GetHeaders(HttpHeaders);
        HttpHeaders.Add('Authorization', GetBearer(GetAuthorizedToken()));

        // Prepare content with correct callback URL
        IF Monthly THEN BEGIN
            RequestPayload := IndividualMonthlyConsumer(Loan, TestURL + '/datasubmission/upload/requests'); // CHANGE THIS LINE
            SubmissionType := SubmissionType::M;
        END ELSE BEGIN
            RequestPayload := DailyPayment(Loan, TestURL + '/datasubmission/upload/requests'); // CHANGE THIS LINE
            SubmissionType := SubmissionType::D;
        END;

        // === ADD THIS BLOCK TO CAPTURE JSON DATA ===
        CRBJSONStorage.Init();
        CRBJSONStorage."Loan No." := Loan."Loan No.";
        CRBJSONStorage."Member No." := MemberNo;
        if Mbr.Get(MemberNo) then CRBJSONStorage."Member Name" := Mbr.Name;
        if Monthly then
            CRBJSONStorage."Operation Type" := CRBJSONStorage."Operation Type"::"Monthly Submission"
        else
            CRBJSONStorage."Operation Type" := CRBJSONStorage."Operation Type"::"Daily Submission";
        CRBJSONStorage."Submission Date" := Today;
        CRBJSONStorage."Submission Time" := Time;
        CRBJSONStorage."Outstanding Balance" := Loan."Outstanding Balance";
        CRBJSONStorage."Created By" := UserId;
        CRBJSONStorage."Created Date Time" := CurrentDateTime;
        CRBJSONStorage.SetRequestJSON(RequestPayload); // Store the request JSON
        CRBJSONStorage.Insert(true);
        // === END OF JSON CAPTURE BLOCK ===

        // Set content headers
        HttpContent.WriteFrom(RequestPayload); // CHANGE THIS LINE
        HttpContent.GetHeaders(HttpHeaders);
        HttpHeaders.Remove('Content-Type');
        HttpHeaders.Add('Content-Type', 'application/json');

        HttpRequestMessage.Content(HttpContent);

        // Send request with enhanced error handling
        if HttpClient.Send(HttpRequestMessage, HttpResponseMessage) then begin
            HttpResponseMessage.Content.ReadAs(Response);

            // === ADD THIS LINE TO CAPTURE RESPONSE ===
            CRBJSONStorage.SetResponseJSON(Response);
            CRBJSONStorage."HTTP Status Code" := HttpResponseMessage.HttpStatusCode;
            // === END RESPONSE CAPTURE ===

            if HttpResponseMessage.IsSuccessStatusCode then begin
                JsonObject.ReadFrom(Response);

                if not JsonObject.Get('api_code_description', JSonTokenValue) then begin
                    // === ADD ERROR LOGGING ===
                    CRBJSONStorage."Success" := false;
                    CRBJSONStorage."Error Message" := 'Missing api_code_description';
                    CRBJSONStorage.Modify();
                    // === END ERROR LOGGING ===
                    Error('Missing "api_code_description" in response JSON: %1', Response);
                end;

                TokenValue := GetJSONTextField(JsonObject, 'api_code_description');

                // === ADD SUCCESS LOGGING ===
                CRBJSONStorage."Success" := true;
                CRBJSONStorage."Transaction ID" := CopyStr(GetJSONTextField(JsonObject, 'trx_id'), 1, 100);
                CRBJSONStorage.Modify();
                // === END SUCCESS LOGGING ===

                IF NOT CRBSubmittedInformation.GET(FORMAT(GetJSONTextField(JsonObject, 'trx_id'))) THEN BEGIN
                    if Mbr.Get(MemberNo) then MbrName := Mbr.Name;

                    CRBSubmittedInformation.INIT;
                    CRBSubmittedInformation.Trx_id := FORMAT(GetJSONTextField(JsonObject, 'trx_id'));
                    CRBSubmittedInformation.Description := FORMAT(GetJSONTextField(JsonObject, 'api_code_description'));
                    CRBSubmittedInformation.Api_code := FORMAT(GetJSONTextField(JsonObject, 'api_code'));
                    CRBSubmittedInformation.Has_Error := FALSE;
                    CRBSubmittedInformation.Success := TRUE;
                    CRBSubmittedInformation."Member No." := MemberNo;
                    CRBSubmittedInformation."Member Name" := MbrName;
                    CRBSubmittedInformation.SubmissionType := SubmissionType;
                    CRBSubmittedInformation.INSERT(true);
                    Message(TokenValue);
                END;
            end else begin
                // === ADD ERROR LOGGING ===
                CRBJSONStorage."Success" := false;
                CRBJSONStorage."Error Message" := CopyStr(Response, 1, 250);
                CRBJSONStorage.Modify();
                // === END ERROR LOGGING ===
                Error('HTTP error %1: %2', HttpResponseMessage.HttpStatusCode, Response);
            end;
        end else begin
            // === ADD ERROR LOGGING ===
            CRBJSONStorage."Success" := false;
            CRBJSONStorage."Error Message" := 'HTTP request failed';
            CRBJSONStorage.Modify();
            // === END ERROR LOGGING ===
            Error('HTTP request failed. Check: 1) Network connectivity 2) API endpoint: %1 3) Firewall settings 4) SSL/TLS configuration', ApiUrl);
        end;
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

    /*procedure GetSubmittedFiles(Txr_id: Text[100]) Response: Text;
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
    end;*/

    // Updated procedure By Kife 03/09/2025
    procedure GetSubmittedFiles(Txr_id: Text[100]) Response: Text;
    var
        ApiUrlGetFiles: Text;
        CRBInfo: Record "CRB Submitted Information";
    begin
        ApiUrlGetFiles := 'https://api.metropol.co.ke:5558/api/v1/datasubmission/upload/requests'; // Fixed port
        HttpRequestMessageSubmittedFiles.SetRequestUri(ApiUrlGetFiles);
        HttpRequestMessageSubmittedFiles.Method('GET');
        HttpClientSubmittedFiles.DefaultRequestHeaders().Add('Authorization', GetBearer(GetAuthorizedToken));
        HttpRequestMessageSubmittedFiles.GetHeaders(HttpHeadersSubmittedFiles);

        if CRBInfo.Get(Txr_id) then
            HttpContentSubmittedFiles.WriteFrom(GetFilesRequest(Txr_id, Format(CRBInfo.SubmissionType), '', ''));

        HttpContentSubmittedFiles.GetHeaders(HttpHeadersSubmittedFiles);
        HttpHeadersSubmittedFiles.Remove('Content-Type');
        HttpHeadersSubmittedFiles.Add('Content-Type', 'application/json');

        HttpContentSubmittedFiles.GetHeaders(HttpHeadersSubmittedFiles);
        HttpRequestMessageSubmittedFiles.Content(HttpContentSubmittedFiles);

        if HttpClientSubmittedFiles.Send(HttpRequestMessageSubmittedFiles, HttpResponseMessageSubmittedFiles) then begin
            HttpResponseMessageSubmittedFiles.Content.ReadAs(Response);
            if HttpResponseMessageSubmittedFiles.IsSuccessStatusCode then begin
                JsonObjectSubmittedFiles.ReadFrom(Response);
                if not JsonObjectSubmittedFiles.Get('api_code_description', JSonTokenValueSubmittedFiles) then begin
                    Error('Error reading api_code_description from response: %1', Response);
                end;
                //Message(GetJSONTextField(JsonObjectSubmittedFiles, 'api_code_description'));
            end else
                Error('Error %1: %2', HttpResponseMessageSubmittedFiles.HttpStatusCode, Response);
        end else
            Error('Request failed to send to: %1', ApiUrlGetFiles);
    end;


    /*procedure ValidationStatus(Txr_id: Text[100]) Response: Text;
    var
        ApiUrlGetFiles: Text;
    begin
        ApiUrlGetFiles := 'https://api.metropol.co.ke:5558/api/v1/datasubmission/upload/file?request_code=' + Txr_id;

        HttpRequestMessageSubmittedFiles.SetRequestUri(ApiUrlGetFiles);
        HttpRequestMessageSubmittedFiles.Method('GET');
        HttpClientSubmittedFiles.DefaultRequestHeaders().Remove('Authorization');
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
    end;*/

    // Update procedure by Kife 03/09/2025
    // This is the CONFIRMATION endpoint - call this to check if submission was processed
    // Fixed ValidationStatus procedure
    procedure ValidationStatus(Txr_id: Text[100]) Response: Text;
    var
        ApiUrl: Text;
        HttpClient: HttpClient;
        HttpRequestMessage: HttpRequestMessage;
        HttpResponseMessage: HttpResponseMessage;
        JsonObject: JsonObject;
    begin
        ApiUrl := 'https://api.metropol.co.ke:5558/api/v1/datasubmission/upload/file?request_code=' + Txr_id;

        // Clear any previous state
        Clear(HttpClient);
        Clear(HttpRequestMessage);
        Clear(HttpResponseMessage);

        HttpRequestMessage.SetRequestUri(ApiUrl);
        HttpRequestMessage.Method('GET');

        // Set authorization header only
        HttpRequestMessage.GetHeaders(HttpHeaders);
        HttpHeaders.Add('Authorization', GetBearer(GetAuthorizedToken()));
        HttpHeaders.Add('Accept', 'application/json');

        if HttpClient.Send(HttpRequestMessage, HttpResponseMessage) then begin
            HttpResponseMessage.Content.ReadAs(Response);
            if HttpResponseMessage.IsSuccessStatusCode then begin
                JsonObject.ReadFrom(Response);
                if not JsonObject.Get('api_code_description', JSonTokenValue) then begin
                    Error('Missing "api_code_description" in response JSON: %1', Response);
                end;
            end else begin
                Error('HTTP error %1: %2', HttpResponseMessage.HttpStatusCode, Response);
            end;
        end else begin
            Error('Request failed to send to: %1', ApiUrl);
        end;
    end;

    //Get Reference Code
    /*procedure GetReferenceCode(Txr_id: Text[100])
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
    //End*/

    //Kife 03/09/2025
    procedure GetReferenceCode(Txr_id: Text[100]) ReferenceCode: Text
    var
        ApiUrl: Text;
        HttpClient: HttpClient;
        HttpRequestMessage: HttpRequestMessage;
        HttpResponseMessage: HttpResponseMessage;
        Response: Text;
        JsonObject: JsonObject;
        DataToken: JsonToken;
        HttpHeaders: HttpHeaders;
        DataArray: JsonArray;
        FirstItem: JsonObject;
    begin
        ApiUrl := 'https://api.metropol.co.ke:5558/api/v1/datasubmission/upload/file?request_code=' + Txr_id;

        // Clear any previous state and set up new request
        Clear(HttpClient);
        Clear(HttpRequestMessage);
        Clear(HttpResponseMessage);

        HttpRequestMessage.SetRequestUri(ApiUrl);
        HttpRequestMessage.Method('GET');

        // Set authorization header only (no content for GET requests)
        HttpRequestMessage.GetHeaders(HttpHeaders);
        HttpHeaders.Add('Authorization', GetBearer(GetAuthorizedToken()));
        HttpHeaders.Add('Accept', 'application/json');

        if HttpClient.Send(HttpRequestMessage, HttpResponseMessage) then begin
            HttpResponseMessage.Content.ReadAs(Response);
            if HttpResponseMessage.IsSuccessStatusCode then begin
                JsonObject.ReadFrom(Response);

                // Extract reference code using SelectToken (simplest approach)
                if JsonObject.SelectToken('data[0].reference_code', DataToken) then begin
                    ReferenceCode := DataToken.AsValue().AsText();
                end else begin
                    // If SelectToken fails, try manual navigation
                    if JsonObject.Get('data', DataToken) and DataToken.IsArray() then begin
                        DataArray := DataToken.AsArray();
                        if DataArray.Get(0, DataToken) then begin
                            FirstItem := DataToken.AsObject();
                            if FirstItem.Get('reference_code', DataToken) then
                                ReferenceCode := DataToken.AsValue().AsText();
                        end;
                    end;
                end;

            end else begin
                Error('HTTP error %1: %2', HttpResponseMessage.HttpStatusCode, Response);
            end;
        end else begin
            Error('Request failed to send to: %1. Check network connectivity and firewall settings.', ApiUrl);
        end;

        exit(ReferenceCode);
    end;

    procedure readNestedJSONWithRefCode(Response: Text; TransactionId: Text)
    var
        JsonObject: JsonObject;
        DataToken: JsonToken;
        DataArray: JsonArray;
        FirstItem: JsonObject;
        ReferenceCode: Text;
        CRBSubmittedInfo: Record "CRB Submitted Information"; // Adjust to your table name
    begin
        JsonObject.ReadFrom(Response);

        // Extract the data array
        if JsonObject.Get('data', DataToken) then begin
            DataArray := DataToken.AsArray();

            // Get the first item in the data array
            if DataArray.Get(0, DataToken) then begin
                FirstItem := DataToken.AsObject();

                // Extract the reference_code field
                if FirstItem.Get('reference_code', DataToken) then begin
                    ReferenceCode := DataToken.AsValue().AsText();
                    Message('Reference Code: %1', ReferenceCode);

                    // Store it in your table (uncomment and adjust to your table structure)
                    /*
                    if CRBSubmittedInfo.Get(TransactionId) then begin
                        CRBSubmittedInfo.ReferenceCode := ReferenceCode;
                        CRBSubmittedInfo.Modify();
                    end else begin
                        CRBSubmittedInfo.Init();
                        CRBSubmittedInfo.TransactionID := TransactionId;
                        CRBSubmittedInfo.ReferenceCode := ReferenceCode;
                        CRBSubmittedInfo.Insert();
                    end;
                    */
                end else begin
                    Message('Reference code not found in response');
                end;
            end else begin
                Message('No data items found in response');
            end;
        end else begin
            Message('No data array found in response');
        end;
    end;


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
                    ReferenceCodes."Time Generated" := TIME();
                    ReferenceCodes.Insert();
                end;
            end;
        end;
        Message('Reference Code Generated Successfully!');
    end;

    /*procedure GetErrorList(Ref_code: Text[100]) RepsonseStatus: Text;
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
                Message(RepsonseStatus);
                JsonObjectSubmittedFiles2.WriteTo(RepsonseStatus);
                Message(RepsonseStatus);
            end else
                Error('Error %1', Response)

        end else
            Error('Nothing Found');
    end;*/

    //Kife 03/09/2025
    // Fixed GetErrorList procedure
    procedure GetErrorList(Ref_code: Text[100]) ResponseStatus: Text;
    var
        ApiUrl: Text;
        HttpClient: HttpClient;
        HttpRequestMessage: HttpRequestMessage;
        HttpResponseMessage: HttpResponseMessage;
        Response: Text;
    begin
        ApiUrl := 'https://api.metropol.co.ke:5558/api/v1/datasubmission/error/geterrorlist?reference_code=' + Ref_code;

        // Clear any previous state
        Clear(HttpClient);
        Clear(HttpRequestMessage);
        Clear(HttpResponseMessage);

        HttpRequestMessage.SetRequestUri(ApiUrl);
        HttpRequestMessage.Method('GET');

        // Set authorization header only
        HttpRequestMessage.GetHeaders(HttpHeaders);
        HttpHeaders.Add('Authorization', GetBearer(GetAuthorizedToken()));
        HttpHeaders.Add('Accept', 'application/json');

        if HttpClient.Send(HttpRequestMessage, HttpResponseMessage) then begin
            HttpResponseMessage.Content.ReadAs(Response);
            if HttpResponseMessage.IsSuccessStatusCode then begin
                ResponseStatus := Response;
            end else begin
                Error('HTTP error %1: %2', HttpResponseMessage.HttpStatusCode, Response);
            end;
        end else begin
            Error('Request failed to send to: %1', ApiUrl);
        end;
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

    procedure IndividualMonthlyConsumer(Loan: Record Loans; CallbackURL: Text) Response: Text
    var
        RequestBody: Text;
        RequestBody2: Text;
        RequestBody3: Text;
        RequestBody4: Text;
        RequestBody5: Text;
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
        JObject: JsonObject;  // Add this
        JArray: JsonArray;    // Add this
        DataObject: JsonObject; // Add this
    begin
        WITH Members DO BEGIN
            Members.RESET;
            Members.SETRANGE("No.", Loan."Member No.");
            IF Members.FIND('-') THEN BEGIN

                // New implementation using JObject
                JObject.Add('data_ref', 'CE');
                JObject.Add('institution_ref', 'B');
                JObject.Add('is_final_submission', 'true');
                JObject.Add('submission_date', DELCHR(FORMAT(TODAY, 0, 9), '=', '-'));
                JObject.Add('submission_type', 'M');
                JObject.Add('template_version', '4');
                JObject.Add('callback_url', CallbackURL);

                // Create data array
                JArray.Add(CreateDataObject(Loan, Members));  // First object
                //JArray.Add(CreateDataObject(Loan, Members));  // Second object
                JObject.Add('data', JArray);

                // Convert to string
                JObject.WriteTo(Response);
                Message(Response);
                exit(Response);
                EXIT(Response);
            END;
        END;
    end;
    // Helper function to create the data object
    /*local procedure CreateDataObject(Loan: Record Loans; Members: Record Members) DataObject: JsonObject
    var
        CompanyInfo: Record "Company Information";
        LoanRepayment: Record "Loan Repayment Schedule";
        InstallmentArrears: Integer;
        DaysArrears: Integer;
        InArrears: Boolean;
        IncomeAmount: Decimal;
        LoansReporting: Codeunit LoansReporting;
        ArrearsAmount: Decimal;
    begin
        CompanyInfo.Get();
        Loan.CalcFields("Outstanding Balance", "Outstanding Interest");
        // Calculate Arrears
        ArrearsAmount := LoansReporting.GetAmountInArrears(Loan."Loan No.", WorkDate());
        DaysArrears := LoansReporting.GetDaysDefaulted(Loan."Loan No.", WorkDate());
        InstallmentArrears := LoansReporting.GetMonthsDefaulted(Loan."Loan No.", WorkDate());
        if ArrearsAmount <= 0 then DaysArrears := 0;
        if ArrearsAmount <= 0 then InstallmentArrears := 0;
        if ((ArrearsAmount > 0) and (InstallmentArrears <= 0)) then InstallmentArrears := 1;
        InArrears := (DaysArrears > 0);
        // Calculate Installments and Arrears

        // Calculate Income Amount
        IncomeAmount := Loan.Repayment + ((Loan."Approved Amount" * (Loan.Interest / 100)) / 12);


        //go through documentation while specifying columns one after another
        DataObject.Add('surname', Members."Last Name");
        DataObject.Add('forename1', Members."First Name");
        DataObject.Add('forename2', Members."Second Name");
        DataObject.Add('dob', DelChr(Format(Members."Date of Birth", 0, 9), '=', '-')); //check date format specifications
        DataObject.Add('account_number', Loan."Loan No.");//check whether disbursement account no fits better here
        if Members.Gender = Members.Gender::Male then
            DataObject.Add('gender', 'M')
        else
            DataObject.Add('gender', 'F');

        DataObject.Add('nationality', Members.Nationality);
        DataObject.Add('primary_id_doc_type', '001');
        DataObject.Add('primary_id_doc_no', Members."ID No.");
        DataObject.Add('location_country', Members.Nationality);
        DataObject.Add('industry_type', '010');
        DataObject.Add('income_amount', DelChr(Format(Round(IncomeAmount * 100, 1, '='), 0, '<Precision,0:0><Standard Format,0>'), '=', ','));
        DataObject.Add('lenders_registered_name', CompanyInfo.Name);
        DataObject.Add('lenders_trading_name', CompanyInfo.Name);
        DataObject.Add('lenders_branch_name', CompanyInfo.Name);
        DataObject.Add('lenders_branch_code', 'N029');
        if Members."Group Account" then
            DataObject.Add('account_indicator', 'J')
        else
            DataObject.Add('account_indicator', 'S');

        //ADD ACCOUNT PRODUCT TYPE HERE. NOT ADDED SO THAT IT CAN BE CONSIDERED WITH ALL IT'S CASCADED CONDITIONS
        if Loan."Mobile Loan" then
            DataObject.Add('account_product_type', 'I')
        else
            DataObject.Add('account_product_type', 'H');

        DataObject.Add('date_account_opened', DelChr(Format(Members."Registration Date", 0, 9), '=', '-'));//CHECK DATE FORMAT CONSTRAINTS
        if InArrears then
            DataObject.Add('installment_due_date', DelChr(Format(Workdate() - DaysArrears, 0, 9), '=', '-'))//CHECK DATE FORMAT CONSTRAINTS
        else
            DataObject.Add('installment_due_date', DelChr(Format(Loan."Expected Date of Completion", 0, 9), '=', '-'));//CHECK DATE FORMAT CONSTRAINTS
        DataObject.Add('original_amount', DelChr(Format(Round(Loan."Approved Amount" * 100, 1, '='), 0, '<Precision,0:0><Standard Format,0>'), '=', ','));//CHECK AMOUNT FORMAT CONSTRAINTS
        DataObject.Add('currency_facility', 'KES');//
        DataObject.Add('current_balance_kes', DelChr(Format(Round(Loan."Outstanding Balance" * 100, 1, '=')), '=', ',')); //CHECK AMOUNT CONSTRAINTS
        DataObject.Add('current_balance', DelChr(Format(Round(Loan."Outstanding Balance" * 100, 1, '=')), '=', ',')); //CHECK AMOUNT CONSTRAINTS
        //CHECK ARREARS FORMULAE
        DataObject.Add('overdue_balance', DelChr(Format(ArrearsAmount), '=', ','));
        if InArrears then
            DataObject.Add('overdue_date', DelChr(Format(Workdate() - DaysArrears, 0, 9), '=', '-'));
        //else
        //    DataObject.Add('overdue_date', DelChr(Format(WorkDate(), 0, 9), '=', '-'));
        DataObject.Add('days_arrears', Format(DaysArrears, 0, '<Integer>'));
        DataObject.Add('installment_arrears', DelChr(Format(InstallmentArrears, 0, '<Integer>'), '=', ','));
        CASE DaysArrears of
            0:
                DataObject.Add('prudential_risk_classification', 'A');
            1 .. 30:
                DataObject.Add('prudential_risk_classification', 'B');
            31 .. 60:
                DataObject.Add('prudential_risk_classification', 'C');
            61 .. 90:
                DataObject.Add('prudential_risk_classification', 'D');
            else
                DataObject.Add('prudential_risk_classification', 'E');
        END;

        //confirm whether to use loan status or member status
        DataObject.Add('account_status', GetAccountStatus(Members.Status));
        DataObject.Add('account_status_date', DelChr(Format(Today, 0, 9), '=', '-'));
        DataObject.Add('repayment_period', Loan.Installments);
        //if account status is M THE FOLLOWING MUST BE SPECIFIED
        if GetAccountStatus(Members.Status) = 'M' then begin
            DataObject.Add('deferred_payment_amount', '');
            DataObject.Add('deferred_payment_date', '');
        end;
        //payment frequency needs to be here depending on product type
        //IF PRODUCT TYPE IS A SKIP ELSE MUST BE SPECIFIED
        case Loan."Repayment Frequency" of
            Loan."Repayment Frequency"::Weekly:
                DataObject.Add('payment_frequency', 'W');
            Loan."Repayment Frequency"::Monthly:
                DataObject.Add('payment_frequency', 'M');
            Loan."Repayment Frequency"::Quarterly:
                DataObject.Add('payment_frequency', 'Q');
            Loan."Repayment Frequency"::Yearly:
                DataObject.Add('payment_frequency', 'Y');
            Loan."Repayment Frequency"::Daily:
                DataObject.Add('payment_frequency', 'D');
        end;

        DataObject.Add('disbursement_date', DelChr(Format(Loan."Disbursement Date", 0, 9), '=', '-'));
        //next installment amount to be here depending on product type
        //IF A,B OR G SKIP THIS
        //possibly use balance if less than repayment
        //ACCORDING TO DENIS JSON REMOVE THIS
        //DataObject.Add('next_installment_amount', Format(Loan.Repayment, 0, '<Precision,2:2><Standard Format,0>'));
        //date of last payment to be here depending on product type and next row (last payment) specified
        //IF G SKIP THIS
        //IF AMOUNT NOT ZERO IN NEXT COLUMN THIS MUST BE SPECIFIED
        // DataObject.Add('latest_payment_date', DelChr(Format(Loan."Last Contribution and Date", 0, 9), '=', '-'));

        //last payment amount to be here depending on product type
        DataObject.Add('latest_payment_amount', 0);

        DataObject.Add('security_type', 'U');
        //group id to be specified here based off product type

        //END OF FOLLOWING SPECIFICATION DOCUMENT
        //Fields in example JSON
        // Personal/Contact Information
        DataObject.Add('consumer_email', Members."E-Mail");
        DataObject.Add('client_number', Members."No.");
        DataObject.Add('forename3', '');
        DataObject.Add('home_telephone_number', '');
        DataObject.Add('work_telephone_number', '');
        DataObject.Add('marital_status', '');
        DataObject.Add('mobile_telephone_number', DelChr(Members."Mobile Phone No", '=', '+'));

        // Address/Location Information
        DataObject.Add('physical_address1', '');
        DataObject.Add('physical_address2', '');
        DataObject.Add('plot_number', '');
        DataObject.Add('post_code', '');
        DataObject.Add('postal_address1', '');
        DataObject.Add('postal_address2', '');
        DataObject.Add('postal_location_country', '');
        DataObject.Add('postal_location_town', '');
        DataObject.Add('location_town', '');
        DataObject.Add('type_of_residency', '');

        // Identification/Documentation
        DataObject.Add('pin_number', '');
        DataObject.Add('secondary_id_doc_no', '');
        DataObject.Add('secondary_id_doc_type', '');
        DataObject.Add('other_id_doc_no', '');
        DataObject.Add('other_id_doc_type', '');
        DataObject.Add('passport_country_code', '');

        // Employment Information
        DataObject.Add('employer_name', '');
        DataObject.Add('employment_date', '');
        DataObject.Add('employment_type', '');
        DataObject.Add('trading_as', '');

        // Account Related
        DataObject.Add('deferred_payment_amount', '');
        DataObject.Add('deferred_payment_date', '');
        DataObject.Add('group_id', '');
        DataObject.Add('old_account_number', '');
        //MUST HAVE A VALUE
        DataObject.Add('installment_amount', DelChr(Format(Round(Loan.Repayment * 100, 1, '='), 0, '<Precision,0:0><Standard Format,0>'), '=', ','));//CHECK AMOUNT FORMAT CONSTRAINTS);
        DataObject.Add('account_closure_reason', '');


        exit(DataObject);
    end;*/

    // =============================================================================
    // COMPLETE FIXED CreateDataObject FUNCTION By Kife 11/09/2025:

    local procedure CreateDataObject(Loan: Record Loans; Members: Record Members) DataObject: JsonObject
    var
        CompanyInfo: Record "Company Information";
        LoanRepayment: Record "Loan Repayment Schedule";
        InstallmentArrears: Integer;
        DaysArrears: Integer;
        InArrears: Boolean;
        IncomeAmount: Decimal;
        LoansReporting: Codeunit LoansReporting;
        ArrearsAmount: Decimal;
    begin
        CompanyInfo.Get();
        Loan.CalcFields("Outstanding Balance", "Outstanding Interest");
        // Calculate Arrears
        ArrearsAmount := LoansReporting.GetAmountInArrears(Loan."Loan No.", WorkDate());
        DaysArrears := LoansReporting.GetDaysDefaulted(Loan."Loan No.", WorkDate());
        InstallmentArrears := LoansReporting.GetMonthsDefaulted(Loan."Loan No.", WorkDate());
        if ArrearsAmount <= 0 then DaysArrears := 0;
        if ArrearsAmount <= 0 then InstallmentArrears := 0;
        if ((ArrearsAmount > 0) and (InstallmentArrears <= 0)) then InstallmentArrears := 1;
        InArrears := (DaysArrears > 0);

        // Calculate Income Amount
        IncomeAmount := Loan.Repayment + ((Loan."Approved Amount" * (Loan.Interest / 100)) / 12);

        //go through documentation while specifying columns one after another
        DataObject.Add('surname', Members."Last Name");
        DataObject.Add('forename1', Members."First Name");
        DataObject.Add('forename2', Members."Second Name");
        DataObject.Add('dob', DelChr(Format(Members."Date of Birth", 0, 9), '=', '-'));
        DataObject.Add('account_number', Loan."Loan No.");
        if Members.Gender = Members.Gender::Male then
            DataObject.Add('gender', 'M')
        else
            DataObject.Add('gender', 'F');

        // FIXED: Use ISO country code
        DataObject.Add('nationality', 'KE');
        DataObject.Add('primary_id_doc_type', '001');
        DataObject.Add('primary_id_doc_no', Members."ID No.");
        // FIXED: Use ISO country code
        DataObject.Add('location_country', 'KE');
        DataObject.Add('industry_type', '010');
        DataObject.Add('income_amount', DelChr(Format(Round(IncomeAmount * 100, 1, '='), 0, '<Precision,0:0><Standard Format,0>'), '=', ','));
        DataObject.Add('lenders_registered_name', CompanyInfo.Name);
        DataObject.Add('lenders_trading_name', CompanyInfo.Name);
        DataObject.Add('lenders_branch_name', CompanyInfo.Name);
        // FIXED: Replace with your actual institution code
        DataObject.Add('lenders_branch_code', 'N087001'); // Replace with the actual code
        if Members."Group Account" then
            DataObject.Add('account_indicator', 'J')
        else
            DataObject.Add('account_indicator', 'S');

        if Loan."Mobile Loan" then
            DataObject.Add('account_product_type', 'I')
        else
            DataObject.Add('account_product_type', 'H');

        DataObject.Add('date_account_opened', DelChr(Format(Members."Registration Date", 0, 9), '=', '-'));
        if InArrears then
            DataObject.Add('installment_due_date', DelChr(Format(Workdate() - DaysArrears, 0, 9), '=', '-'))
        else
            DataObject.Add('installment_due_date', DelChr(Format(Loan."Expected Date of Completion", 0, 9), '=', '-'));
        DataObject.Add('original_amount', DelChr(Format(Round(Loan."Approved Amount" * 100, 1, '='), 0, '<Precision,0:0><Standard Format,0>'), '=', ','));
        DataObject.Add('currency_facility', 'KES');
        DataObject.Add('current_balance_kes', DelChr(Format(Round(Loan."Outstanding Balance" * 100, 1, '=')), '=', ','));
        DataObject.Add('current_balance', DelChr(Format(Round(Loan."Outstanding Balance" * 100, 1, '=')), '=', ','));

        // FIXED: Amount format in cents
        DataObject.Add('overdue_balance', DelChr(Format(Round(ArrearsAmount * 100, 1, '='), 0, '<Precision,0:0><Standard Format,0>'), '=', ','));
        if InArrears then
            DataObject.Add('overdue_date', DelChr(Format(Workdate() - DaysArrears, 0, 9), '=', '-'));

        DataObject.Add('days_arrears', Format(DaysArrears, 0, '<Integer>'));
        DataObject.Add('installment_arrears', DelChr(Format(InstallmentArrears, 0, '<Integer>'), '=', ','));

        // FIXED: Correct risk classification ranges
        CASE DaysArrears of
            0:
                DataObject.Add('prudential_risk_classification', 'A');
            1 .. 90:
                DataObject.Add('prudential_risk_classification', 'B');
            91 .. 180:
                DataObject.Add('prudential_risk_classification', 'C');
            181 .. 365:
                DataObject.Add('prudential_risk_classification', 'D');
            else
                DataObject.Add('prudential_risk_classification', 'E');
        END;

        DataObject.Add('account_status', GetAccountStatus(Members.Status));
        DataObject.Add('account_status_date', DelChr(Format(Today, 0, 9), '=', '-'));
        DataObject.Add('repayment_period', Loan.Installments);

        if GetAccountStatus(Members.Status) = 'M' then begin
            DataObject.Add('deferred_payment_amount', '');
            DataObject.Add('deferred_payment_date', '');
        end;

        case Loan."Repayment Frequency" of
            Loan."Repayment Frequency"::Weekly:
                DataObject.Add('payment_frequency', 'W');
            Loan."Repayment Frequency"::Monthly:
                DataObject.Add('payment_frequency', 'M');
            Loan."Repayment Frequency"::Quarterly:
                DataObject.Add('payment_frequency', 'Q');
            Loan."Repayment Frequency"::Yearly:
                DataObject.Add('payment_frequency', 'Y');
            Loan."Repayment Frequency"::Daily:
                DataObject.Add('payment_frequency', 'D');
        end;

        DataObject.Add('disbursement_date', DelChr(Format(Loan."Disbursement Date", 0, 9), '=', '-'));
        DataObject.Add('latest_payment_amount', 0);
        DataObject.Add('security_type', 'U');

        // Personal/Contact Information
        DataObject.Add('consumer_email', Members."E-Mail");
        DataObject.Add('client_number', Members."No.");
        DataObject.Add('forename3', '');
        DataObject.Add('home_telephone_number', '');
        DataObject.Add('work_telephone_number', '');
        DataObject.Add('marital_status', '');
        DataObject.Add('mobile_telephone_number', DelChr(Members."Mobile Phone No", '=', '+'));

        // Address/Location Information
        DataObject.Add('physical_address1', '');
        DataObject.Add('physical_address2', '');
        DataObject.Add('plot_number', '');
        DataObject.Add('post_code', '');
        DataObject.Add('postal_address1', '');
        DataObject.Add('postal_address2', '');
        DataObject.Add('postal_location_country', '');
        DataObject.Add('postal_location_town', '');
        DataObject.Add('location_town', '');
        DataObject.Add('type_of_residency', '');

        // Identification/Documentation
        DataObject.Add('pin_number', '');
        DataObject.Add('secondary_id_doc_no', '');
        DataObject.Add('secondary_id_doc_type', '');
        DataObject.Add('other_id_doc_no', '');
        DataObject.Add('other_id_doc_type', '');
        DataObject.Add('passport_country_code', '');

        // Employment Information
        DataObject.Add('employer_name', '');
        DataObject.Add('employment_date', '');
        DataObject.Add('employment_type', '');
        DataObject.Add('trading_as', '');

        // Account Related
        DataObject.Add('deferred_payment_amount', '');
        DataObject.Add('deferred_payment_date', '');
        DataObject.Add('group_id', '');
        DataObject.Add('old_account_number', '');
        DataObject.Add('installment_amount', DelChr(Format(Round(Loan.Repayment * 100, 1, '='), 0, '<Precision,0:0><Standard Format,0>'), '=', ','));
        DataObject.Add('account_closure_reason', '');

        exit(DataObject);
    end;



    // Helper function to convert status to account status code
    local procedure GetAccountStatus(Status: Option ,New,Active,Dormant,Frozen,"Withdrawal Application",Withdrawn,Deceased,"Withdrawal-Defaulter",Closed,Blocked,Creditor): Text
    begin
        case Status of
            Status::Active:
                exit('F');
            Status::Dormant:
                exit('B');
            Status::Frozen:
                exit('K');
            Status::"Withdrawal Application":
                exit('C');
            Status::Withdrawn:
                exit('H');
            Status::Deceased:
                exit('L');
            Status::"Withdrawal-Defaulter":
                exit('M');
            Status::Closed:
                exit('A');
            else
                exit('F');
        end;
    end;

    local procedure GetMaritalStatus(MaritalStatus: Option ,Single,Married,Divorced,Widowed,Others): Text
    begin
        case MaritalStatus of
            MaritalStatus::Single:
                exit('S');
            MaritalStatus::Married:
                exit('M');
            MaritalStatus::Divorced:
                exit('D');
            MaritalStatus::Widowed:
                exit('W');
            else
                exit('S');
        end;
    end;

    local procedure CalculateNextRepaymentDate(RepaymentFreq: option Daily,Weekly,Monthly,Quarterly,"Bi-Annual",Yearly,Bonus; RepaymentDate: Date): Date
    begin
        case RepaymentFreq of
            RepaymentFreq::Daily:
                exit(CalcDate('1D', RepaymentDate));
            RepaymentFreq::Weekly:
                exit(CalcDate('1W', RepaymentDate));
            RepaymentFreq::Monthly:
                exit(CalcDate('1M+CM', RepaymentDate));
            RepaymentFreq::Yearly:
                exit(CalcDate('1Y', RepaymentDate));
            else
                exit(RepaymentDate);
        end;
    end;

    procedure DailyPayment(Loan: Record Loans; CallbackURL: Text) Response: Text
    var
        JObject: JsonObject;
        JArray: JsonArray;
        DataObject: JsonObject;
    begin
        WITH Members DO BEGIN
            Members.RESET;
            Members.SETRANGE("No.", Loan."Member No.");
            IF Members.FIND('-') THEN BEGIN
                // Create main JSON object
                JObject.Add('data_ref', 'DP');
                JObject.Add('institution_ref', 'B');
                JObject.Add('is_final_submission', 'true');
                JObject.Add('submission_date', DELCHR(FORMAT(TODAY, 0, 9), '=', '-'));
                JObject.Add('submission_type', 'D');
                JObject.Add('template_version', '4');
                JObject.Add('callback_url', CallbackURL);

                // Create data array
                JArray.Add(CreateDailyDataObject(Loan, Members));  // First object
                //JArray.Add(CreateDailyDataObject(Loan, Members));  // Second object
                JObject.Add('data', JArray);

                // Convert to string
                JObject.WriteTo(Response);
                Message(Response);
                exit(Response);
            END;
        END;
    end;

    local procedure CreateDailyDataObject(Loan: Record Loans; Members: Record Members) DataObject: JsonObject
    var
        LoanRepayment: Record "Loan Repayment Schedule";

        InstallmentArrears: Integer;
        DaysArrears: Integer;
        InArrears: Boolean;
        IncomeAmount: Decimal;
        LoansReporting: Codeunit LoansReporting;
        ArrearsAmount: Decimal;
    begin
        // Calculate Arrears
        Loan.CalcFields("Outstanding Balance", "Outstanding Interest");
        // Calculate Arrears
        ArrearsAmount := LoansReporting.GetAmountInArrears(Loan."Loan No.", WorkDate());
        DaysArrears := LoansReporting.GetDaysDefaulted(Loan."Loan No.", WorkDate());
        InstallmentArrears := LoansReporting.GetMonthsDefaulted(Loan."Loan No.", WorkDate());
        if ArrearsAmount <= 0 then DaysArrears := 0;
        if ArrearsAmount <= 0 then InstallmentArrears := 0;
        if ((ArrearsAmount > 0) and (InstallmentArrears <= 0)) then InstallmentArrears := 1;
        InArrears := DaysArrears > 0;

        // Add fields to DataObject
        DataObject.Add('account_number', Loan."Loan No.");
        // if Members."Group Account" then
        //     DataObject.Add('account_indicator', 'J')
        // else
        //     DataObject.Add('account_indicator', 'S');
        DataObject.Add('account_status', GetAccountStatus(Members.Status));
        DataObject.Add('client_type', 'A');
        DataObject.Add('company_name', '');
        DataObject.Add('currency_facility', 'KES');
        DataObject.Add('current_balance', DelChr(Format(Round(Loan."Outstanding Balance" * 100, 1, '=')), '=', ','));
        DataObject.Add('days_arrears', DaysArrears);
        DataObject.Add('forename1', Members."First Name");
        DataObject.Add('forename2', Members."Second Name");
        DataObject.Add('forename3', '');
        DataObject.Add('installment_arrears', DelChr(Format(InstallmentArrears, 0, '<Integer>'), '=', ','));
        DataObject.Add('original_amount', DelChr(Format(Round(Loan."Approved Amount" * 100, 1, '=')), '=', ','));
        DataObject.Add('payment_amount', DelChr(Format(Round(Loan.Repayment * 100, 1, '=')), '=', ','));
        DataObject.Add('payment_date', DelChr(Format(WorkDate(), 0, 9), '=', '-'));
        DataObject.Add('primary_id_doc_no', Members."ID No.");
        DataObject.Add('primary_id_doc_type', '001');
        DataObject.Add('snapshot_date', DelChr(Format(Today, 0, 9), '=', '-'));
        DataObject.Add('surname', Members."Last Name");

        exit(DataObject);
    end;

    local procedure CalculateArrears(
        Loan: Record Loans;
        var LoanRepayment: Record "Loan Repayment Schedule";
        var RepayCode1: Integer;
        var CurrCode: Integer;
        var RepaymentDate1: Date;
        var RepaymentDate2: Date;
        var InstallmentArrears: Integer;
        var DaysArrears: Integer;
        var InArrears: Boolean)
    begin
        LoanRepayment.Reset();
        LoanRepayment.SetRange("Loan No.", Loan."Loan No.");
        LoanRepayment.SetFilter("Repayment Date", '%1..%2', CalcDate('-CM', Today), CalcDate('CM', Today));
        if LoanRepayment.FindFirst() then begin
            Evaluate(RepayCode1, LoanRepayment."Repayment Code");
            RepaymentDate1 := LoanRepayment."Repayment Date";
        end;

        LoanRepayment.Reset();
        LoanRepayment.SetRange("Loan No.", Loan."Loan No.");
        LoanRepayment.SetFilter("Loan Amount", '>=%1', Loan."Outstanding Balance");
        if LoanRepayment.FindFirst() then begin
            Evaluate(CurrCode, LoanRepayment."Repayment Code");
            RepaymentDate2 := LoanRepayment."Repayment Date";
        end;

        if (CurrCode - RepayCode1) < 0 then begin
            InstallmentArrears := (CurrCode - RepayCode1) * -1;
            DaysArrears := CalculateDays(RepaymentDate2, Today);
            InArrears := true;
        end;
    end;

    procedure payload2() Response: Text
    var
        RequestBody, RequestBody2, RequestBody3, RequestBody4 : Text;
    begin
        RequestBody += '{';
        RequestBody += STRSUBSTNO('"template_version":"%1",', '3');
        RequestBody += STRSUBSTNO('"callback_url":"%1",', 'http://yourcallbackurl.com');
        RequestBody += STRSUBSTNO('"institution_ref":"%1",', 'B');
        RequestBody += STRSUBSTNO('"is_final_submission":"%1",', 'true');
        RequestBody += STRSUBSTNO('"submission_date": "%1",', '20181002');
        RequestBody += STRSUBSTNO('"submission_type":"%1",', 'M');
        RequestBody += STRSUBSTNO('"data_ref":"%1",', 'CI');
        RequestBody += '"data": [';
        RequestBody += '{';
        RequestBody += STRSUBSTNO('"registered_name":"%1",', 'JOHN DOE');
        RequestBody += STRSUBSTNO('"trading_name": "%1",', 'JOHN DOE');
        RequestBody += STRSUBSTNO('"reg_date": "%1",', '19500101');
        RequestBody += STRSUBSTNO('"reg_number":"%1",', '852147654');
        RequestBody += STRSUBSTNO('"prev_reg_no":"%1",', '0');
        RequestBody += STRSUBSTNO('"nationality":"%1",', 'KE');
        RequestBody += STRSUBSTNO('"client_no":"%1",', '121245625');
        RequestBody += STRSUBSTNO('"account_no":"%1",', 'X1223456782');
        RequestBody += STRSUBSTNO('"old_account_no":"%1",', '');
        RequestBody += STRSUBSTNO('"company_type":"%1",', 'K');
        RequestBody += STRSUBSTNO('"industry_code":"%1",', '012');
        RequestBody += STRSUBSTNO('"annual_turnover":"%1",', '0');
        RequestBody += STRSUBSTNO('"pin_no":"%1",', '0');
        RequestBody += STRSUBSTNO('"vat_no": "%1",', '0');
        RequestBody += STRSUBSTNO('"number_of_shares":"%1",', '1');
        RequestBody += STRSUBSTNO('"trading_status":"%1",', '002');
        RequestBody += STRSUBSTNO('"trading_status_date": "%1",', '20170119');
        RequestBody += STRSUBSTNO('"main_phone": "%1",', '0720123456');
        RequestBody += STRSUBSTNO('"other_phone": "%1",', '0721123456');
        RequestBody += STRSUBSTNO('"postal_address1":"%1",', 'C/O XYZ');
        RequestBody += STRSUBSTNO('"postal_address2":"%1",', 'C/O XYZ');
        RequestBody += STRSUBSTNO('"town":"%1",', 'Nairobi');
        RequestBody += STRSUBSTNO('"country":"%1",', 'KE');
        RequestBody += STRSUBSTNO('"post_code": "%1",', '00100');
        RequestBody += STRSUBSTNO('"physical_address1":"%1",', 'NAIROBI');
        RequestBody += STRSUBSTNO('"physical_address2": "%1",', 'PO BOX 13456');
        RequestBody += STRSUBSTNO('"plot_no": "%1",', '0');
        RequestBody += STRSUBSTNO('"physical_location_town":"%1",', 'Nairobi');
        RequestBody += STRSUBSTNO('"physical_location_country":"%1",', 'KE');
        RequestBody += STRSUBSTNO('"lenders_reg_name":"%1",', 'XYZ BANK');
        RequestBody += STRSUBSTNO('"lenders_trading_name":"%1",', 'XYZ BANK');
        RequestBody += STRSUBSTNO('"lenders_branch_name":"%1",', 'NAIROBI BRANCH');
        RequestBody2 += STRSUBSTNO(' "lenders_branch_code":"%1",', 'B001');
        RequestBody2 += STRSUBSTNO('"account_indicator": "%1",', 'J');
        RequestBody2 += STRSUBSTNO('"account_holder_type": "%1",', 'A');
        RequestBody2 += STRSUBSTNO('"account_product_type":"%1",', 'D');
        RequestBody2 += STRSUBSTNO('"date_account_opened":"%1",', '20170119');
        RequestBody2 += STRSUBSTNO('"installment_due_date":"%1",', '20180119');
        RequestBody2 += STRSUBSTNO('"performing_indicator":"%1",', 'B');
        RequestBody2 += STRSUBSTNO('"original_amount":"%1",', '100000000');
        RequestBody2 += STRSUBSTNO('"currency_facility":"%1",', 'KES');
        RequestBody2 += STRSUBSTNO('"current_balance_kes":"%1",', '100000000');
        RequestBody2 += STRSUBSTNO(' "current_balance":"%1",', '9614385');
        RequestBody2 += STRSUBSTNO(' "overdue_balance":"%1",', '1053');
        RequestBody2 += STRSUBSTNO(' "overdue_date":"%1",', '20171219');
        RequestBody2 += STRSUBSTNO(' "days_arrears":"%1",', '224');
        RequestBody2 += STRSUBSTNO(' "installment_arrears":"%1",', '7');
        RequestBody2 += STRSUBSTNO(' "account_status":"%1",', 'F');
        RequestBody2 += STRSUBSTNO(' "account_status_date":"%1",', '20170119');
        RequestBody2 += STRSUBSTNO('"account_closure_reason":"%1",', '');
        RequestBody2 += STRSUBSTNO('"repayment_period":"%1",', '12');
        RequestBody2 += STRSUBSTNO(' "deferred_payment_date":"%1",', '');
        RequestBody2 += STRSUBSTNO(' "deferred_payment_amount":"%1",', '0');
        RequestBody2 += STRSUBSTNO('"payment_frequency":"%1",', 'M');
        RequestBody2 += STRSUBSTNO('"disbursement_date":"%1",', '20170119');
        RequestBody2 += STRSUBSTNO(' "next_installment_amount":"%1",', '100');
        RequestBody2 += STRSUBSTNO(' "latest_payment_date":"%1",', '20180727');
        RequestBody2 += STRSUBSTNO(' "last_payment_amount":"%1",', '4980100');
        RequestBody2 += STRSUBSTNO('"security_type":"%1",', 's');
        RequestBody2 := DELCHR(RequestBody2, '>', ',');
        RequestBody2 += '},';
        RequestBody2 += '{';
        RequestBody2 += STRSUBSTNO('"registered_name":"%1",', 'ABC SERVICE STATION');
        RequestBody2 += STRSUBSTNO('"trading_name":"%1",', 'ABC SERVICE STATION');
        RequestBody2 += STRSUBSTNO('"reg_date":"%1",', '19940316');
        RequestBody2 += STRSUBSTNO('"reg_number":"%1",', '123456');
        RequestBody3 += STRSUBSTNO('"prev_reg_no":"%1",', '0');
        RequestBody3 += STRSUBSTNO('"nationality":"%1",', 'KE');
        RequestBody3 += STRSUBSTNO('"client_no": "%1",', '147852369');
        RequestBody3 += STRSUBSTNO(' "account_no":"%1",', '963123456987');
        RequestBody3 += STRSUBSTNO('"old_account_no": "%1",', '');
        RequestBody3 += STRSUBSTNO(' "company_type":"%1",', 'K');
        RequestBody3 += STRSUBSTNO(' "industry_code":"%1",', '012');
        RequestBody3 += STRSUBSTNO(' "annual_turnover":"%1",', '0');
        RequestBody3 += STRSUBSTNO('"pin_no":"%1",', '0');
        RequestBody3 += STRSUBSTNO('"vat_no":"%1",', '0');
        RequestBody3 += STRSUBSTNO(' "number_of_shares":"%1",', '1');
        RequestBody3 += STRSUBSTNO(' "trading_status":"%1",', '002');
        RequestBody3 += STRSUBSTNO('"trading_status_date":"%1",', '20101119');
        RequestBody3 += STRSUBSTNO(' "main_phone":"%1",', '25400000');
        RequestBody3 += STRSUBSTNO(' "other_phone":"%1",', '25400000');
        RequestBody3 += STRSUBSTNO('"postal_address1":"%1",', 'OFF ITEN ROAD');
        RequestBody3 += STRSUBSTNO('"postal_address2":"%1",', 'OFF ITEN ROAD');
        RequestBody3 += STRSUBSTNO(' "town":"%1",', 'NAIROBI');
        RequestBody3 += STRSUBSTNO('"country":"%1",', 'KE');
        RequestBody3 += STRSUBSTNO('"post_code":"%1",', '30100');
        RequestBody3 += STRSUBSTNO('"physical_address1":"%1",', 'OFF ITEN ROAD');
        RequestBody3 += STRSUBSTNO(' "physical_address2": "%1",', '4167');
        RequestBody3 += STRSUBSTNO(' "plot_no":"%1",', '0');
        RequestBody3 += STRSUBSTNO('"physical_location_town": "%1",', 'NAIROBI');
        RequestBody3 += STRSUBSTNO('"physical_location_country":"%1",', 'KE');
        RequestBody4 += STRSUBSTNO('"lenders_reg_name":"%1",', 'XYZ BANK');
        RequestBody4 += STRSUBSTNO('"lenders_trading_name": "%1",', 'XYZ BANK');
        RequestBody4 += STRSUBSTNO('"lenders_branch_name":"%1",', 'XYZ HQ');
        RequestBody4 += STRSUBSTNO('"lenders_branch_code":"%1",', 'B003077');
        RequestBody4 += STRSUBSTNO('"account_indicator":"%1",', 'J');
        RequestBody4 += STRSUBSTNO('"account_holder_type":"%1",', 'A');
        RequestBody4 += STRSUBSTNO('"account_product_type":"%1",', 'D');
        RequestBody4 += STRSUBSTNO('"date_account_opened":"%1",', '20101119');
        RequestBody4 += STRSUBSTNO('"installment_due_date":"%1",', '20131118');
        RequestBody4 += STRSUBSTNO('"performing_indicator":"%1",', 'B');
        RequestBody4 += STRSUBSTNO('"original_amount":"%1",', '100000000');
        RequestBody4 += STRSUBSTNO('"currency_facility":"%1",', 'KES');

        RequestBody4 += STRSUBSTNO('"current_balance_kes":"%1",', '100000000');
        RequestBody4 += STRSUBSTNO(' "current_balance":"%1",', '237490');
        RequestBody4 += STRSUBSTNO(' "overdue_balance":"%1",', '498');
        RequestBody4 += STRSUBSTNO('"overdue_date":"%1",', '20130819');
        RequestBody4 += STRSUBSTNO(' "days_arrears":"%1",', '1807');
        RequestBody4 += STRSUBSTNO(' "installment_arrears":"%1",', '60');
        RequestBody4 += STRSUBSTNO('"account_status":"%1",', 'F');
        RequestBody4 += STRSUBSTNO('"account_status_date": "%1",', '20101119');
        RequestBody4 += STRSUBSTNO('"account_closure_reason": "%1",', '');
        RequestBody4 += STRSUBSTNO('"repayment_period":"%1",', '36');
        RequestBody4 += STRSUBSTNO('"deferred_payment_date":"%1",', '');
        RequestBody4 += STRSUBSTNO('"deferred_payment_amount": "%1",', '0');
        RequestBody4 += STRSUBSTNO('"payment_frequency":"%1",', 'M');
        RequestBody4 += STRSUBSTNO(' "disbursement_date": "%1",', '20101119');
        RequestBody4 += STRSUBSTNO('"next_installment_amount":"%1",', '100');
        RequestBody4 += STRSUBSTNO(' "latest_payment_date": "%1",', '20130723');
        RequestBody4 += STRSUBSTNO(' "last_payment_amount": "%1",', '14784045');
        RequestBody4 += STRSUBSTNO('"security_type":"%1",', 'S');
        RequestBody4 := DELCHR(RequestBody4, '>', ',');
        RequestBody4 += '}';


        RequestBody4 += ']';
        RequestBody4 += '}';

        Response := COPYSTR(RequestBody, 1, 1024) + COPYSTR(RequestBody2, 1, 1024) + COPYSTR(RequestBody3, 1, 1024) + COPYSTR(RequestBody4, 1, 1024);

        EXIT(Response);
    end;

    procedure CalculateDays(FromDate: Date; ToDate: Date) DiffDays: Integer
    var
    begin
        ToDate := (ToDate - 30);
        EXIT((CALCDATE('+30D', ToDate) - FromDate));
    end;

    procedure AddHttpBasicAuthHeader(PubKey: Text[100]; SecKey: Text[100]) AuthToken: Text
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

    procedure getJsonObject(IdNumber: Text[100]; ReportType: Option Json,Pdf) Json_Object: Text
    begin
        if ReportType = ReportType::Json then
            exit(STRSUBSTNO('{"report_type":5,"identity_number":"%1","identity_type":"001","loan_amount":2000,"report_reason":1}', IdNumber))
        else
            exit(STRSUBSTNO('{"report_type":4,"identity_number":"%1","identity_type":"001","loan_amount":2000,"report_reason":1}', IdNumber))
    end;

    procedure getSHA256(IdNumber: Text[100]; ReportType: Option Json,Pdf) Response: Text
    var
        PrivateKey: Text;
        ApiKey: Text;
        Hash: Text;
    begin
        PrivateKey := 'qiCDlrZzgzHjsFkktfgzfFLdscWmAE';
        ApiKey := 'sfwQGtwlqhPmHmSOkfeUWqgEWpsVHkdUZXUsRDwjUUxrKvnZriUkPzGDCQfD';
        exit(LowerCase(CryptographyManagement.GenerateHash(ConcatenateStrings(PrivateKey, getJsonObject(IdNumber, ReportType::Pdf), ApiKey, GetCurrentUtcTime), HashAlgorithmType::SHA256)));
    end;

    procedure retrieveDataCRB(IdNumber: Text[100]; ReportType: Option Json,Pdf) Response: Text
    var
        PdfUrl: Label 'https://api.metropol.co.ke:22225/v2_1/report/pdf';
        JsonURL: Label 'https://api.metropol.co.ke:22225/v2_1/report/json';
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
        CreditScore: Text;
        CreditScoreToken: JsonToken;
        PpiToken: JsonToken;
        Ppi: Code[20];
        PpiRankToken: JsonToken;
        MonthToken: JsonToken;
        PpiRank: Code[10];
        PpiMonth: Code[20];
        IdNo: text;
        enquiries12: integer;
        enquiries6: integer;
        enquiries3: integer;
        credit12: integer;
        credit6: integer;
        credit3: integer;
        bounced12: integer;
        bounced6: integer;
        bounced3: integer;
        enquiries012: JsonToken;
        enquiries06: JsonToken;
        enquiries03: JsonToken;
        credit012: JsonToken;
        credit06: JsonToken;
        credit03: JsonToken;
        bounced012: JsonToken;
        bounced06: JsonToken;
        bounced03: JsonToken;
        OStream: OutStream;
        PdfBodyToken: JsonToken;
        Base64: Codeunit "Base64 Convert";
        ReportBody: Text;
        TypeHandler: Codeunit "Type Helper";
        FileMgmt: Codeunit "File Management";

        TempBlob: Codeunit "Temp Blob";
        TempBlob2: Codeunit "Temp Blob";
        TestOStream: OutStream;
        FileOStream: OutStream;
        IStream: InStream;
        Base64Text: Text;
        Image: Codeunit Image;
    begin

        if ReportType = ReportType::Pdf then begin
            CRBDetails.Reset();
            CRBDetails.SetRange("Identity Number", IdNumber);
            CRBDetails.SetRange("Reference Date", CalcDate('-1M', WorkDate()), WorkDate());
            if CRBDetails.FindLast then begin
                CRBDetails.Calcfields("Pdf Report Content");
                if CRBDetails."Pdf Report Content".HasValue then begin
                    if Confirm('We have a previous report from ' + Format(CRBDetails."Reference Date") + ' would you like to view that?', false) then begin
                        CRBDetails."Pdf Report Content".CreateInStream(IStream);
                        IStream.ReadText(Base64Text);
                        // TempBlob2.CreateOutStream(TestOStream);
                        // TestOStream.WriteText(Base64Text);
                        // FileMgmt.BLOBExportToServerFile(TempBlob2, 'C:\testing\testfile.txt');



                        TempBlob.CreateOutStream(OStream);
                        Base64.FromBase64(Base64Text, OStream);
                        //OStream.WriteText(ReportBody);
                        FileMgmt.BLOBExport(TempBlob, 'Crb Report' + IdNo + 'Entry No_' + Format(CRBDetails."Entry No") + '.pdf', false);
                        exit('');
                    end;
                end;
            end;
        end;

        if ReportType = ReportType::Json then
            HttpRequestMessage.SetRequestUri(JsonURL);
        if ReportType = ReportType::Pdf then
            HttpRequestMessage.SetRequestUri(PdfUrl);
        HttpRequestMessage.Method('POST');
        HttpContent.WriteFrom(getJsonObject(IdNumber, ReportType));
        HttpRequestMessage.GetHeaders(HttpHeaders);
        HttpContent.GetHeaders(HttpHeaders);
        HttpHeaders.Remove('Content-Type');
        HttpHeaders.Add('Content-Type', 'application/json');
        HttpHeaders.Add('X-METROPOL-REST-API-KEY', 'sfwQGtwlqhPmHmSOkfeUWqgEWpsVHkdUZXUsRDwjUUxrKvnZriUkPzGDCQfD');
        HttpHeaders.Add('X-METROPOL-REST-API-HASH', getSHA256(IdNumber, ReportType));
        HttpHeaders.Add('X-METROPOL-REST-API-TIMESTAMP', GetCurrentUtcTime);
        HttpContent.GetHeaders(HttpHeaders);
        HttpRequestMessage.Content(HttpContent);
        if HttpClient.Send(HttpRequestMessage, HttpResponseMessage) then begin
            HttpResponseMessage.Content.ReadAs(Response);
            //Message('RESPONSE %1', response);

            if HttpResponseMessage.IsSuccessStatusCode then begin
                HttpResponseMessage.Content.ReadAs(Response);
                if JsonObject.ReadFrom(Response) then begin
                    //Get ID Nos:
                    if JsonObject.Get('identity_number', JSonTokenValue) then begin
                        JsonObject.ReadFrom(Response);
                        IdNo := Format(GetJSONTextField(JsonObject, 'identity_number'));
                        //Message('ID No is %1', IdNo);
                    end;
                end;
                if ReportType = ReportType::Json then begin
                    //Get Credit score
                    if JsonObject.ReadFrom(Response) then begin
                        if JsonObject.Get('credit_score', CreditScoreToken) then
                            CreditScore := Format(CreditScoreToken.AsValue().AsInteger());
                        //Message('Creditscore is %1', CreditScore);
                    end;

                    //Get PPI score
                    if JsonObject.ReadFrom(Response) then begin
                        if JsonObject.Get('ppi_analysis', JSonTokenValue) then begin
                            JsonObject.ReadFrom(Response);
                            JsonObject := JSonTokenValue.AsObject();
                            //if JsonObject.ReadFrom(Response) then begin
                            if JsonObject.Get('ppi', PpiToken) then
                                Ppi := PpiToken.AsValue().AsCode();
                            //Message('ppi %1', Ppi);

                            if JsonObject.Get('ppi_rank', PpiRankToken) then
                                PpiRank := PpiRankToken.AsValue().AsCode();
                            //message('PpiRank %1', PpiRank);
                            if JsonObject.Get('month', MonthToken) then
                                PpiMonth := MonthToken.AsValue().AsCode();
                            //message('PpiMonth %1', PpiMonth);
                            //end; //dsang
                        end;
                    end;

                    //Get no_of_bounced_cheques
                    if JsonObject.ReadFrom(Response) then begin
                        if JsonObject.Get('no_of_bounced_cheques', JSonTokenValue) then begin
                            JsonObject.ReadFrom(Response);
                            JsonObject := JSonTokenValue.AsObject();

                            if JsonObject.Get('last_12_months', bounced012) then
                                bounced12 := bounced012.AsValue().AsInteger();
                            //message('bounced12 %1', bounced12);

                            if JsonObject.Get('last_3_months', bounced03) then
                                bounced3 := bounced03.AsValue().AsInteger();
                            //message('bounced3 %1', bounced3);

                            if JsonObject.Get('last_6_months', bounced06) then
                                bounced6 := bounced06.AsValue().AsInteger();
                            //message('bounced6 %1', bounced6);
                        end;
                    end;

                    //Get no_of_credit_applications
                    if JsonObject.ReadFrom(Response) then begin
                        if JsonObject.Get('no_of_credit_applications', JSonTokenValue) then begin
                            JsonObject.ReadFrom(Response);
                            JsonObject := JSonTokenValue.AsObject();

                            if JsonObject.Get('last_12_months', credit012) then
                                credit12 := credit012.AsValue().AsInteger();
                            //message('credit12 %1', credit12);

                            if JsonObject.Get('last_3_months', credit03) then
                                credit3 := credit03.AsValue().AsInteger();
                            //message('credit3 %1', credit3);

                            if JsonObject.Get('last_6_months', credit06) then
                                credit6 := credit06.AsValue().AsInteger();
                            //message('credit6 %1', credit6);
                        end;
                    end;

                    //Get no_of_enquiries
                    if JsonObject.ReadFrom(Response) then begin
                        if JsonObject.Get('no_of_enquiries', JSonTokenValue) then begin
                            JsonObject.ReadFrom(Response);
                            JsonObject := JSonTokenValue.AsObject();

                            if JsonObject.Get('last_12_months', enquiries012) then
                                enquiries12 := enquiries012.AsValue().AsInteger();
                            //message('enquiries12 %1', enquiries12);

                            if JsonObject.Get('last_3_months', enquiries03) then
                                enquiries3 := enquiries03.AsValue().AsInteger();
                            //message('enquiries3 %1', enquiries3);

                            if JsonObject.Get('last_6_months', enquiries06) then
                                enquiries6 := enquiries06.AsValue().AsInteger();
                            //message('enquiries6 %1', enquiries6);
                        end;
                    end;

                    if JsonObject.ReadFrom(Response) then
                        if JsonObject.Get('account_info', JSonTokenValue) then begin
                            JsonObject.ReadFrom(Response);
                            if JSonTokenValue.IsArray() then begin
                                JsonArray := JSonTokenValue.AsArray();
                                foreach JSonTokenValue in JsonArray do begin
                                    JsonObject := JSonTokenValue.AsObject();
                                    // Extract individual fields from the JSON object
                                    if JsonObject.Get('account_number', AccountNoToken) then
                                        AccountNoValue := AccountNoToken.AsValue().AsCode();

                                    if JsonObject.Get('account_status', AcountStatusToken) then
                                        AcountStatusValue := AcountStatusToken.AsValue().AsCode();
                                    /*if JsonObject.Get('current_balance', CurrentBalanceToken) then
                                        if CurrentBalanceToken.AsValue().AsCode() <> '0' then
                                            CurrentBalanceValue := CurrentBalanceToken.AsValue().AsCode();
                                    //Message('CurrentBalanceValue %1', CurrentBalanceValue);*/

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

                                    /*if JsonObject.Get('last_payment_amount', LastPaymentAmountToken) then
                                        if LastPaymentAmountToken.AsValue().AsCode() <> '0' then
                                            LastPaymentAmount := LastPaymentAmountToken.AsValue().AsCode();
                                    //Message('LastPaymentAmount %1', LastPaymentAmount);


                                    if JsonObject.Get('original_amount', OriginalAmountToken) then
                                        if OriginalAmountToken.AsValue().AsCode() <> '0' then
                                            originalAmount := OriginalAmountToken.AsValue().AsCode();
                                    //Message('originalAmount %1', originalAmount);

                                    if JsonObject.Get('overdue_balance', OverdueBalanceToken) then
                                        if OverdueBalanceToken.AsValue().AsCode() <> '0' then
                                            OverdueBalance := OverdueBalanceToken.AsValue().AsCode();
                                    //Message('OverdueBalance %1', OverdueBalance);*/

                                    //if JsonObject.Get('overdue_date', OverdueDateToken) then
                                    // OverdueDate := OverdueDateToken.AsValue().AsCode();
                                    //Message('OverdueDate %1', OverdueDate);

                                    if JsonObject.Get('product_type_id', ProductTypeToken) then
                                        ProductType := ProductTypeToken.AsValue().AsInteger();
                                    //Message('ProductType %1', ProductType);

                                    insertIntoCRBDetails(AccountNoValue, AcountStatusValue, CurrentBalanceValue, DateOpened, DaysinArrears, Deliquency, HighestDaysArrear,
                                    IsYourAccount,
                                    LastPaymentAmount,
                                    LastPaymentDate,
                                    LoadedAt,
                                    OriginalAmount,
                                    OverdueBalance,
                                    OverdueDate,
                                    ProductType,
                                    CreditScore,
                                    Ppi,
                                    PpiRank,
                                    IdNo,
                                    PpiMonth,
                                    bounced12,
                                    bounced6,
                                    bounced3,
                                    credit6,
                                    credit12,
                                    credit3,
                                    enquiries12,
                                    enquiries3,
                                    enquiries6)
                                end;
                            end;
                        end;
                    //Message(TokenValue);
                end else
                    if ReportType = ReportType::Pdf then begin
                        CRBDetails.Reset();
                        CRBDetails.FindSet();
                        EntryNo := CRBDetails.Count();

                        CRBDetails.Init();
                        CRBDetails."Entry No" := EntryNo + 1;
                        CRBDetails."Identity Number" := IdNo;
                        CRBDetails."Pdf Report Content".CreateOutStream(OStream);
                        CRBDetails."Reference Date" := WorkDate();
                        if JsonObject.ReadFrom(Response) then begin
                            if JsonObject.Get('report', PdfBodyToken) then begin
                                OStream.WriteText(PdfBodyToken.AsValue().AsText());
                                ReportBody := PdfBodyToken.AsValue().AsText();

                                TempBlob.CreateOutStream(FileOStream);
                                Base64.FromBase64(ReportBody, FileOStream);
                                // FileOStream.WriteText(ReportBody);
                                FileMgmt.BLOBExport(TempBlob, 'Crb Report' + IdNo + 'Entry No_' + Format(CRBDetails."Entry No") + '.pdf', false);
                            end;


                        end;
                        CRBDetails.Insert();
                    end else
                        Error('There is an error in processing this information. Contact Admin');

            end;
        end;
    end;

    local procedure ConcatenateStrings(PrivateKey: Text; JsonObject: Text; PublicKey: Text; Timestamp: Text): Text
    var
        ConcatenatedString: Text;
    begin
        ConcatenatedString := PrivateKey + JsonObject + PublicKey + Timestamp;
        exit(ConcatenatedString);
    end;



    procedure insertIntoCRBDetails(AccountNoValue: Code[20]; AcountStatusValue: Code[20]; CurrentBalanceValue: Text; DateOpened: Code[20]; DaysinArrears: Integer; Deliquency: Code[20]; HighestDaysArrear: Integer; IsYourAccount: Boolean; LastPaymentAmount: Text; LastPaymentDate: Code[20]; LoadedAt: Code[20]; OriginalAmount: Text; OverdueBalance: Text; OverdueDate: Code[20]; ProductType: Integer; CreditScore: Text[50]; ppi: Code[30]; ppi_rank: Code[10]; IdNumber: text[20]; PpiMonth: Code[20];
    bounced12: Integer; bounced6: Integer; bounced3: Integer; credit6: Integer; credit12: integer; credit3: Integer; enquiries12: Integer; enquiries3: Integer; enquiries6: Integer)
    begin
        CRBDetails.Reset();
        EntryNo := CRBDetails.Count();

        CRBDetails.Init();
        CRBDetails."Entry No" := EntryNo + 1;
        CRBDetails."Account No." := AccountNoValue;
        CRBDetails."Account Status" := AcountStatusValue;
        Evaluate(CRBDetails."Current Balance", CurrentBalanceValue);
        CRBDetails."Date Opened" := DateOpened;
        CRBDetails."Days in Arrears" := DaysinArrears;
        CRBDetails."Delinquency Code" := Deliquency;
        CRBDetails.highest_days_in_arrears := HighestDaysArrear;
        CRBDetails.is_your_account := IsYourAccount;
        Evaluate(CRBDetails.last_payment_amount, LastPaymentAmount);
        CRBDetails.last_payment_date := LastPaymentDate;
        CRBDetails.loaded_at := LoadedAt;
        CRBDetails.original_amount := OriginalAmount;
        Evaluate(CRBDetails.overdue_balance, OverdueBalance);
        CRBDetails.overdue_date := OverdueDate;
        CRBDetails.product_type_id := ProductType;
        CRBDetails."Credit Score" := CreditScore;
        crbdetails.ppi := Ppi;
        crbdetails."ppi rank" := ppi_rank;
        CRBDetails."Identity Number" := IdNumber;
        CRBDetails."PPI Month" := PpiMonth;
        CRBDetails."Reference Date" := today;
        // CRBDetails. := credit3;
        // CRBDetails.Credit6 := credit6;
        // CRBDetails.Credit12 := credit12;
        // CRBDetails.bounced3 := bounced3;
        // CRBDetails.bounced6 := bounced6;
        // CRBDetails.bounced12 := bounced12;
        // CRBDetails.enquiries3 := enquiries3;
        // CRBDetails.enquiries6 := enquiries6;
        // CRBDetails.enquiries12 := enquiries12;
        CRBDetails.Insert();
    end;

    // ... existing code ...

    /*procedure DelistLoan(Loan: Record Loans; MemberNo: Text[100]) Response: Text
    var
        URL: Label 'https://api.metropol.co.ke:5558/api/v1/datasubmission/submit/data';
        Mbr: Record Members;
        MbrName: Text[50];
        ResultToken: JsonToken;
    begin
        HttpRequestMessage2.SetRequestUri(URL);
        HttpRequestMessage2.Method('POST');
        HttpClient2.DefaultRequestHeaders().Add('Authorization', GetBearer(GetAuthorizedToken));
        HttpRequestMessage2.GetHeaders(HttpHeaders2);

        HttpContent2.WriteFrom(DelistLoanPayload(Loan));

        HttpContent2.GetHeaders(HttpHeaders2);
        HttpHeaders2.Remove('Content-Type');
        HttpHeaders2.Add('Content-Type', 'application/json');

        HttpContent2.GetHeaders(HttpHeaders2);
        HttpRequestMessage2.Content(HttpContent2);

        if HttpClient2.Send(HttpRequestMessage2, HttpResponseMessage2) then begin
            HttpResponseMessage2.Content.ReadAs(Response);
            if HttpResponseMessage2.IsSuccessStatusCode then begin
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
                    CRBSubmittedInformation.SubmissionType := 'D';
                    CRBSubmittedInformation.INSERT(true);
                    Message(TokenValue2);
                END;
            end else
                Error('Error %1', Response);
        end else
            Error('Nothing');
    end;*/

    //Kife 03/09/2025
    procedure DelistLoan(Loan: Record Loans; MemberNo: Text[100]) Response: Text
    var
        URL: Label 'https://api.metropol.co.ke:5558/api/v1/datasubmission/submit/data'; // Fixed port
        Mbr: Record Members;
        MbrName: Text[50];
        ResultToken: JsonToken;
    begin
        HttpRequestMessage2.SetRequestUri(URL);
        HttpRequestMessage2.Method('POST');
        HttpClient2.DefaultRequestHeaders().Add('Authorization', GetBearer(GetAuthorizedToken));
        HttpRequestMessage2.GetHeaders(HttpHeaders2);

        HttpContent2.WriteFrom(DelistLoanPayload(Loan));
        HttpContent2.GetHeaders(HttpHeaders2);
        HttpHeaders2.Remove('Content-Type');
        HttpHeaders2.Add('Content-Type', 'application/json');

        HttpContent2.GetHeaders(HttpHeaders2);
        HttpRequestMessage2.Content(HttpContent2);

        if HttpClient2.Send(HttpRequestMessage2, HttpResponseMessage2) then begin
            HttpResponseMessage2.Content.ReadAs(Response);
            if HttpResponseMessage2.IsSuccessStatusCode then begin
                JsonObject2.ReadFrom(Response);
                if not JsonObject2.Get('api_code_description', JSonTokenValue2) then begin
                    Error('Error reading api_code_description from response: %1', Response);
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
                    CRBSubmittedInformation.SubmissionType := 'D';
                    CRBSubmittedInformation.INSERT(true);
                    Message(TokenValue2);
                END;
            end else
                Error('Error %1: %2', HttpResponseMessage2.HttpStatusCode, Response);
        end else
            Error('Request failed to send to: %1', URL);
    end;

    procedure DelistLoanPayload(Loan: Record Loans) Response: Text
    var
        JObject: JsonObject;
        JArray: JsonArray;
        DataObject: JsonObject;
    begin
        WITH Members DO BEGIN
            Members.RESET;
            Members.SETRANGE("No.", Loan."Member No.");
            IF Members.FIND('-') THEN BEGIN
                // Create main JSON object
                JObject.Add('data_ref', 'DE');
                JObject.Add('institution_ref', 'B');
                JObject.Add('is_final_submission', 'true');
                JObject.Add('submission_date', DELCHR(FORMAT(TODAY, 0, 9), '=', '-'));
                JObject.Add('submission_type', 'D');
                JObject.Add('template_version', '4');
                JObject.Add('callback_url', 'https://api.metropol.co.ke:5558/api/v1/datasubmission/upload/requests');

                // Create data array
                JArray.Add(CreateDelistLoanPayloadObject(Loan, Members));
                JObject.Add('data', JArray);

                // Convert to string
                JObject.WriteTo(Response);
                exit(Response);
            END;
        END;
    end;

    local procedure CreateDelistLoanPayloadObject(Loan: Record Loans; Members: Record Members) DataObject: JsonObject
    var
        LoansReporting: Codeunit LoansReporting;
        DaysArrears: Integer;
    begin
        // Calculate days in arrears
        DaysArrears := LoansReporting.GetDaysDefaulted(Loan."Loan No.", WorkDate());

        DataObject.Add('account_number', Loan."Loan No.");
        DataObject.Add('forename1', Members."First Name");
        DataObject.Add('forename2', Members."Second Name");
        DataObject.Add('forename3', '');
        DataObject.Add('function_type', 'D'); // D for Director, E for Employee
        DataObject.Add('id_doc_no', Members."ID No.");
        DataObject.Add('id_doc_type', '001');
        DataObject.Add('new_day_arrears', Format(DaysArrears));
        DataObject.Add('snapshot_date', DelChr(Format(WorkDate(), 0, 9), '=', '-'));
        DataObject.Add('surname', Members."Last Name");

        exit(DataObject);
    end;

    // ... rest of existing code ...

}

