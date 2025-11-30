#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532045 tableextension70000015 extends "Electronic Document Format" 
{
    fields
    {
        modify("Codeunit ID")
        {
            TableRelation = AllObj."Object ID" where ("Object Type"=const(Codeunit));
        }
    }

    //Unsupported feature: ReturnValue Insertion (ReturnValue: <Blank>) (ReturnValueCollection) on "SendElectronically(PROCEDURE 1)".


    //Unsupported feature: Variable Insertion (Variable: TempNameValueBuffer) (VariableCollection) on "SendElectronically(PROCEDURE 1)".


    //Unsupported feature: Code Modification on "SendElectronically(PROCEDURE 1)".

    //procedure SendElectronically();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        GetDocumentUsage(DocumentUsage,DocumentVariant);

        IF NOT ElectronicDocumentFormat.GET(ElectronicFormat,DocumentUsage) THEN
          ERROR(STRSUBSTNO(NonExistingDocumentFormatErr,ElectronicFormat,FORMAT(DocumentUsage)));

        RecRef.GETTABLE(DocumentVariant);

        RecordExportBuffer.LOCKTABLE;
        IF RecRef.FINDSET THEN
          REPEAT
            CLEAR(RecordExportBuffer);
            RecordExportBuffer.RecordID := RecRef.RECORDID;
            RecordExportBuffer.ClientFileName :=
              GetAttachmentFileName(ElectronicDocumentFormat.GetDocumentNo(RecRef),GetDocumentType(RecRef),'xml');
            RecordExportBuffer.ZipFileName :=
              GetAttachmentFileName(ElectronicDocumentFormat.GetDocumentNo(RecRef),GetDocumentType(RecRef),'zip');
            RecordExportBuffer.INSERT(TRUE);
            IF StartID = 0 THEN
              StartID := RecordExportBuffer.ID;
            EndID := RecordExportBuffer.ID;
          UNTIL RecRef.NEXT = 0;

        RecordExportBuffer.SETRANGE(ID,StartID,EndID);
        IF RecordExportBuffer.FINDSET THEN
          REPEAT
            ErrorMessage.SetContext(RecordExportBuffer);
            ErrorMessage.ClearLog;

            CODEUNIT.RUN(ElectronicDocumentFormat."Codeunit ID",RecordExportBuffer);

            TempErrorMessage.CopyFromContext(RecordExportBuffer);
            ErrorMessage.ClearLog; // Clean up

            IF RecordExportBuffer.ServerFilePath = '' THEN
              IsMissingServerFile := TRUE;
          UNTIL RecordExportBuffer.NEXT = 0;

        // Display errors in case anything went wrong.
        TempErrorMessage.ShowErrorMessages(TRUE);
        IF IsMissingServerFile THEN
          ERROR(ElectronicDocumentNotCreatedErr);

        IF RecordExportBuffer.COUNT > 1 THEN BEGIN
          ServerFilePath := COPYSTR(FileManagement.CreateZipArchiveObject,1,250);
          ClientFileName := COPYSTR(RecordExportBuffer.ZipFileName,1,250);
          RecordExportBuffer.FINDSET;
          REPEAT
            FileManagement.AddFileToZipArchive(RecordExportBuffer.ServerFilePath,RecordExportBuffer.ClientFileName);
          UNTIL RecordExportBuffer.NEXT = 0;
          FileManagement.CloseZipArchive;
        END ELSE
          IF RecordExportBuffer.FINDFIRST THEN BEGIN
            ServerFilePath := RecordExportBuffer.ServerFilePath;
            ClientFileName := RecordExportBuffer.ClientFileName;
          END;

        RecordExportBuffer.DELETEALL;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..5
        TempNameValueBuffer.INIT;
        TempNameValueBuffer.Name := GetDocumentNo(DocumentVariant);
        TempNameValueBuffer.INSERT;

        CODEUNIT.RUN(ElectronicDocumentFormat."Codeunit ID",TempNameValueBuffer);

        // Refresh the variant
        RecRef.GETTABLE(DocumentVariant);
        RecRef.FIND;
        DocumentVariant := RecRef;

        IF TempNameValueBuffer.Value = '' THEN
          ERROR(ElectronicDocumentNotCreatedErr);

        EXIT(TempNameValueBuffer.Value);
        */
    //end;

    //Unsupported feature: Variable Insertion (Variable: CustMembr) (VariableCollection) on "GetDocumentNo(PROCEDURE 7)".



    //Unsupported feature: Code Modification on "GetDocumentNo(PROCEDURE 7)".

    //procedure GetDocumentNo();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IF DocumentVariant.ISRECORD THEN
          DocumentRecordRef.GETTABLE(DocumentVariant)
        ELSE
          IF DocumentVariant.ISRECORDREF THEN
            DocumentRecordRef := DocumentVariant;

        CASE DocumentRecordRef.NUMBER OF
          DATABASE::"Sales Invoice Header":
            BEGIN
        #10..34
              SalesHeader := DocumentVariant;
              EXIT(SalesHeader."No.");
            END;
          ELSE
            ERROR(STRSUBSTNO(UnSupportedTableTypeErr,DocumentRecordRef.CAPTION));
        END;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        DocumentRecordRef.GETTABLE(DocumentVariant);
        #7..37
          //
          DATABASE::Members:
              BEGIN
                CustMembr := DocumentVariant;
                EXIT(CustMembr."No.");
              END;
        #38..40
        */
    //end;

    //Unsupported feature: Variable Insertion (Variable: AllObj) (VariableCollection) on "CheckCodeunitExist(PROCEDURE 8)".



    //Unsupported feature: Code Modification on "CheckCodeunitExist(PROCEDURE 8)".

    //procedure CheckCodeunitExist();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        AllObjWithCaption.GET(AllObjWithCaption."Object Type"::Codeunit,"Codeunit ID");
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        AllObj.GET(AllObj."Object Type"::Codeunit,"Codeunit ID");
        */
    //end;

    //Unsupported feature: Deletion (ParameterCollection) on "SendElectronically(PROCEDURE 1).ServerFilePath(Parameter 1008)".


    //Unsupported feature: Deletion (ParameterCollection) on "SendElectronically(PROCEDURE 1).ClientFileName(Parameter 1009)".


    //Unsupported feature: Property Insertion (AsVar) on "SendElectronically(PROCEDURE 1).DocumentVariant(Parameter 1000)".


    //Unsupported feature: Deletion (VariableCollection) on "SendElectronically(PROCEDURE 1).RecordExportBuffer(Variable 1002)".


    //Unsupported feature: Deletion (VariableCollection) on "SendElectronically(PROCEDURE 1).TempErrorMessage(Variable 1011)".


    //Unsupported feature: Deletion (VariableCollection) on "SendElectronically(PROCEDURE 1).ErrorMessage(Variable 1012)".


    //Unsupported feature: Deletion (VariableCollection) on "SendElectronically(PROCEDURE 1).StartID(Variable 1006)".


    //Unsupported feature: Deletion (VariableCollection) on "SendElectronically(PROCEDURE 1).EndID(Variable 1007)".


    //Unsupported feature: Deletion (VariableCollection) on "SendElectronically(PROCEDURE 1).IsMissingServerFile(Variable 1010)".


    //Unsupported feature: Deletion (VariableCollection) on "CheckCodeunitExist(PROCEDURE 8).AllObjWithCaption(Variable 1000)".

}
