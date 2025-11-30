#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532028 "Import Fixed Assets"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Fixed Asset";"Fixed Asset")
            {
                XmlName = 'Customer';
                fieldelement(a;"Fixed Asset"."No.")
                {
                    FieldValidate = no;
                }
                fieldelement(b;"Fixed Asset".Description)
                {
                    FieldValidate = no;
                }
                fieldelement(c;"Fixed Asset"."Search Description")
                {
                    FieldValidate = no;
                    MinOccurs = Zero;
                }
                fieldelement(d;"Fixed Asset"."FA Posting Group")
                {
                    FieldValidate = no;
                }
                fieldelement(e;"Fixed Asset"."FA Class Code")
                {
                    FieldValidate = no;
                    MinOccurs = Zero;
                }
                fieldelement(f;"Fixed Asset"."FA Subclass Code")
                {
                    FieldValidate = no;
                    MinOccurs = Zero;
                }
                fieldelement(g;"Fixed Asset"."Serial No.")
                {
                    FieldValidate = no;
                }
                fieldelement(h;"Fixed Asset".Blocked)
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
