#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532009 "Import HR Employees"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("HR Employees";"HR Employees")
            {
                XmlName = 'credit';
                fieldelement(a;"HR Employees"."No.")
                {
                    FieldValidate = no;
                }
                fieldelement(c;"HR Employees"."First Name")
                {
                    FieldValidate = no;
                }
                fieldelement(d;"HR Employees"."Middle Name")
                {
                }
                fieldelement(b;"HR Employees"."Last Name")
                {
                    FieldValidate = no;
                }
                fieldelement(e;"HR Employees"."Postal Address")
                {
                    FieldValidate = no;
                }
                fieldelement(f;"HR Employees"."Residential Address")
                {
                    FieldValidate = no;
                }
                fieldelement(g;"HR Employees".City)
                {
                    FieldValidate = no;
                }
                fieldelement(h;"HR Employees"."Post Code")
                {
                    FieldValidate = no;
                }
                fieldelement(i;"HR Employees".County)
                {
                    FieldValidate = no;
                }
                fieldelement(j;"HR Employees"."Cellular Phone Number")
                {
                    FieldValidate = no;
                }
                fieldelement(k;"HR Employees"."E-Mail")
                {
                    FieldValidate = no;
                }
                fieldelement(l;"HR Employees"."ID Number")
                {
                    FieldValidate = no;
                }
                fieldelement(m;"HR Employees".Gender)
                {
                    FieldValidate = no;
                }
                fieldelement(n;"HR Employees".Status)
                {
                    FieldValidate = no;
                }
                fieldelement(o;"HR Employees".Title)
                {
                    FieldValidate = no;
                }
                fieldelement(p;"HR Employees"."Full / Part Time")
                {
                    FieldValidate = no;
                }
                fieldelement(q;"HR Employees"."Marital Status")
                {
                    FieldValidate = no;
                }
                fieldelement(ac;"HR Employees"."Ethnic Origin")
                {
                }
                fieldelement(r;"HR Employees"."Driving Licence")
                {
                    FieldValidate = no;
                }
                fieldelement(s;"HR Employees".Disabled)
                {
                    FieldValidate = no;
                }
                fieldelement(u;"HR Employees"."Health Assesment?")
                {
                    FieldValidate = no;
                }
                fieldelement(v;"HR Employees"."Date Of Birth")
                {
                    FieldValidate = no;
                }
                fieldelement(w;"HR Employees"."Allow Overtime")
                {
                    FieldValidate = no;
                }
                fieldelement(x;"HR Employees"."PIN No.")
                {
                    FieldValidate = no;
                }
                fieldelement(y;"HR Employees"."NSSF No.")
                {
                    FieldValidate = no;
                }
                fieldelement(z;"HR Employees"."NHIF No.")
                {
                    FieldValidate = no;
                }
                fieldelement(aa;"HR Employees"."Posting Group")
                {
                    FieldValidate = no;
                }
                fieldelement(ab;"HR Employees"."Bank Account Number")
                {
                    FieldValidate = no;
                }
                fieldelement(ac;"HR Employees"."Global Dimension 1 Code")
                {
                }
                fieldelement(ad;"HR Employees"."Global Dimension 2 Code")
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
