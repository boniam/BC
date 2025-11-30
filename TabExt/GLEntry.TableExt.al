#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532035 tableextension70000005 extends "G/L Entry"
{
    fields
    {
        modify("Bal. Account Type")
        {
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset,IC Partner,Savings,Credit';

            //Unsupported feature: Property Modification (OptionString) on ""Bal. Account Type"(Field 51)".

        }
        modify("Source Type")
        {
            OptionCaption = ' ,Customer,Vendor,Bank Account,Fixed Asset,Savings,Credit';

            //Unsupported feature: Property Modification (OptionString) on ""Source Type"(Field 57)".

        }
        modify("Source No.")
        {
            TableRelation = if ("Source Type" = const(Customer)) Customer
            else if ("Source Type" = const(Vendor)) Vendor
            else if ("Source Type" = const("Bank Account")) "Bank Account"
            else if ("Source Type" = const("Fixed Asset")) "Fixed Asset";
            //TODO else if ("Source Type" = const(Savings)) "Savings Accounts"
            //TODO else if ("Source Type" = const(Credit)) "Credit Accounts";
        }

        //Unsupported feature: Code Modification on ""User ID"(Field 27).OnLookup".

        //trigger OnLookup(var Text: Text): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        UserMgt.DisplayUserInformation("User ID");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        //UserMgt.DisplayUserInformation("User ID");
        */
        //end;
        field(39005600; "Grant No"; Code[20])
        {
        }
        field(39005601; "Purch. Order No."; Code[20])
        {
        }
        field(39005602; "Close Year Entry"; Boolean)
        {
            Editable = false;
        }
    }
}
