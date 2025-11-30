#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532002 "Update Loans"
{
    Format = VariableText;

    schema
    {
        textelement(root)
        {
            tableelement(Loans;Loans)
            {
                AutoUpdate = true;
                XmlName = 'tabel';
                fieldelement(s;Loans."Loan No.")
                {
                    FieldValidate = no;
                }
                fieldelement(a;Loans."SASRA Main Sector")
                {
                    FieldValidate = no;
                }
                fieldelement(b;Loans."SASRA Sub Sector I")
                {
                    FieldValidate = no;
                }
                fieldelement(d;Loans."SASRA Sub Sector II")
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

    trigger OnPostXmlPort()
    begin
        Message('DONE!!!');
    end;
}
