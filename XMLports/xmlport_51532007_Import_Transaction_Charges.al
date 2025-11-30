#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532007 "Import Transaction Charges"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Transaction Charges";"Transaction Charges")
            {
                XmlName = 'credit';
                fieldelement(a;"Transaction Charges"."Transaction Type")
                {
                    FieldValidate = no;
                }
                fieldelement(c;"Transaction Charges"."Charge Code")
                {
                    FieldValidate = no;
                }
                fieldelement(d;"Transaction Charges".Description)
                {
                    FieldValidate = no;
                }
                fieldelement(b;"Transaction Charges"."Charge Amount")
                {
                    FieldValidate = no;
                    MinOccurs = Zero;
                }
                fieldelement(e;"Transaction Charges"."G/L Account")
                {
                    FieldValidate = no;
                }
                fieldelement(f;"Transaction Charges"."Minimum Amount")
                {
                    FieldValidate = no;
                }
                fieldelement(g;"Transaction Charges"."Maximum Amount")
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
