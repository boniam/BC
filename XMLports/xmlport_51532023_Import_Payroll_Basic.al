#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532023 "Import Payroll Basic"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("PR Salary Card";"PR Salary Card")
            {
                AutoUpdate = true;
                XmlName = 'Customer';
                fieldelement(a;"PR Salary Card"."Employee Code")
                {
                }
                fieldelement(f;"PR Salary Card"."Basic Pay")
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
