#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532092 tableextension70000062 extends Contact 
{

    //Unsupported feature: Property Modification (Permissions) on "Contact(Table 5050)".

    fields
    {

        //Unsupported feature: Property Modification (Data type) on "County(Field 92)".

    }

    //Unsupported feature: Code Modification on "CreateCustomer(PROCEDURE 3)".

    //procedure CreateCustomer();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        TESTFIELD("Company No.");
        RMSetup.GET;
        RMSetup.TESTFIELD("Bus. Rel. Code for Customers");
        #4..35
        Cust.MODIFY;

        IF CustTemplate.Code <> '' THEN BEGIN
          Cust."Territory Code" := CustTemplate."Territory Code";
          Cust."Currency Code" := CustTemplate."Currency Code";
          Cust."Country/Region Code" := CustTemplate."Country/Region Code";
          Cust."Customer Posting Group" := CustTemplate."Customer Posting Group";
          Cust."Customer Price Group" := CustTemplate."Customer Price Group";
          IF CustTemplate."Invoice Disc. Code" <> '' THEN
            Cust."Invoice Disc. Code" := CustTemplate."Invoice Disc. Code";
          Cust."Customer Disc. Group" := CustTemplate."Customer Disc. Group";
          Cust."Allow Line Disc." := CustTemplate."Allow Line Disc.";
          Cust."Gen. Bus. Posting Group" := CustTemplate."Gen. Bus. Posting Group";
        #49..69
        UpdateQuotes(Cust);
        CampaignMgt.ConverttoCustomer(Rec,Cust);
        MESSAGE(Text009,Cust.TABLECAPTION,Cust."No.");
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..38
          Cust."Territory Code" := "Territory Code";
          Cust."Currency Code" := ContComp."Currency Code";
          Cust."Country/Region Code" := "Country/Region Code";
          Cust."Customer Posting Group" := CustTemplate."Customer Posting Group";
          Cust."Customer Price Group" := CustTemplate."Customer Price Group";
          Cust."Invoice Disc. Code" := CustTemplate."Invoice Disc. Code";
        #46..72
        */
    //end;

    local procedure AddText(Text: Text[249]): Text[250]
    begin
        if Text <> '' then
          exit(Text + ' ');
    end;

    //Unsupported feature: Property Deletion (DrillDownPageID).

}
