#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532037 "Import GL"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("G/L Account";"G/L Account")
            {
                XmlName = 'SalaryLines';
                fieldattribute(HNo;"G/L Account"."No.")
                {
                }
                fieldattribute(AccountNo;"G/L Account".Name)
                {
                }
                fieldattribute(StaffNo;"G/L Account"."Search Name")
                {
                }
                fieldattribute(IDNo;"G/L Account"."Account Type")
                {
                }
                fieldattribute(Amount;"G/L Account"."Income/Balance")
                {
                }
                fieldelement(dc;"G/L Account"."Debit/Credit")
                {
                }
                fieldelement(blocked;"G/L Account".Blocked)
                {
                }
                fieldelement(dpost;"G/L Account"."Direct Posting")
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
        Message('Salary Uploaded Successfuly');
    end;
}
