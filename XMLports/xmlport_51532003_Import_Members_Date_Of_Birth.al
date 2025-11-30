#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532003 "Import Members Date Of Birth"
{
    Format = VariableText;

    schema
    {
        textelement(root)
        {
            tableelement("Update Member Details";"Update Member Details")
            {
                XmlName = 'tabel';
                fieldelement(a;"Update Member Details"."Member No.")
                {
                    FieldValidate = no;
                }
                fieldelement(b;"Update Member Details"."Date Of Birth")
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
