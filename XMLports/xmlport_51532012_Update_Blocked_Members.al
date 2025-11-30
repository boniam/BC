#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532012 "Update Blocked Members"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement(Members;Members)
            {
                AutoUpdate = true;
                XmlName = 'Members';
                fieldelement(a;Members."No.")
                {
                }
                fieldelement(z;Members.Status)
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
