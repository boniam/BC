#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532281 "Transaction Charges"
{

    fields
    {
        field(1;"Transaction Type";Code[20])
        {
            TableRelation = "Transaction Types";
        }
        field(2;"Charge Code";Code[20])
        {
            Enabled = false;

            trigger OnValidate()
            begin
                TransactionTypes.Reset;
                TransactionTypes.SetRange(TransactionTypes.Code,"Charge Code");
                if TransactionTypes.Find('-') then
                 Description:=TransactionTypes.Description;
            end;
        }
        field(3;Description;Text[50])
        {
        }
        field(4;"Charge Type";Option)
        {
            OptionCaption = 'Flat Amount,% of Amount,Staggered';
            OptionMembers = "Flat Amount","% of Amount",Staggered;
        }
        field(5;"Charge Amount";Decimal)
        {
        }
        field(6;"Percentage of Amount";Decimal)
        {
        }
        field(7;"G/L Account";Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(8;"Minimum Amount";Decimal)
        {
        }
        field(9;"Maximum Amount";Decimal)
        {
        }
        field(10;"Staggered Charge Code";Code[20])
        {
            TableRelation = "Tiered Charges Header";
        }
        field(11;"Transaction Charge Category";Option)
        {
            OptionMembers = Normal,"Stamp Duty","Withdrawal Frequency","Withdrawn Amount","Failed STO Charge";
        }
        field(12;"Recover Excise Dutys";Boolean)
        {
        }
        field(50050;"Sacco G/L";Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(50051;"Bank Account";Code[10])
        {
        }
    }

    keys
    {
        key(Key1;"Transaction Type",Description)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        "Recover Excise Dutys":=true;
    end;

    var
        TransactionTypes: Record "Transaction Types";
}
