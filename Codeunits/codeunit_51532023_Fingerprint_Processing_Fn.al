#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532023 "Fingerprint Processing Fn"
{

    trigger OnRun()
    begin
        _runModally := false;
        dummyInt := 1;
        _commandLine := 'C:\Windows\notepad.exe';
        // Create(wSHShell,true,ISSERVICETIER);
        // wSHShell.Run(_commandLine,dummyInt,_runModally);
        // Clear(wSHShell);
        //MESSAGE('done %1',checkifmatch('http://192.168.16.241/Biometric/Bioreader.ashx?method=ProcessRequest&identifier=myguid','4611774','00000000-0000-0000-0000-000000000001'));
        Message(GenerateToken('{7256b9f9-59cf-40a3-a27e-94ee6c91ae75}'));
        Message(GenerateToken('{69bddaca-403d-48a2-b617-06bcfa7828a9}'));

        //726 095666
    end;

    var
        // wSHShell: Automation WshShell;
        _runModally: Boolean;
        dummyInt: Integer;
        _commandLine: Text;
        Members: Record Members;
        FingerPrintAuthentication: Record "FingerPrint Authentication";
        MobileBanking: Codeunit MobileBanking;
        //TODO HttpWebRequest: dotnet HttpWebRequest;
        // TempBlob: Record TempBlob;
        CompanyInfo: Record "Company Information";
        newstr: Text[100];
        STATUS: Text;
        AttendanceVerificationDetail: Record "Attendance Verification Detail";
        GeneralSetUp: Record "General Set-Up";
        SavingsAccounts: Record "Savings Accounts";


    procedure RunInputFingerPrints(MemberNumber: Code[50]; MemberName: Text; IdentificationNumber: Code[20])
    begin
        /*
        IF MemberNumber = '' THEN ERROR('Please provide the Member Number');
        IF MemberName = '' THEN ERROR('Please provide the Member Name');
        
        IF IdentificationNumber = '' THEN ERROR('Please provide the ID Number');
        RunMyExecutable := RunMyExecutable.Process;
        RunMyExecutable.StartInfo.UseShellExecute := FALSE;
        RunMyExecutable.StartInfo.FileName := 'cmd.exe';
        RunMyExecutable.StartInfo.Arguments :=
        '/c start %CoretecBio%\CT.GUI.exe MemberName:'+TrimName(MemberName)+' MemberNumber:'+MemberNumber+' IdentificationNumber:'+IdentificationNumber+' AuthenticationType:'+'REG';
        RunMyExecutable.StartInfo.CreateNoWindow := TRUE;
        RunMyExecutable.Start();
        CLEAR(RunMyExecutable);
        */

    end;


    procedure VerifyFingerPrints(MemberNumber: Code[50]; MemberName: Text; IdentificationNumber: Code[20]; MyGuid: Guid): Boolean
    begin
        /*
        IF MemberNumber = '' THEN ERROR('Please provide the Member Number');
        IF MemberName = '' THEN ERROR('Please provide the Member Name');
        IF IdentificationNumber = '' THEN ERROR('Please provide the ID Number');
        IF ISNULLGUID(MyGuid) THEN ERROR('GUID can not be blank');
        RunMyExecutable := RunMyExecutable.Process;
        RunMyExecutable.StartInfo.UseShellExecute := FALSE;
        RunMyExecutable.StartInfo.FileName := 'cmd.exe';
        RunMyExecutable.StartInfo.Arguments :=
        '/c start %CoretecBio%\CT.GUI.exe MemberName:'+TrimName(MemberName)+' MemberNumber:'+MemberNumber+' IdentificationNumber:'+IdentificationNumber+' AuthenticationType:'+'VER'+' Guid:'+FORMAT(MyGuid);
        RunMyExecutable.StartInfo.CreateNoWindow := TRUE;
        RunMyExecutable.Start();
        CLEAR(RunMyExecutable);
        */

    end;

    local procedure TrimName(MemberName: Text): Text
    begin
        MemberName := ConvertStr(MemberName, ' ', '_');
        MemberName := ConvertStr(MemberName, '.', '_');
        exit(MemberName);
    end;


    procedure RunInputFingerPrintsII(MemberNumber: Code[50]; MemberName: Text; IdentificationNumber: Code[20])
    begin
        if MemberNumber = '' then Error('Please provide the Member Number');
        if MemberName = '' then Error('Please provide the Member Name');
        if IdentificationNumber = '' then Error('Please provide the ID Number');
        // Clear(wSHShell);
        _runModally := false;
        dummyInt := 1;
        _commandLine := '"%CoretecBio%\CT.GUI.exe" MemberName:' + TrimName(MemberName) + ' MemberNumber:' + MemberNumber + ' IdentificationNumber:' + IdentificationNumber + ' AuthenticationType:' + 'REG';
        // Create(wSHShell,true,ISSERVICETIER);
        // wSHShell.Run(_commandLine,dummyInt,_runModally);
        // //wSHShell.RegRead(_commandLine,dummyInt
        // Clear(wSHShell);
        if Members.Get(MemberNumber) then begin
            Members."Finger Print Registered" := true;
            Members.Modify;
        end;
    end;


    procedure VerifyFingerPrintsII(MemberNumber: Code[50]; MemberName: Text; IdentificationNumber: Code[20]; MyGuid: Guid): Boolean
    begin
        if MemberNumber = '' then Error('Please provide the Member Number');
        if MemberName = '' then Error('Please provide the Member Name');
        if IdentificationNumber = '' then Error('Please provide the ID Number');
        if IsNullGuid(MyGuid) then Error('GUID can not be blank');
        // Clear(wSHShell);
        _runModally := false;
        dummyInt := 1;
        _commandLine := '"%CoretecBio%\CT.GUI.exe" MemberName:' + TrimName(MemberName) + ' MemberNumber:' + MemberNumber + ' IdentificationNumber:' + IdentificationNumber + ' AuthenticationType:' + 'VER' + ' Guid:' + Format(MyGuid);
        // Create(wSHShell,true,ISSERVICETIER);
        // wSHShell.Run(_commandLine,dummyInt,_runModally);
        //GenerateToken(MyGuid);
        //STATUS:=GenerateToken(MyGuid);

        //try fetching at this point

        FingerPrintAuthentication.Init;
        FingerPrintAuthentication."Member No." := MemberNumber;
        //FingerPrintAuthentication."Authentication Status":=FingerPrintAuthen;  // IF STATUS=FORMAT(0) THEN FingerPrintAuthentication."Authentication Status":=0;
        //FORMAT(FingerPrintAuthentication."Authentication Status"):=STATUS;
        //EVALUATE(FingerPrintAuthentication."Authentication Status",GenerateToken(MyGuid));
        //FingerPrintAuthentication.VALIDATE("Authentication Status");
        //ERROR('STSTUS %1',STATUS);
        //{IF _runModally=TRUE THEN} END ELSE FingerPrintAuthentication."Authentication Status":=1;
        FingerPrintAuthentication.Guid := MyGuid;
        FingerPrintAuthentication.Insert;

        //STRPOS
        //ImarikaAPI.GenerateToken();
        //checkifmatch('http://192.168.16.241/Biometric/Bioreader.ashx?method=ProcessRequest&identifier=myguid',MemberNumber,MyGuid);
        // Clear(wSHShell);
        //MobileBanking.fingureprintvalidation(MyGuid);
        if GeneralSetUp.Get then begin
            if GeneralSetUp."AGM Date" = Today then begin
                SavingsAccounts.Reset;
                SavingsAccounts.SetRange("Member No.", MemberNumber);
                SavingsAccounts.SetRange("Product Type", 'SAVINGS');
                if SavingsAccounts.Find('-') then begin
                    AttendanceVerificationDetail.Init;
                    AttendanceVerificationDetail.Date := Today;
                    AttendanceVerificationDetail.Name := SavingsAccounts.Name;
                    AttendanceVerificationDetail."Account No." := SavingsAccounts."No.";
                    AttendanceVerificationDetail.Section := SavingsAccounts."Global Dimension 2 Code";
                    AttendanceVerificationDetail."Farm No" := SavingsAccounts."Employer Code";
                    AttendanceVerificationDetail.Insert;
                end;
            end;
        end;
    end;


    procedure checkifmatch(memberno: Code[100]) response: Text
    begin
        //MESSAGE('response %1',respons);
        FingerPrintAuthentication.Reset;
        FingerPrintAuthentication.SetRange("Member No.", memberno);
        if FingerPrintAuthentication.Find('-') then
            response := GenerateToken(FingerPrintAuthentication.Guid);

        exit(response)
    end;


    procedure InitializeJSON()
    var
    // StringBuilder: dotnet StringBuilder;
    // StringWriter: dotnet StringWriter;
    // StringReader: dotnet StringReader;
    // JsonTextWriter: dotnet JsonTextWriter;
    // HttpWebResponse: dotnet HttpWebResponse;
    // StreamReader: dotnet StreamReader;
    // ApiResponseText: Text[200];
    begin
        // StringBuilder := StringBuilder.StringBuilder;
        // StringWriter := StringWriter.StringWriter(StringBuilder);
        // JsonTextWriter := JsonTextWriter.JsonTextWriter (StringWriter);
        // HttpWebRequest:=HttpWebRequest.HttpWebRequest;
        // HttpWebResponse:= HttpWebResponse.HttpWebResponse;
    end;


    procedure InitializeWebRequest2(var HttpWebRequestMgt: Codeunit "Http Web Request Mgt."; ApiUrl: Code[1000]; UserToken: Code[1000])
    var
    // SecurityProtocolType: dotnet SecurityProtocolType;
    // ServicePointManager: dotnet ServicePointManager;
    begin
        InitializeJSON;
        // HttpWebRequestMgt.Initialize(ApiUrl);
        // HttpWebRequestMgt.SetMethod('get');
        // HttpWebRequestMgt.SetContentType('application/json');
        // HttpWebRequestMgt.SetReturnType('application/json');
        // HttpWebRequestMgt.AddHeader('cache-control','no-cache');
        // HttpWebRequestMgt.AddHeader('Authorization', 'Bearer '+UserToken);

        // HttpWebRequestMgt.AddHeader('Content-Length', '0');

        // //For secure connection
        // ServicePointManager.SecurityProtocol := SecurityProtocolType.Tls12;
    end;


    procedure GenerateToken(mygui: Guid) AccessToken: Text
    var
        ApiUrl: Text;
        // HttpWebRequestMgt: Codeunit "Http Web Request Mgt.";
        Payload: Text;
        ResponseInStream: InStream;
        // HttpStatusCode: dotnet HttpStatusCode;
        // ResponseHeaders: dotnet NameValueCollection;
        // ApiResponseText: Text;
        // ApiResponseObject: dotnet JObject;
        OutStream: OutStream;
        FaultResponse: Text;
        WebRequestHelper: Codeunit "Web Request Helper";
        // WebException: dotnet WebException;
        Determint: Text[50];
        pos: Integer;
    begin
        //Generate Token
        ApiUrl := 'http://192.168.16.241/Biometric/Bioreader.ashx?method=ProcessRequest&identifier=' + Format(mygui);
        //NOW
        //ERROR
        //ApiUrl:= 'http://192.168.16.241/Biometric/FingerPrintVerification.asmx?op=FingerPrint';
        //ApiUrl:='https://imarika.mzawadi.com/api';
        // InitializeWebRequest(HttpWebRequestMgt,ApiUrl);
        //Payload := '{ "username": "imarika_usr", "password": "flVRUIQgSB08nhC2ewJTa5NKi4Aq6pMPd1" }';

        Payload := '';

        // TempBlob.DeleteAll;

        // TempBlob.Init;
        // TempBlob.Blob.CreateOutstream(OutStream);
        // OutStream.WriteText(Payload);
        // TempBlob.Insert;
        // TempBlob.CalcFields(Blob);

        // HttpWebRequestMgt.AddBodyBlob(TempBlob);
        // TempBlob.Init;
        // TempBlob.Blob.CreateInstream(ResponseInStream);
        /*PROCEDURE ImportDataFromURL@1@1@2@1@2;
        VAR
          HttpClient@1: Automation.'System.Net.Http.HttpClient';
          HttpResponseMessage@2: Automation.'System.Net.Http.HttpResponseMessage';
          HttpContent@3: Automation.'System.Net.Http.HttpContent';
          JsonText@4: Text;
          RecordRef@5: Record 50100; // Replace with your table's ID
        BEGIN
          // Initialize HttpClient
          CREATE(HttpClient);
          HttpClient.Get('https://api.example.com/dataendpoint', HttpResponseMessage);
        
          // Check if the response is successful (status code 200 OK)
          IF HttpResponseMessage.IsSuccessStatusCode THEN BEGIN
            // Get the content of the response
            HttpResponseMessage.Content(HttpContent);
        
            // Read the JSON data from the content
            HttpContent.ReadAsStringAsync(JsonText);
        
            // Deserialize the JSON and insert records
            IF JsonText <> '' THEN BEGIN
              RecordRef.RESET;
              WHILE JsonText.GETTABLE(RecordRef) DO BEGIN
                RecordRef.INSERT;
              END;
            END;
          END;
        
          // Release resources
          CLEAR(HttpClient);
          CLEAR(HttpResponseMessage);
        END;
        */

        // if HttpWebRequestMgt.GetResponse(ResponseInStream,HttpStatusCode,ResponseHeaders) then begin
        //   ApiResponseText := TempBlob.ReadAsText('',Textencoding::UTF8);

        // if ApiResponseText <> '' then begin

        //MESSAGE(ApiResponseText) ;
        //EXIT(ApiResponseText);
        Determint := '|';
        //   pos:= StrPos(ApiResponseText,Determint);
        //   //ERROR('jjj %1', pos);
        //   newstr:=CopyStr(ApiResponseText,pos+1, StrLen(ApiResponseText));
        //  ApiResponseText:=newstr;
    end;
    /*WHILE ApiResponseText=FORMAT(0) DO BEGIN
    FingerPrintAuthentication.RESET;
    FingerPrintAuthentication.SETRANGE(Guid,mygui);
    IF FingerPrintAuthentication.FIND('-') THEN
    EVALUATE(FingerPrintAuthentication."Authentication Status",GenerateToken(ApiResponseText));
   FingerPrintAuthentication.MODIFY;
   END;*/
    //       exit(ApiResponseText);
    //     end;

    // end;


    procedure InitializeWebRequest(var HttpWebRequestMgt: Codeunit "Http Web Request Mgt."; ApiUrl: Code[1000])
    var
    // ServicePointManager: dotnet ServicePointManager;
    // SecurityProtocolType: dotnet SecurityProtocolType;
    begin
        InitializeJSON;
        //now
        // HttpWebRequestMgt.Initialize(ApiUrl);
        // HttpWebRequestMgt.SetMethod('get');
        // HttpWebRequestMgt.SetContentType('application/json');
        // HttpWebRequestMgt.SetReturnType('application/json');
        // HttpWebRequestMgt.AddHeader('cache-control','no-cache');
        // //HttpWebRequestMgt.AddHeader('content-length');
        //For secure connection
        // ServicePointManager.SecurityProtocol := SecurityProtocolType.Tls12;
    end;


    procedure VerifyFingerPrintsIII(MemberNumber: Code[50]; MemberName: Text; IdentificationNumber: Code[20]; MyGuid: Guid): Boolean
    begin
        if MemberNumber = '' then Error('Please provide the Member Number');
        if MemberName = '' then Error('Please provide the Member Name');
        if IdentificationNumber = '' then Error('Please provide the ID Number');
        if IsNullGuid(MyGuid) then Error('GUID can not be blank');
        // Clear(wSHShell);
        _runModally := false;
        dummyInt := 1;
        _commandLine := '"%CoretecBio%\CT.GUI.exe" MemberName:' + TrimName(MemberName) + ' MemberNumber:' + MemberNumber + ' IdentificationNumber:' + IdentificationNumber + ' AuthenticationType:' + 'VER' + ' Guid:' + Format(MyGuid);
        // Create(wSHShell,true,ISSERVICETIER);
        // wSHShell.Run(_commandLine,dummyInt,_runModally);
        //GenerateToken(MyGuid);
        //STATUS:=GenerateToken(MyGuid);

        //try fetching at this point

        FingerPrintAuthentication.Init;
        FingerPrintAuthentication."Member No." := MemberNumber;
        //FingerPrintAuthentication."Authentication Status":=FingerPrintAuthen;  // IF STATUS=FORMAT(0) THEN FingerPrintAuthentication."Authentication Status":=0;
        //FORMAT(FingerPrintAuthentication."Authentication Status"):=STATUS;
        //EVALUATE(FingerPrintAuthentication."Authentication Status",GenerateToken(MyGuid));
        //FingerPrintAuthentication.VALIDATE("Authentication Status");
        //ERROR('STSTUS %1',STATUS);
        //{IF _runModally=TRUE THEN} END ELSE FingerPrintAuthentication."Authentication Status":=1;
        FingerPrintAuthentication.Guid := MyGuid;
        FingerPrintAuthentication.Insert;

        //STRPOS
        //ImarikaAPI.GenerateToken();
        //checkifmatch('http://192.168.16.241/Biometric/Bioreader.ashx?method=ProcessRequest&identifier=myguid',MemberNumber,MyGuid);
        // Clear(wSHShell);
        //MobileBanking.fingureprintvalidation(MyGuid);
        /*IF GeneralSetUp.GET THEN BEGIN
          IF GeneralSetUp."AGM Date"=TODAY THEN BEGIN
          SavingsAccounts.RESET;
          SavingsAccounts.SETRANGE("Member No.",MemberNumber);
          SavingsAccounts.SETRANGE("Product Type",'SAVINGS');
          IF SavingsAccounts.FIND('-') THEN BEGIN
            AttendanceVerificationDetail.INIT;
            AttendanceVerificationDetail.Date:=TODAY;
            AttendanceVerificationDetail.Name:=SavingsAccounts.Name;
            AttendanceVerificationDetail."Account No.":=SavingsAccounts."No.";
            AttendanceVerificationDetail.Section:=SavingsAccounts."Global Dimension 1 Code";
            AttendanceVerificationDetail."Farm No":=SavingsAccounts."Employer Code";
            AttendanceVerificationDetail.INSERT;
            END;
        END;
        END;
        */

    end;
}

