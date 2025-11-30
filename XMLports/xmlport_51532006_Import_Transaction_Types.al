#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532006 "Import Transaction Types"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Transaction Types";"Transaction Types")
            {
                XmlName = 'credit';
                fieldelement(a;"Transaction Types".Code)
                {
                    FieldValidate = no;
                }
                fieldelement(c;"Transaction Types".Description)
                {
                    FieldValidate = no;
                }
                fieldelement(d;"Transaction Types".Type)
                {
                    FieldValidate = no;
                }
                fieldelement(b;"Transaction Types"."Product Type")
                {
                    FieldValidate = no;
                    MinOccurs = Zero;
                }
                fieldelement(e;"Transaction Types"."Default Mode")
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
