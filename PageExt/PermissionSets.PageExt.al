#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532393 pageextension70000265 extends "Permission Sets" 
{

    //Unsupported feature: Code Modification on "OnDeleteRecord".

    //trigger OnDeleteRecord(): Boolean
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IF NOT ISNULLGUID("App ID") THEN
          ERROR(AlterAppPermSetErr);

        PermissionSet.GET("Role ID");
        PermissionSet.DELETE;
        PermissionEditable := ISNULLGUID("App ID");
        CurrPage.UPDATE;
        EXIT(FALSE); // Causes UI to stop processing the action - we handled it manually
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..6
        EXIT(FALSE); // Causes UI to stop processing the action - we handled it manually
        */
    //end;
}
