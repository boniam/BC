#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532010 "Import HR Payroll Data"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("PR Salary Card";"PR Salary Card")
            {
                AutoUpdate = true;
                XmlName = 'credit';
                fieldelement(a;"PR Salary Card"."Employee Code")
                {
                    FieldValidate = no;
                }
                fieldelement(c;"PR Salary Card"."Basic Pay")
                {
                    FieldValidate = no;
                }
                fieldelement(d;"PR Salary Card"."Pays NSSF")
                {
                }
                fieldelement(b;"PR Salary Card"."Pays NHIF")
                {
                    FieldValidate = no;
                }
                fieldelement(e;"PR Salary Card"."Pays PAYE")
                {
                    FieldValidate = no;
                }
                fieldelement(f;"PR Salary Card"."Bank Account Number")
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
