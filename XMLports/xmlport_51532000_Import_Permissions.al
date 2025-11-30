#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532000 "Import Permissions"
{
    Format = VariableText;

    schema
    {
        textelement(root)
        {
            tableelement("Permission Set";"Permission Set")
            {
                XmlName = 'tabel';
                fieldelement(a;"Permission Set"."Role ID")
                {
                    FieldValidate = no;
                }
                fieldelement(b;"Permission Set".Name)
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
