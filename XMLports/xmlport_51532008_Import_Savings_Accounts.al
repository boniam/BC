#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532008 "Import Savings Accounts"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Savings Accounts";"Savings Accounts")
            {
                XmlName = 'credit';
                fieldelement(a;"Savings Accounts"."No.")
                {
                    FieldValidate = no;
                }
                fieldelement(c;"Savings Accounts"."Member No.")
                {
                    FieldValidate = no;
                }
                fieldelement(d;"Savings Accounts"."Product Type")
                {
                }
                fieldelement(b;"Savings Accounts".Name)
                {
                    FieldValidate = no;
                }
                fieldelement(e;"Savings Accounts"."Product Category")
                {
                }
                fieldelement(f;"Savings Accounts"."Customer Posting Group")
                {
                }
                fieldelement(g;"Savings Accounts".Status)
                {
                }
                fieldelement(h;"Savings Accounts"."Loan Disbursement Account")
                {
                }
            }
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }
}
