#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532890 "HR Overtime Card - Approved"
{
    Editable = false;
    PageType = Card;
    SourceTable = "HR Overtime Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Application Code"; Rec."Application Code")
                {
                    ApplicationArea = All;
                }
                field("Application Date"; Rec."Application Date")
                {
                    ApplicationArea = All;
                }
                field("Staff No."; Rec."Staff No.")
                {
                    ApplicationArea = All;
                }
                field("Staff Name"; Rec."Staff Name")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field("Weekend Hours"; Rec."Weekend Hours")
                {
                    ApplicationArea = All;
                }
                field("Holiday Hours"; Rec."Holiday Hours")
                {
                    ApplicationArea = All;
                }
                field("Extra Hours"; Rec."Extra Hours")
                {
                    ApplicationArea = All;
                }
                field("Total Overtime Hours"; Rec."Total Overtime Hours")
                {
                    ApplicationArea = All;
                }
                field("Convert To?"; Rec."Convert To?")
                {
                    ApplicationArea = All;
                }
                field(Converted; Rec.Converted)
                {
                    ApplicationArea = All;
                }
                field("Posted to Payroll"; Rec."Posted to Payroll")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
            }
            group("Overtime Details")
            {
                Caption = 'Overtime Details';
                part(Control1000000004; "HR Overtime Lines")
                {
                    SubPageLink = "Application Code" = field("Application Code");
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            action(Approval)
            {
                ApplicationArea = All;
                Caption = 'Approvals';
                Image = Approval;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ApprovalEntries: Page "Approval Entries";
                    DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",Jobs,"Employee Req",Employees,Promotion,Confirmation,"Employee Transfer","Asset Transfer","Transport Req",Overtime,"Training App","Leave App";
                begin
                    DocumentType := Documenttype::Overtime;
                    ApprovalEntries.SetRecordFilters(Database::"HR Overtime Header", DocumentType, Rec."Application Code");
                    ApprovalEntries.Run;
                end;
            }
        }
    }

    var
        HRSetup: Record "HR Setup";
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None",JV,"Member Closure","Account Opening",Batch,"Payment Voucher","Petty Cash",Requisition,Loan,Interbank,Imprest,Checkoff,"FOSA Account Opening",StandingOrder,HRJob,HRLeave,HRTraining,"HREmp Requsition",MicroTrans,"Account Reactivation","Overdraft ",BLA,"Benevolent Fund","Staff Claim",TransportRequisition,FuelRequisition,DailyWorkTicket,StaffLoan,HRBatch,Overtime,FTransfer,"Edit Member","Loan Officer",HREmp;
}

