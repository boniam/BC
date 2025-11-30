#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532545 "All Users Activities"
{
    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "Finance Cue";

    layout
    {
        area(content)
        {
            cuegroup("My Approved Docs")
            {
                Caption = 'My Approved Docs';
                field("My Payment Vouchers"; Rec."My Payment Vouchers")
                {
                    ApplicationArea = All;
                    Caption = 'Payment Vouchers';
                }
                field("My Petty Cash Vouchers"; Rec."My Petty Cash Vouchers")
                {
                    ApplicationArea = All;
                    Caption = 'Petty Cash Vouchers';
                }
                field("My Staff Advance"; Rec."My Staff Advance")
                {
                    ApplicationArea = All;
                    Caption = 'Staff Advance';
                }
                field("My Imprest Request"; Rec."My Imprest Request")
                {
                    ApplicationArea = All;
                    Caption = 'Travel Advance Requisition';
                }

                actions
                {
                    action("Edit Cash Receipt Journal")
                    {
                        ApplicationArea = All;
                        Caption = 'Edit Cash Receipt Journal';
                        RunObject = Page "Cash Receipt Journal";
                    }
                    action("New Sales Credit Memo")
                    {
                        ApplicationArea = All;
                        Caption = 'New Sales Credit Memo';
                        RunObject = Page "Sales Credit Memo";
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup(Control11)
            {
                Caption = 'My Approved Docs';
                field("My Staff Advance Surrender"; Rec."My Staff Advance Surrender")
                {
                    ApplicationArea = All;
                    Caption = 'Staff Advance Liquidation';
                }
                field("My Imprest Surrender"; Rec."My Imprest Surrender")
                {
                    ApplicationArea = All;
                    Caption = 'Travel Liquidation';
                }
                field("My Staff Claims"; Rec."My Staff Claims")
                {
                    ApplicationArea = All;
                    Caption = 'Staff Claims';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        Rec.Reset;
        if not Rec.Get then begin
            Rec.Init;
            Rec.Insert;
        end;

        Rec.SetFilter(Rec."Overdue Date Filter", '<%1', WorkDate);
    end;
}

