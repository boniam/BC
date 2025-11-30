#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532027 "Import Loan Categorizations"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("SASRA Categorization";"SASRA Categorization")
            {
                AutoUpdate = true;
                XmlName = 'Categorization';
                fieldelement(a;"SASRA Categorization"."Loan No.")
                {
                }
                fieldelement(f;"SASRA Categorization"."Loans Category-SASRA")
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
