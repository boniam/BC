#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532312 "Branch Treasury Accounts"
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
            CalcFormula = sum("Bank Account Ledger Entry"."Amount (LCY)" where ("Global Dimension 1 Code"=field("Global Dimension 1 Code"),
                                                                                "Bank Type"=filter(Normal)));
            FieldClass = FlowField;
        }
        field(4;"Till Balances";Decimal)
        {
            CalcFormula = sum("Bank Account Ledger Entry"."Amount (LCY)" where ("Global Dimension 1 Code"=field("Global Dimension 1 Code"),
                                                                                "Bank Type"=filter(Cashier)));
            FieldClass = FlowField;
        }
        field(5;"Vault Balance";Decimal)
        {
            CalcFormula = sum("Bank Account Ledger Entry"."Amount (LCY)" where ("Global Dimension 1 Code"=field("Global Dimension 1 Code"),
                                                                                "Bank Type"=filter(Treasury)));
            FieldClass = FlowField;
        }
        field(6;"Global Dimension 2 Code";Code[20])
        {
            CaptionClass = '1,1,2';
            Caption = 'Global Dimension 2 Code';
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(2));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(2,"Global Dimension 2 Code");
            end;
        }
        field(7;Total;Decimal)
        {
            CalcFormula = sum("Bank Account Ledger Entry"."Amount (LCY)" where ("Global Dimension 2 Code"=field("Global Dimension 2 Code")));
            FieldClass = FlowField;
        }
        field(8;"Global Dimension 1 Code";Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(1));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(1,"Global Dimension 1 Code");
            end;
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

    var
        DimMgt: Codeunit DimensionManagement;

    local procedure ValidateShortcutDimCode(FieldNumber: Integer;var ShortcutDimCode: Code[20])
    begin
        DimMgt.ValidateDimValueCode(FieldNumber,ShortcutDimCode);
        //DimMgt.SaveDefaultDim(DATABASE::"G/L Account","No.",FieldNumber,ShortcutDimCode);
        //MODIFY;
    end;
}
