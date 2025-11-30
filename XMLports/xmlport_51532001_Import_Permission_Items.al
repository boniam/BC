#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532001 "Import Permission Items"
{
    Format = VariableText;

    schema
    {
        textelement(root)
        {
            tableelement(Permission;Permission)
            {
                XmlName = 'tabel';
                fieldelement(a;Permission."Role ID")
                {
                    FieldValidate = no;
                }
                fieldelement(b;Permission."Role Name")
                {
                    FieldValidate = no;
                }
                fieldelement(d;Permission."Object Type")
                {
                    FieldValidate = no;
                }
                fieldelement(s;Permission."Object ID")
                {
                    FieldValidate = no;
                }
                fieldelement(u;Permission."Object Name")
                {
                    FieldValidate = no;
                }
                fieldelement(v;Permission."Read Permission")
                {
                    FieldValidate = no;
                }
                fieldelement(p;Permission."Insert Permission")
                {
                    FieldValidate = no;
                }
                fieldelement(l;Permission."Modify Permission")
                {
                    FieldValidate = no;
                }
                fieldelement(w;Permission."Delete Permission")
                {
                    FieldValidate = no;
                }
                fieldelement(ab;Permission."Execute Permission")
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
