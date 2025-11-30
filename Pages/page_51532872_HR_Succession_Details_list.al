#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532872 "HR Succession Details list"
{
    CardPageID = "HR Succession Details";
    PageType = List;
    SourceTable = "HR Jobs to Succeed";
    SourceTableView = sorting("Job ID")
                      where(Status = filter(Approved));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Job ID"; Rec."Job ID")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field(Department; Rec.Department)
                {
                    ApplicationArea = All;
                }
                field(Availability; Rec.Availability)
                {
                    ApplicationArea = All;
                }
                field(Comment; Rec.Comment)
                {
                    ApplicationArea = All;
                }
                field("No of Posts"; Rec."No of Posts")
                {
                    ApplicationArea = All;
                }
                field("Position Reporting to"; Rec."Position Reporting to")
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
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Succession)
            {
                Caption = 'Succession';
                action(Approvals)
                {
                    ApplicationArea = All;
                    Image = Approvals;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        /*DocumentType:=DocumentType::EmpConfirmation;
                        ApprovalEntries.Setfilters(DATABASE::"HR Employee Confirmation",DocumentType,No);
                        ApprovalEntries.RUN;
                            */

                    end;
                }
                action("Send Approval Request")
                {
                    ApplicationArea = All;
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        /*//TESTFIELDS;
                        
                        IF CONFIRM('Send this Application for Approval?',TRUE)=FALSE THEN EXIT;
                        
                        ApprovalMgt.SendEmpConfirmationApprovalReq(Rec);
                               */

                    end;
                }
                action("Cancel Approvals")
                {
                    ApplicationArea = All;
                    Image = Cancel;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        //ApprovalMgt.CancelEmpConfirmationAppRequest(Rec,TRUE,TRUE);
                    end;
                }
            }
        }
    }
}

