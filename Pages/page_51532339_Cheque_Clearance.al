#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532339 "Cheque Clearance"
{
    ApplicationArea = All;
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    PromotedActionCategories = 'New,Process,Reports,Approval,Budgetary Control,Cancellation,Category7_caption,Category8_caption,Category9_caption,Category10_caption';
    SourceTable = "Cashier Transactions";
    SourceTableView = where(Posted = const(true),
                            Type = filter("Credit Cheque" | "Cheque Deposit"),
                            "Cheque Status" = const(Pending));
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            repeater(Control1102760000)
            {
                field(No; Rec.No)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Account No"; Rec."Account No")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Account Name"; Rec."Account Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Product Type"; Rec."Product Type")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Transaction Description"; Rec."Transaction Description")
                {
                    ApplicationArea = All;
                    Caption = 'Transaction';
                    Editable = false;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Cheque No"; Rec."Cheque No")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Bank Account"; Rec."Bank Account")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Cashier; Rec.Cashier)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Transaction Date"; Rec."Transaction Date")
                {
                    ApplicationArea = All;
                    Caption = 'Date';
                    Editable = false;
                }
                field("Transaction Time"; Rec."Transaction Time")
                {
                    ApplicationArea = All;
                    Caption = 'Time';
                    Editable = false;
                }
                field("Expected Maturity Date"; Rec."Expected Maturity Date")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Clearing Charge"; Rec."Clearing Charge")
                {
                    ApplicationArea = All;
                }
                field(Select; Rec.Select)
                {
                    ApplicationArea = All;
                }
                field("Date Cleared"; Rec."Date Cleared")
                {
                    ApplicationArea = All;
                }
                field("Cleared By"; Rec."Cleared By")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(View)
            {
                Caption = 'View';
                action("Account Card")
                {
                    ApplicationArea = All;
                    Caption = 'Account Card';
                }
            }
        }
        area(processing)
        {
            action(Process)
            {
                ApplicationArea = All;
                Caption = 'Process';
                Image = PutawayLines;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    SaccoT: Codeunit "Sacco Transactions";
                begin
                    if Confirm('Are you sure you want to process the selected transactions?', false) = true then begin

                        //Transactions.RESET;
                        //Transactions.SETRANGE(Transactions.Select,TRUE);
                        //IF Transactions.FIND('-') THEN
                        //REPEAT

                        SaccoT.ClearCheques;

                        //Transactions."Cheque Status":=Transactions."Cheque Status"::Honoured;
                        //Transactions."Date Cleared":=TODAY;
                        //Transactions.MODIFY;




                        //UNTIL Transactions.NEXT = 0;

                        //SENDMAIL;
                        Message('The selected transactions have been processed.');

                    end;
                end;
            }
        }
    }

    var
        Transactions: Record "Cashier Transactions";
}

