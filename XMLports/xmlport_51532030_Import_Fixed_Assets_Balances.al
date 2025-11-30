#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532030 "Import Fixed Assets Balances"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("FA Journal Line";"FA Journal Line")
            {
                XmlName = 'balances';
                fieldelement(a;"FA Journal Line"."Journal Template Name")
                {
                }
                fieldelement(b;"FA Journal Line"."Journal Batch Name")
                {
                }
                fieldelement(c;"FA Journal Line"."Line No.")
                {
                }
                fieldelement(d;"FA Journal Line"."Depreciation Book Code")
                {
                }
                fieldelement(e;"FA Journal Line"."FA Posting Date")
                {
                }
                fieldelement(f;"FA Journal Line"."FA Posting Type")
                {
                }
                fieldelement(g;"FA Journal Line"."FA No.")
                {
                }
                fieldelement(h;"FA Journal Line"."Document No.")
                {
                }
                fieldelement(i;"FA Journal Line".Description)
                {
                }
                fieldelement(j;"FA Journal Line".Amount)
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
