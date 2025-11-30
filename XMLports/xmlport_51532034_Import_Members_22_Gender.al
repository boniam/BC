#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532034 "Import Members 22 Gender"
{
    Format = VariableText;

    schema
    {
        textelement(root)
        {
            tableelement("Md gender";"Md gender")
            {
                XmlName = 'tabel';
                fieldelement(a;"Md gender"."Member No.")
                {
                    FieldValidate = no;
                }
                fieldelement(b;"Md gender".Gender)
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
