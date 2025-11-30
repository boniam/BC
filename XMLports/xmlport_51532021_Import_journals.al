#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532021 "Import journals"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Gen. Journal Line";"Gen. Journal Line")
            {
                XmlName = 'gl';
                fieldelement(a;"Gen. Journal Line"."Journal Template Name")
                {
                    FieldValidate = no;
                }
                fieldelement(e;"Gen. Journal Line"."Line No.")
                {
                    FieldValidate = no;
                }
                fieldelement(z;"Gen. Journal Line"."Account Type")
                {
                    FieldValidate = no;
                    MinOccurs = Zero;
                }
                fieldelement(b;"Gen. Journal Line"."Account No.")
                {
                }
                fieldelement(d;"Gen. Journal Line"."Posting Date")
                {
                }
                fieldelement(e;"Gen. Journal Line"."Document No.")
                {
                }
                fieldelement(f;"Gen. Journal Line".Description)
                {
                }
                fieldelement(g;"Gen. Journal Line"."Bal. Account Type")
                {
                }
                fieldelement(h;"Gen. Journal Line".Amount)
                {
                }
                fieldelement(i;"Gen. Journal Line"."Bal. Account No.")
                {
                }
                fieldelement(j;"Gen. Journal Line"."Transaction Type")
                {
                }
                fieldelement(k;"Gen. Journal Line"."Loan No")
                {
                }
                fieldelement(l;"Gen. Journal Line"."Journal Batch Name")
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
