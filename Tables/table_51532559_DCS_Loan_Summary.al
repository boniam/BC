#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532559 "DCS Loan Summary"
{
    DrillDownPageID = "DCS Loan Summary List";
    LookupPageID = "DCS Loan Summary List";

    fields
    {
        field(1;"Member No.";Code[20])
        {
        }
        field(2;"Loan No";Code[20])
        {
        }
        field(3;"Loan Product Type";Code[20])
        {
            Editable = true;
        }
        field(4;"Issue Date";Date)
        {
        }
        field(5;"Loan Amount";Decimal)
        {
            Editable = true;
        }
        field(6;"Outstanding Balance";Decimal)
        {
        }
        field(7;"Total Paid";Decimal)
        {
            Editable = true;
        }
        field(8;"Expected Repayment";Decimal)
        {
        }
        field(9;Source;Code[20])
        {
        }
        field(10;"Account No";Code[20])
        {
        }
        field(11;"Last Update Date";DateTime)
        {
        }
    }

    keys
    {
        key(Key1;"Member No.","Loan No","Loan Product Type")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        "Last Update Date":=CurrentDatetime;
    end;

    trigger OnModify()
    begin
        "Last Update Date":=CurrentDatetime;
    end;
}
