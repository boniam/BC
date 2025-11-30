#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532029 "Import Fixed Assets Lines"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("FA Depreciation Book";"FA Depreciation Book")
            {
                XmlName = 'Customer';
                fieldelement(a;"FA Depreciation Book"."FA No.")
                {
                    FieldValidate = no;
                }
                fieldelement(b;"FA Depreciation Book"."Depreciation Book Code")
                {
                    FieldValidate = no;
                }
                fieldelement(c;"FA Depreciation Book"."Depreciation Method")
                {
                    FieldValidate = no;
                    MinOccurs = Zero;
                }
                fieldelement(f;"FA Depreciation Book"."Depreciation Starting Date")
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
