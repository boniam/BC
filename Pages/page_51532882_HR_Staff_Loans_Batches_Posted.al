#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532882 "HR Staff Loans Batches Posted"
{
    DeleteAllowed = true;
    PageType = Card;
    PromotedActionCategories = 'New,Process,Reports,Approval,Budgetary Control,Cancellation,Category7_caption,Category8_caption,Category9_caption,Category10_caption';
    SourceTable = "HR Batches";
    SourceTableView = where(Posted = const(true));

    layout
    {
        area(content)
        {
            group(Control1000000002)
            {
                field("Batch No."; Rec."Batch No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Batch Type"; Rec."Batch Type")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Description/Remarks"; Rec."Description/Remarks")
                {
                    ApplicationArea = All;
                }
                field("Batch Date"; Rec."Batch Date")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Total Loan Amount"; Rec."Total Loan Amount")
                {
                    ApplicationArea = All;
                }
                field("No of Loans"; Rec."No of Loans")
                {
                    ApplicationArea = All;
                }
                field("Mode Of Disbursement"; Rec."Mode Of Disbursement")
                {
                    ApplicationArea = All;
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        /*IF STRLEN("Document No.") > 6 THEN
                          ERROR('Document No. cannot contain More than 6 Characters.');
                          */

                    end;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                }
                field("BOSA Bank Account"; Rec."BOSA Bank Account")
                {
                    ApplicationArea = All;
                    Caption = 'Loan Disbursement Account';
                }
                field("Responcibility Center"; Rec."Responcibility Center")
                {
                    ApplicationArea = All;
                }
            }
            part(LoansSubForm; "HR Staff Loans Subpage")
            {
                SubPageLink = "Batch No." = field("Batch No.");
            }
            part(Control1000000003; "HR Overtime Lines")
            {
            }
            part(Control1000000004; "Approved Leave Applications")
            {
            }
        }
    }

    actions
    {
    }

    var
        Text001: label 'Status must be open';
}

