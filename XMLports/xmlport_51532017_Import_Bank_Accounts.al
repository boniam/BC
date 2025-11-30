#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532017 "Import Bank Accounts"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Bank Account";"Bank Account")
            {
                AutoUpdate = true;
                XmlName = 'Members';
                fieldelement(a;"Bank Account"."No.")
                {
                }
                fieldelement(z;"Bank Account".Name)
                {
                    FieldValidate = no;
                    MinOccurs = Zero;
                }
                fieldelement(b;"Bank Account"."Bank Type")
                {
                }
                fieldelement(d;"Bank Account"."Bank Acc. Posting Group")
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
