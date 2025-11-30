#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532075 tableextension70000045 extends "Customer Bank Account" 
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
        CustLedgerEntry.SETRANGE("Customer No.","Customer No.");
        CustLedgerEntry.SETRANGE("Recipient Bank Account",Code);
        CustLedgerEntry.SETRANGE(Open,TRUE);
        IF NOT CustLedgerEntry.ISEMPTY THEN
          ERROR(BankAccDeleteErr);
        IF Customer.GET("Customer No.") AND (Customer."Preferred Bank Account" = Code) THEN BEGIN
          Customer."Preferred Bank Account" := '';
          Customer.MODIFY;
        END;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        CustLedgerEntry.SETRANGE("Customer No.","Customer No.");
        CustLedgerEntry.SETRANGE("Recipient Bank Account",Code);
        IF NOT CustLedgerEntry.ISEMPTY THEN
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
