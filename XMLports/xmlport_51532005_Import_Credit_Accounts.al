#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532005 "Import Credit Accounts"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Credit Accounts";"Credit Accounts")
            {
                XmlName = 'credit';
                fieldelement(a;"Credit Accounts"."No.")
                {
                    FieldValidate = no;
                }
                fieldelement(c;"Credit Accounts"."Member No.")
                {
                    FieldValidate = no;
                }
                fieldelement(d;"Credit Accounts"."Product Type")
                {
                }
                fieldelement(b;"Credit Accounts".Name)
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
