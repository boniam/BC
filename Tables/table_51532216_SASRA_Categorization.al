#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532216 "SASRA Categorization"
{

    fields
    {
        field(1; "Loan No."; Code[20])
        {
        }
        field(2; "Loans Category-SASRA"; Option)
        {
            OptionCaption = 'Perfoming,Watch,Substandard,Doubtful,Loss';
            OptionMembers = Perfoming,Watch,Substandard,Doubtful,Loss;
        }
        field(3; "As At"; Date)
        {
        }
        field(4; "Defaulted Amount"; Decimal)
        {
        }
        field(5; "Defaulted Months"; Integer)
        {
        }
    }

    keys
    {
        key(Key1; "Loan No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
