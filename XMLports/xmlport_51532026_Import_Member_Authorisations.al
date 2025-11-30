#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532026 "Import Member Authorisations"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Member Authorizations";"Member Authorizations")
            {
                XmlName = 'Customer';
                fieldelement(a;"Member Authorizations"."Entry No")
                {
                }
                fieldelement(f;"Member Authorizations"."Account No")
                {
                    FieldValidate = no;
                }
                fieldelement(z;"Member Authorizations".Names)
                {
                    FieldValidate = no;
                    MinOccurs = Zero;
                }
                fieldelement(b;"Member Authorizations"."ID Number")
                {
                    MinOccurs = Zero;
                }
                fieldelement(c;"Member Authorizations"."Make Withdrawals")
                {
                    MinOccurs = Zero;
                }
                fieldelement(d;"Member Authorizations"."Apply Loans")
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
