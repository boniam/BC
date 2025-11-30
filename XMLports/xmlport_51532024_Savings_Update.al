#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532024 "Savings Update"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Savings Accounts";"Savings Accounts")
            {
                AutoUpdate = true;
                RequestFilterFields = "Member No.","Product Type","Loan Disbursement Account";
                XmlName = 'Customer';
                fieldelement(a;"Savings Accounts"."No.")
                {
                }
                fieldelement(f;"Savings Accounts"."Product Name")
                {
                    FieldValidate = no;
                }
                fieldelement(z;"Savings Accounts"."Loan Disbursement Account")
                {
                    FieldValidate = no;
                    MinOccurs = Zero;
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
