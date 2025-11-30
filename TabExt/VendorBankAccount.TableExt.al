#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532076 tableextension70000046 extends "Vendor Bank Account" 
{
    fields
    {

        //Unsupported feature: Property Modification (Data type) on "County(Field 18)".

    }

    //Unsupported feature: Code Modification on "OnDelete".

    //trigger OnDelete()
    //>>>> ORIGINAL CODE:
    //begin
        /*
        VendorLedgerEntry.SETRANGE("Vendor No.","Vendor No.");
        VendorLedgerEntry.SETRANGE("Recipient Bank Account",Code);
        VendorLedgerEntry.SETRANGE(Open,TRUE);
        IF NOT VendorLedgerEntry.ISEMPTY THEN
          ERROR(BankAccDeleteErr);
        IF Vendor.GET("Vendor No.") AND (Vendor."Preferred Bank Account" = Code) THEN BEGIN
          Vendor."Preferred Bank Account" := '';
          Vendor.MODIFY;
        END;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        VendorLedgerEntry.SETRANGE("Vendor No.","Vendor No.");
        VendorLedgerEntry.SETRANGE("Recipient Bank Account",Code);
        IF NOT VendorLedgerEntry.ISEMPTY THEN
          ERROR(BankAccDeleteErr);
        */
    //end;


    //Unsupported feature: Property Modification (TextConstString) on "BankAccDeleteErr(Variable 1002)".

    //var
        //>>>> ORIGINAL VALUE:
        //BankAccDeleteErr : ENU=You cannot delete this bank account because there are one or more open ledger entries associated with the bank account.;
        //Variable type has not been exported.
        //>>>> MODIFIED VALUE:
        //BankAccDeleteErr : ENU=You cannot delete this bank account because there are one or more ledger entries associated with the bank account.;
        //Variable type has not been exported.
}
