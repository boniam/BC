#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532025 "Import Next of Kin"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Next of KIN";"Next of KIN")
            {
                XmlName = 'Customer';
                fieldelement(a;"Next of KIN"."Entry No.")
                {
                }
                fieldelement(f;"Next of KIN"."Account No")
                {
                    FieldValidate = no;
                }
                fieldelement(z;"Next of KIN".Name)
                {
                    FieldValidate = no;
                    MinOccurs = Zero;
                }
                fieldelement(b;"Next of KIN".Address)
                {
                    MinOccurs = Zero;
                }
                fieldelement(c;"Next of KIN"."ID No.")
                {
                    MinOccurs = Zero;
                }
                fieldelement(d;"Next of KIN".Relationship)
                {
                    FieldValidate = no;
                }
                fieldelement(e;"Next of KIN"."%Allocation")
                {
                    FieldValidate = no;
                }
                fieldelement(f;"Next of KIN".Telephone)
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
