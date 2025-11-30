#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532016 "Agency Tariff List"
{
    ApplicationArea = All;
    CardPageID = "Agency Tariff Card";
    PageType = List;
    SourceTable = "Tariff Header";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                    ApplicationArea = All;
                }
                field("Trans Type Agents"; Rec."Trans Type Agents")
                {
                    ApplicationArea = All;
                }
                field("Vendor Commission Account"; Rec."Vendor Commission Account")
                {
                    ApplicationArea = All;
                }
                field("Sacco Commission Account"; Rec."Sacco Commission Account")
                {
                    ApplicationArea = All;
                }
                field("Charge Excise Duty"; Rec."Charge Excise Duty")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }
}

