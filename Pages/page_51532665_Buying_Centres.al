#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532665 "Buying Centres"
{
    ApplicationArea = All;
    Caption = 'Centres';
    PageType = List;
    SourceTable = "Electrol Zones/Area Svr Center";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                }
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnInit()
    begin
        Rec.Type := Rec.Type::"Buying Centre";
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec.Type := Rec.Type::"Buying Centre";
    end;

    trigger OnModifyRecord(): Boolean
    begin
        Rec.Type := Rec.Type::"Buying Centre";
    end;
}

