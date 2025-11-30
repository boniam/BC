#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532562 "Data Synch Log"
{

    fields
    {
        field(1;"Primary Key";Integer)
        {
        }
        field(2;"Last Loan Synch Date";DateTime)
        {
        }
        field(3;"Last Loan No";Code[20])
        {
        }
    }

    keys
    {
        key(Key1;"Primary Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        "Last Loan Synch Date":=CurrentDatetime;
    end;

    trigger OnModify()
    begin
        "Last Loan Synch Date":=CurrentDatetime;
    end;
}
