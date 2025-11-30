#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532020 "Import Savings"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Savings Accounts";"Savings Accounts")
            {
                AutoUpdate = true;
                XmlName = 'Savings';
                fieldelement(a;"Savings Accounts"."No.")
                {
                }
                fieldelement(z;"Savings Accounts".Name)
                {
                    FieldValidate = no;
                    MinOccurs = Zero;
                }
                fieldelement(b;"Savings Accounts"."Search Name")
                {
                }
                fieldelement(d;"Savings Accounts"."Product Type")
                {
                }
                fieldelement(e;"Savings Accounts"."Member No.")
                {
                }
                fieldelement(f;"Savings Accounts"."Product Name")
                {
                }
                fieldelement(g;"Savings Accounts"."Customer Posting Group")
                {
                }
                fieldelement(h;"Savings Accounts".Status)
                {
                }
                fieldelement(i;"Savings Accounts"."Product Category")
                {
                }
                fieldelement(j;"Savings Accounts"."Loan Disbursement Account")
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
