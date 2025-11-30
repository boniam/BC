#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532041 "Import Products"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Product Factory";"Product Factory")
            {
                AutoReplace = true;
                XmlName = 'SalaryLines';
                fieldattribute(HNo;"Product Factory"."Product ID")
                {
                }
                fieldattribute(productclass;"Product Factory"."Product Class Type")
                {
                }
                fieldattribute(AccountNo;"Product Factory"."Product Description")
                {
                }
                fieldattribute(StaffNo;"Product Factory"."Interest Rate (Min.)")
                {
                }
                fieldattribute(IDNo;"Product Factory"."Interest Calculation Method")
                {
                }
                fieldattribute(Amount;"Product Factory"."Grace Period - Principle")
                {
                }
                fieldelement(dc;"Product Factory"."Ordinary Default Intallments")
                {
                }
                fieldelement(blocked;"Product Factory"."Maximum Loan Amount")
                {
                }
                fieldelement(dpost;"Product Factory"."Loan  Account [G/L]")
                {
                }
                fieldelement(Lint;"Product Factory"."Loan Interest Account [G/L]")
                {
                }
                fieldelement(g;"Product Factory"."Recovery Priority")
                {
                }
                fieldelement(h;"Product Factory"."Ordinary Default Intallments")
                {
                }
                fieldelement(i;"Product Factory"."Loan Receivable Account[G/L]")
                {
                }
                fieldelement(j;"Product Factory"."Repayment Frequency")
                {
                }
                fieldelement(k;"Product Factory"."Penalty Paid Account")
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
        Message('Products Uploaded Successfuly');
    end;
}
