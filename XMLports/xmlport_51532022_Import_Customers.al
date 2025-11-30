#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532022 "Import Customers"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement(Customer;Customer)
            {
                XmlName = 'Customer';
                fieldelement(a;Customer."No.")
                {
                }
                fieldelement(f;Customer.Name)
                {
                    FieldValidate = no;
                }
                fieldelement(z;Customer."Account Type")
                {
                    FieldValidate = no;
                    MinOccurs = Zero;
                }
                fieldelement(e;Customer."Customer Posting Group")
                {
                    FieldValidate = no;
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
