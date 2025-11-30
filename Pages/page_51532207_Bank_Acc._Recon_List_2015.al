#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532207 "Bank Acc. Recon List 2015"
{
    ApplicationArea = All;
    Caption = 'Bank Acc. Reconciliation List';
    CardPageID = "Approval Agent Application Two";
    Editable = false;
    PageType = List;
    SourceTable = "Bank Acc. Reconciliation";
    SourceTableView = where("Reconciliation Type" = const(Manual));
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                Caption = 'General';
                field(BankAccountNo; Rec."Bank Account No.")
                {
                    ApplicationArea = All;
                    Caption = 'Bank Account No.';
                }
                field(StatementNo; Rec."Statement No.")
                {
                    ApplicationArea = All;
                    Caption = 'Statement No.';
                }
                field(StatementDate; Rec."Statement Date")
                {
                    ApplicationArea = All;
                    Caption = 'Statement Date';
                }
                field(BalanceLastStatement; Rec."Balance Last Statement")
                {
                    ApplicationArea = All;
                    Caption = 'Balance Last Statement';
                }
                field(StatementEndingBalance; Rec."Statement Ending Balance")
                {
                    ApplicationArea = All;
                    Caption = 'Statement Ending Balance';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control2; Links)
            {
                Visible = false;
            }
            systempart(Control1; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("P&osting")
            {
                Caption = 'P&osting';
                Image = Post;
                action("P&ost")
                {
                    ApplicationArea = All;
                    Caption = 'P&ost';
                    Image = PostOrder;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Codeunit "Bank Acc. Recon. Post (Yes/No)";
                    ShortCutKey = 'F9';
                }
                action("Post and &Print")
                {
                    ApplicationArea = All;
                    Caption = 'Post and &Print';
                    Image = PostPrint;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Codeunit "Bank Acc. Recon. Post+Print";
                    ShortCutKey = 'Shift+F9';
                }
            }
        }
    }

    trigger OnInit()
    begin
        /*StatusPermission.RESET;
        StatusPermission.SETRANGE(StatusPermission."User ID",USERID);
        StatusPermission.SETRANGE(StatusPermission.finance,TRUE);
        IF NOT StatusPermission.FIND('-') THEN BEGIN
          ERROR('You Do Not have Permission to perform this action');
        END;*/

    end;

    var
        StatusPermission: Record "Standard Text";
}

