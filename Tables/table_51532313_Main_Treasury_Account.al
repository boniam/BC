#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532313 "Main Treasury Account"
{

    fields
    {
        field(1;No;Code[30])
        {
        }
        field(2;"Treasury Name";Text[100])
        {
        }
        field(3;"Bank Balances";Decimal)
        {
            CalcFormula = sum("Bank Account Ledger Entry"."Amount (LCY)" where ("Bank Type"=const(Normal)));
            FieldClass = FlowField;
        }
        field(4;"Till Balances";Decimal)
        {
            CalcFormula = -sum("Bank Account Ledger Entry"."Amount (LCY)" where ("Bank Type"=const(Cashier)));
            FieldClass = FlowField;
        }
        field(5;"Vault Balances";Decimal)
        {
            CalcFormula = sum("Bank Account Ledger Entry"."Amount (LCY)" where ("Bank Type"=const(Treasury)));
            FieldClass = FlowField;
        }
        field(6;Total;Decimal)
        {
            CalcFormula = sum("Bank Account Ledger Entry"."Amount (LCY)");
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1;No)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
