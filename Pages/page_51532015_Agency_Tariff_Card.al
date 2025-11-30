#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532015 "Agency Tariff Card"
{
    PageType = Card;
    SourceTable = "Tariff Header";

    layout
    {
        area(content)
        {
            group(General)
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
            part(Control10; "Agency Tariff Detail List")
            {
                SubPageLink = Code = field(Code);
            }
        }
    }

    actions
    {
    }
}

