#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532775 "HR Employee Transfer Card Effe"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    PromotedActionCategories = 'Manage,Process,Report,Redeploy';
    SourceTable = "HR Employee Transfer Header";
    SourceTableView = where("Transfer details Updated" = const(true));

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Request No"; Rec."Request No")
                {
                    ApplicationArea = All;
                }
                field("Date Requested"; Rec."Date Requested")
                {
                    ApplicationArea = All;
                }
                field("Employee No"; Rec."Employee No")
                {
                    ApplicationArea = All;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Job ID"; Rec."Job ID")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Job Description"; Rec."Job Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                }
                field("Dimension 1 Code"; Rec."Dimension 1 Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Dimension 1 Description"; Rec."Dimension 1 Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                }
                field("Dimension 2 Code"; Rec."Dimension 2 Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Dimension 2 Description"; Rec."Dimension 2 Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                }
                field("Dimension 3 Code"; Rec."Dimension 3 Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field("Dimension 3 Description"; Rec."Dimension 3 Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                    Visible = false;
                }
                field("Salary Grade"; Rec."Salary Grade")
                {
                    ApplicationArea = All;
                }
                field("Salary Notch"; Rec."Salary Notch")
                {
                    ApplicationArea = All;
                }
                field("New Job ID"; Rec."New Job ID")
                {
                    ApplicationArea = All;
                }
                field("New Job Description"; Rec."New Job Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                }
                field("New Dimension 1 Code"; Rec."New Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("New Dimension 1 Description"; Rec."New Dimension 1 Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                }
                field("New Dimension 2 Code"; Rec."New Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field("New Dimension 2 Description"; Rec."New Dimension 2 Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                }
                field("New Dimension 3 Code"; Rec."New Dimension 3 Code")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("New Dimension 3 Description"; Rec."New Dimension 3 Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                    Visible = false;
                }
                field("New Salary Grade"; Rec."New Salary Grade")
                {
                    ApplicationArea = All;
                }
                field("New Salary Notch"; Rec."New Salary Notch")
                {
                    ApplicationArea = All;
                }
                field("Reason for Transfer"; Rec."Reason for Transfer")
                {
                    ApplicationArea = All;
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Transfer details Updated"; Rec."Transfer details Updated")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            group("Transfer Duration")
            {
                field("Effective From"; Rec."Effective From")
                {
                    ApplicationArea = All;
                }
                field(Duration; Rec.Duration)
                {
                    ApplicationArea = All;
                }
                field("Effective To"; Rec."Effective To")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Show")
            {
                Caption = '&Show';
            }
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("&Approvals")
                {
                    ApplicationArea = All;
                    Caption = '&Approvals';
                    Image = Approvals;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",Jobs,"Employee Req",Employees,Promotion,Confirmation,"Employee Transfer","Asset Transfer","Transport Req",Overtime,"Training App","Leave App";
                        ApprovalEntries: Page "Approval Entries";
                    begin
                        DocumentType := Documenttype::"Employee Transfer";
                        ApprovalEntries.SetRecordFilters(Database::"HR Employee Transfer Header", DocumentType, Rec."Request No");
                        ApprovalEntries.Run;
                    end;
                }
            }
        }
    }

    var
        ApprovalComments: Page "Approval Comments";
        Employees: Record "HR Employees";
        Text001: label 'Employee No. %1 has been successfully redeployed';
        Text002: label 'Do you want to effect this transfer';
}

