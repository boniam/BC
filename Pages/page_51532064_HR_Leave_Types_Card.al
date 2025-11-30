#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532064 "HR Leave Types Card"
{
    PageType = Card;
    SourceTable = "HR Leave Types";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field(Days; Rec.Days)
                {
                    ApplicationArea = All;
                }
                field(Gender; Rec.Gender)
                {
                    ApplicationArea = All;
                }
                field("Unlimited Days"; Rec."Unlimited Days")
                {
                    ApplicationArea = All;
                }
                field("Inclusive of Non Working Days"; Rec."Inclusive of Non Working Days")
                {
                    ApplicationArea = All;
                }
                field("Max Carry Forward Days"; Rec."Max Carry Forward Days")
                {
                    ApplicationArea = All;
                }
                field("Is Annual Leave"; Rec."Is Annual Leave")
                {
                    ApplicationArea = All;
                }
                field("Carry Forward Allowed"; Rec."Carry Forward Allowed")
                {
                    ApplicationArea = All;
                }
                group("Carry Forward")
                {
                    Caption = 'Carry Forward';
                    grid(Control2)
                    {
                        GridLayout = Rows;
                        group(Control1)
                        {
                            field(Balance; Rec.Balance)
                            {
                                ApplicationArea = All;

                                trigger OnValidate()
                                begin

                                    fn_SetVisible;
                                end;
                            }
                        }
                    }
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin

        fn_SetVisible;
    end;

    var
        [InDataSet]
        CarryForwardVisible: Boolean;

    local procedure fn_SetVisible()
    begin
        //Dann - To hide fields to prevent setup errors and hide uneccessary fields
        CarryForwardVisible := false;
        case Rec.Balance of
            Rec.Balance::"Carry Forward":
                begin
                    CarryForwardVisible := true;
                end;
        end;
    end;
}

