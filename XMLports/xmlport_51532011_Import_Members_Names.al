#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532011 "Import Members Names"
{
    Format = VariableText;

    schema
    {
        textelement(root)
        {
            tableelement(Members;Members)
            {
                AutoUpdate = true;
                XmlName = 'tabel';
                fieldelement(a;Members."No.")
                {
                    FieldValidate = no;
                }
                fieldelement(b;Members.Name)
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
