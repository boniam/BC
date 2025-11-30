#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532280 pageextension70000152 extends "CRM Connection Setup"
{
    layout
    {

        //Unsupported feature: Property Deletion (Editable) on "Password(Control 7)".


        //Unsupported feature: Code Modification on ""Is Enabled"(Control 11).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        IsEditable := NOT "Is Enabled";
        IF ConnectionEnabled AND "Is Enabled" THEN
          EXIT;
        #4..14
          IF ("Server Address" = '') OR ("User Name" = '') OR (NOT HasPassword) THEN
            ERROR(DetailsMissingErr);

          IF NOT TestConnection THEN
            ERROR(ConnectionErr,CRMIntegrationManagement.GetLastErrorMessage);

          RegisterUserConnection;

          // Connection is valid and registered
          MODIFY(TRUE);
        #25..37

        UpdateIsEnabledState;
        RefreshData;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..17
          RegisterConnection;
          IF NOT TestConnection THEN BEGIN
            UnregisterConnection;
            ERROR(ConnectionErr,GETLASTERRORTEXT);
          END;

          IF "Is User Mapping Required" THEN BEGIN
            UnregisterConnection;
            RegisterUserConnection;
          END;
        #22..40
        */
        //end;


        //Unsupported feature: Code Insertion (VariableCollection) on "NAVURL(Control 16).OnValidate".

        //trigger (Variable: CRMIntegrationManagement)()
        //Parameters and return type have not been exported.
        //begin
        /*
        */
        //end;

        //Unsupported feature: Property Deletion (Editable) on "NAVURL(Control 16)".

    }

    var
    //TODO CRMIntegrationManagement: Codeunit "CRM Integration Management";

    var
    //TODO CRMIntegrationManagement: Codeunit "CRM Integration Management";


    //Unsupported feature: Property Modification (TextConstString) on "SynchronizeModifiedQst(Variable 1038)".

    //var
    //>>>> ORIGINAL VALUE:
    //SynchronizeModifiedQst : ENU=This will synchronize all modified records in all Integration Table Mappings.\\Do you want to continue?;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //SynchronizeModifiedQst : ENU=This will syncrhronize all modified records in all Integration Table Mappings.\\Do you want to continue?;
    //Variable type has not been exported.


    //Unsupported feature: Code Modification on "OnAfterGetRecord".

    //trigger OnAfterGetRecord()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    IF HasPassword THEN
      NewPassword := 'Password Dots';
    RefreshData;
    CurrPageIsEditable := CurrPage.EDITABLE;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    IF HasPassword THEN
      NewPassword := 'Password Dots';
    */
    //end;


    //Unsupported feature: Code Insertion (VariableCollection) on "OnClosePage".

    //trigger (Variable: CRMIntegrationManagement)()
    //Parameters and return type have not been exported.
    //begin
    /*
    */
    //end;


    //Unsupported feature: Code Modification on "OnClosePage".

    //trigger OnClosePage()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    CRMIntegrationManagement.ClearState;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    CRMIntegrationManagement.Clear;
    */
    //end;


    //Unsupported feature: Code Modification on "OnOpenPage".

    //trigger OnOpenPage()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    IF NOT GET THEN BEGIN
      INIT;
      INSERT;
    END;

    UpdateIsEnabledState;
    IF NOT ConnectionEnabled THEN
      EXIT;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..8

    RefreshData;
    */
    //end;

    //Unsupported feature: Variable Insertion (Variable: CRMIntegrationManagement) (VariableCollection) on "RefreshFromCRMConnectionInformation(PROCEDURE 1)".


    //Unsupported feature: Variable Insertion (Variable: TempCRMConnectionSetup) (VariableCollection) on "PerformTestConnection(PROCEDURE 9)".


    //Unsupported feature: Variable Insertion (Variable: CRMIntegrationManagement) (VariableCollection) on "PerformTestConnection(PROCEDURE 9)".


    //Unsupported feature: Variable Insertion (Variable: ErrorObject) (VariableCollection) on "PerformTestConnection(PROCEDURE 9)".


    //Unsupported feature: Variable Insertion (Variable: ConnectionName) (VariableCollection) on "PerformTestConnection(PROCEDURE 9)".



    //Unsupported feature: Code Modification on "PerformTestConnection(PROCEDURE 9)".

    //procedure PerformTestConnection();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    IF ("User Name" = '') OR (NewPassword = '') OR ("Server Address" = '') THEN
      ERROR(DetailsMissingErr);

    CRMIntegrationManagement.ClearState;

    IF NOT TestConnection THEN
      ERROR(ConnectionErr,CRMIntegrationManagement.GetLastErrorMessage);

    RegisterUserConnection;

    IF "Is User Mapping Required" THEN
      IF NOT IsCurrentUserMappedToCrmSystemUser THEN BEGIN
        MESSAGE(ConnectionSuccessNotEnabledForCurrentUserMsg,USERID);
        EXIT;
      END;

    MESSAGE(ConnectionSuccessMsg);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
    CreateTempNoDelegateConnection(TempCRMConnectionSetup);
    ConnectionName := FORMAT(CREATEGUID);
    TempCRMConnectionSetup.RegisterConnectionWithName(ConnectionName);
    SETDEFAULTTABLECONNECTION(TABLECONNECTIONTYPE::CRM,ConnectionName,TRUE);
    CRMIntegrationManagement.Clear;

    IF NOT TestConnection THEN BEGIN
      TempCRMConnectionSetup.UnregisterConnection;
      ErrorObject := GETLASTERROROBJECT;
      IF STRPOS(ErrorObject.GetType.Name,'NavCrmException') > 0 THEN
        IF NOT ISNULL(ErrorObject.InnerException) THEN
          ERROR(ConnectionErr,ErrorObject.InnerException.Message);
      ERROR(ConnectionErr,GETLASTERRORTEXT);
    END;
    #10..16
    TempCRMConnectionSetup.UnregisterConnectionWithName(ConnectionName);
    MESSAGE(ConnectionSuccessMsg);
    */
    //end;
}
