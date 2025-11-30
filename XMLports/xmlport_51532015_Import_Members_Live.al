#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532015 "Import Members Live"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement(Members;Members)
            {
                XmlName = 'Members';
                fieldelement(a;Members."No.")
                {
                }
                fieldelement(b;Members."First Name")
                {
                    FieldValidate = no;
                }
                fieldelement(c;Members."Second Name")
                {
                    FieldValidate = no;
                }
                fieldelement(d;Members."Last Name")
                {
                    FieldValidate = no;
                }
                fieldelement(e;Members.Name)
                {
                    FieldValidate = no;
                }
                fieldelement(f;Members."Search Name")
                {
                    FieldValidate = no;
                }
                fieldelement(g;Members."Global Dimension 1 Code")
                {
                }
                fieldelement(h;Members."Global Dimension 2 Code")
                {
                    FieldValidate = no;
                }
                fieldelement(s;Members."Post Code")
                {
                }
                fieldelement(u;Members.Status)
                {
                }
                fieldelement(i;Members."Date of Birth")
                {
                    FieldValidate = no;
                    MinOccurs = Zero;
                }
                fieldelement(q;Members."Payroll/Staff No./Farm No.")
                {
                    FieldValidate = no;
                }
                fieldelement(j;Members."ID No.")
                {
                    FieldValidate = no;
                }
                fieldelement(k;Members."Mobile Phone No")
                {
                    FieldValidate = no;
                }
                fieldelement(l;Members."Marital Status")
                {
                }
                fieldelement(r;Members."Member Category")
                {
                }
                fieldelement(t;Members."Member Segment")
                {
                }
                fieldelement(x;Members."Group Account")
                {
                }
                fieldelement(v;Members."Group Type")
                {
                }
                fieldelement(w;Members."Single Party/Multiple")
                {
                }
                fieldelement(z;Members.Gender)
                {
                    FieldValidate = no;
                    MinOccurs = Zero;
                }
                fieldelement(aa;Members."Registration Date")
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
