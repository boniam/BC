#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532036 Two
{
    Format = VariableText;

    schema
    {
        textelement(NME)
        {
            tableelement("Journal Two";"Journal Two")
            {
                MinOccurs = Zero;
                XmlName = 'JOURNAL';
                fieldelement(a;"Journal Two"."No.")
                {
                }
                fieldelement(da;"Journal Two"."Posting Date")
                {
                }
                fieldelement(Docn;"Journal Two"."Document No")
                {
                }
                fieldelement(b;"Journal Two"."Accout Type")
                {
                }
                fieldelement(c;"Journal Two"."Account No")
                {
                }
                fieldelement(h;"Journal Two".Description)
                {
                }
                fieldelement(f;"Journal Two".Amount)
                {
                }
                fieldelement(j;"Journal Two"."Bal Accout Type")
                {
                    MinOccurs = Zero;
                }
                fieldelement(k;"Journal Two"."bal Account No")
                {
                    MinOccurs = Zero;
                }
                fieldelement(GD1;"Journal Two"."Dim 1")
                {
                }
                fieldelement(gd2;"Journal Two"."Dim 2")
                {
                }
                fieldelement(m;"Journal Two"."TransaCTION tYPE")
                {
                    MinOccurs = Zero;
                }
                fieldelement(n;"Journal Two"."Loan No")
                {
                    MinOccurs = Zero;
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
