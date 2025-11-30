#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532051 "Import Member"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement(Members;Members)
            {
                AutoReplace = true;
                XmlName = 'SalaryLines';
                fieldattribute(HNo;Members."No.")
                {
                }
                fieldattribute(AccountNo;Members.Name)
                {
                }
                fieldattribute(StaffNo;Members."Current Address")
                {
                }
                fieldattribute(IDNo;Members."Home Address")
                {
                }
                fieldattribute(Amount;Members.City)
                {
                }
                fieldelement(dc;Members."Phone No.")
                {
                }
                fieldelement(blocked;Members."Global Dimension 1 Code")
                {
                }
                fieldelement(dpost;Members."Global Dimension 2 Code")
                {
                }
                fieldelement(e;Members."Read/Write")
                {
                }
                fieldelement(f;Members."Old Member No.")
                {
                }
                fieldelement(g;Members."P.I.N Number")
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

    trigger OnPostXmlPort()
    begin
        Message('Members Uploaded Successfuly');
    end;
}
