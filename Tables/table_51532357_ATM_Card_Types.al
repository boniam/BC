#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532357 "ATM Card Types"
{
    DrillDownPageID = "ATM Card Types";
    LookupPageID = "ATM Card Types";

    fields
    {
        field(1; "Code"; Code[10])
        {
        }
        field(2; Description; Text[200])
        {
        }
        field(3; "Application Charge Code"; Code[10])
        {
            TableRelation = "Transaction Types".Code where(Type = filter("ATM Applications"));
        }
        field(4; "Replacement Charge Code"; Code[10])
        {
            TableRelation = "Transaction Types".Code where(Type = filter("ATM Replacement"));
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
