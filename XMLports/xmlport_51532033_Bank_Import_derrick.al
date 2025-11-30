#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532033 "Bank Import derrick"
{
    Format = VariableText;

    schema
    {
        textelement(root)
        {
            tableelement("Gen. Journal Line";"Gen. Journal Line")
            {
                XmlName = 'General';
                fieldelement(a;"Gen. Journal Line"."Line No.")
                {
                }
                fieldelement(aa;"Gen. Journal Line"."Posting Date")
                {
                }
                fieldelement(ba;"Gen. Journal Line"."Journal Template Name")
                {
                }
                fieldelement(c;"Gen. Journal Line"."Journal Batch Name")
                {
                }
                fieldelement(d;"Gen. Journal Line"."Document No.")
                {
                }
                fieldelement(e;"Gen. Journal Line"."Account Type")
                {
                }
                fieldelement(f;"Gen. Journal Line"."Account No.")
                {
                }
                fieldelement(g;"Gen. Journal Line".Description)
                {
                }
                fieldelement(h;"Gen. Journal Line".Amount)
                {
                }
                fieldelement(i;"Gen. Journal Line"."Shortcut Dimension 1 Code")
                {
                }
                fieldelement(j;"Gen. Journal Line"."Shortcut Dimension 2 Code")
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
