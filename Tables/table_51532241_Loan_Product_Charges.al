#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532241 "Loan Product Charges"
{

    fields
    {
        field(1;"Charge Code";Code[20])
        {
            TableRelation = "Loan Charges"."Charge Code";

            trigger OnValidate()
            begin
                if LoanChg.Get("Charge Code") then begin
                  "Charge Description":=LoanChg."Charge Description";
                  "Charge Amount":=LoanChg."Charge Amount";
                 "Charge Method":=LoanChg."Charge Method";
                  Percentage:=LoanChg.Percentage;
                  "Charging Option":=LoanChg."Charging Option";
                  "Effect Excise Duty":=LoanChg."Effect Excise Duty";
                end;
            end;
        }
        field(2;"Charge Description";Text[70])
        {
        }
        field(3;"Charge Amount";Decimal)
        {
        }
        field(4;"Use Percentage";Boolean)
        {
            Enabled = false;
        }
        field(5;Percentage;Decimal)
        {
        }
        field(6;"Charge Type";Option)
        {
            OptionCaption = 'General,Top up,External Loan,Boosting,Share Capital';
            OptionMembers = General,"Top up","External Loan",Boosting,"Share Capital";
        }
        field(7;"Charging Option";Option)
        {
            OptionMembers = ,"On Approved Amount","On Net Amount","Base on Installments";
        }
        field(8;"Product Code";Code[20])
        {
        }
        field(9;"Charges G_L Account";Code[20])
        {
            TableRelation = "G/L Account"."No.";
        }
        field(10;Minimum;Decimal)
        {
        }
        field(11;Maximum;Decimal)
        {
        }
        field(12;"Additional Charge %";Decimal)
        {
        }
        field(13;"Effect Excise Duty";Option)
        {
            Editable = false;
            OptionCaption = 'No,Yes';
            OptionMembers = No,Yes;
        }
        field(14;Prorate;Option)
        {
            OptionCaption = ' ,Appraisal,Insurance';
            OptionMembers = " ",Appraisal,Insurance;
        }
        field(15;"Charge Method";Option)
        {
            OptionCaption = 'Flat Amount,% of Amount,Staggered';
            OptionMembers = "Flat Amount","% of Amount",Staggered;
        }
        field(16;"Staggered Charge Code";Code[20])
        {
            TableRelation = "Tiered Charges Header";
        }
    }

    keys
    {
        key(Key1;"Charge Code","Product Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        LoanChg: Record "Loan Charges";
}
