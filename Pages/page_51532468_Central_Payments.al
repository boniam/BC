#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532468 "Central Payments"
{
    Editable = false;
    PageType = List;
    SourceTable = "Central Payment";
    SourceTableView = where(Status = filter(<> Posted));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Table ID"; Rec."Table ID")
                {
                    ApplicationArea = All;
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                }
                field("Paid By"; Rec."Paid By")
                {
                    ApplicationArea = All;
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }
                field("Amount (LCY)"; Rec."Amount (LCY)")
                {
                    ApplicationArea = All;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    ApplicationArea = All;
                }
                field(Payee; Rec.Payee)
                {
                    ApplicationArea = All;
                }
                field("Date Paid"; Rec."Date Paid")
                {
                    ApplicationArea = All;
                }
                field("Date Created"; Rec."Date Created")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Last Date-Time Modified"; Rec."Last Date-Time Modified")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Last Modified By ID"; Rec."Last Modified By ID")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Comment; Rec.Comment)
                {
                    ApplicationArea = All;
                }
                field("Due Date"; Rec."Due Date")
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
                Image = View;
                action(Document)
                {
                    ApplicationArea = All;
                    Caption = 'Document';
                    Image = Document;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        Rec.ShowDocument;
                    end;
                }
                action("<Page Comments>")
                {
                    ApplicationArea = All;
                    Caption = 'Comments';
                    Image = ViewComments;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Funds Mgt Comment Sheet";
                    RunPageLink = "Table Id" = field("Table ID"),
                                  "Document Type" = field("Document Type"),
                                  "Document No." = field("Document No.");
                    RunPageView = sorting("Table Id", "Document Type", "Document No.");
                }
                action("O&verdue Entries")
                {
                    ApplicationArea = All;
                    Caption = 'O&verdue Entries';
                    Image = OverdueEntries;

                    trigger OnAction()
                    begin
                        Rec.SetFilter(Rec.Status, '%1|%2', Rec.Status::Open, Rec.Status::Canceled);
                        Rec.SetFilter(Rec."Due Date", '<%1', Today);
                    end;
                }
                action("All Entries")
                {
                    ApplicationArea = All;
                    Caption = 'All Entries';
                    Image = Entries;

                    trigger OnAction()
                    begin
                        Rec.SetRange(Rec.Status);
                        Rec.SetRange(Rec."Due Date");
                    end;
                }
            }
        }
        area(processing)
        {
            action(Post)
            {
                ApplicationArea = All;
                Caption = '&Post';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    ApprovalEntry: Record "Approval Entry";
                    CentralPayment: Record "Central Payment";
                    PaymentHeaderForm: Page "Payment Header";
                    PaymentHeader: Record "Payments Header";
                    PettyCashForm: Page "Cash Payment Header";
                    ImprestHeader: Record "Imprest Header";
                    ImprestHeaderForm: Page "Imprest Request Header";
                    StaffAdvance: Record "Staff Advance Header";
                    StaffAdvanceForm: Page "Staff Advance Request";
                begin
                    /*
                    CurrPage.SETSELECTIONFILTER(ApprovalEntry);
                    IF ApprovalEntry.FIND('-') THEN
                      REPEAT
                        ApprovalMgt.ApproveApprovalRequest(ApprovalEntry);
                      UNTIL ApprovalEntry.NEXT = 0;
                    */
                    CurrPage.SetSelectionFilter(CentralPayment);
                    if CentralPayment.Find('-') then
                        repeat
                            case CentralPayment."Table ID" of
                                Database::"Payments Header":
                                    begin
                                        case CentralPayment."Document Type" of
                                            CentralPayment."document type"::"Payment Voucher":
                                                begin
                                                    PaymentHeader.Get(CentralPayment."Document No.");
                                                    if PaymentHeader."Cheque No." = '' then PaymentHeader."Cheque No." := Rec."Cheque No.";
                                                    if PaymentHeader."Cheque Type" = 0 then PaymentHeader."Cheque Type" := Rec."Cheque type";
                                                    if PaymentHeader."Payment Release Date" = 0D then PaymentHeader."Payment Release Date" := Rec."Release Date";
                                                    PaymentHeader.Modify;
                                                    PaymentHeaderForm.SetRecord(PaymentHeader);
                                                    PaymentHeaderForm.CheckPVRequiredItems(PaymentHeader);
                                                    PaymentHeaderForm.PostPaymentVoucher(PaymentHeader);
                                                    CentralPayment.Status := CentralPayment.Status::Posted;
                                                    CentralPayment.Modify;
                                                end;

                                            CentralPayment."document type"::"Petty Cash":
                                                begin
                                                    PaymentHeader.Get(CentralPayment."Document No.");
                                                    if PaymentHeader."Cheque No." = '' then PaymentHeader."Cheque No." := Rec."Cheque No.";
                                                    if PaymentHeader."Cheque Type" = 0 then PaymentHeader."Cheque Type" := Rec."Cheque type";
                                                    if PaymentHeader."Payment Release Date" = 0D then PaymentHeader."Payment Release Date" := Rec."Release Date";
                                                    PaymentHeader.Modify;
                                                    PettyCashForm.SetRecord(PaymentHeader);
                                                    PettyCashForm.CheckPVRequiredItems(PaymentHeader);
                                                    PettyCashForm.PostPaymentVoucher(PaymentHeader);
                                                    CentralPayment.Status := CentralPayment.Status::Posted;
                                                    CentralPayment.Modify;
                                                end
                                        end
                                    end;

                                Database::"Imprest Header":
                                    begin
                                        ImprestHeader.Get(CentralPayment."Document No.");
                                        if ImprestHeader."Payment Release Date" = 0D then ImprestHeader."Payment Release Date" := Rec."Release Date";
                                        ImprestHeader.Modify;
                                        ImprestHeaderForm.SetRecord(ImprestHeader);
                                        ImprestHeaderForm.CheckImprestRequiredItems(ImprestHeader);
                                        ImprestHeaderForm.PostImprest(ImprestHeader);
                                        CentralPayment.Status := CentralPayment.Status::Posted;
                                        CentralPayment.Modify;
                                    end;

                                Database::"Staff Advance Header":
                                    begin
                                        StaffAdvance.Get(CentralPayment."Document No.");
                                        if StaffAdvance."Payment Release Date" = 0D then StaffAdvance."Payment Release Date" := Rec."Release Date";
                                        StaffAdvance.Modify;
                                        StaffAdvanceForm.SetRecord(StaffAdvance);
                                        StaffAdvanceForm.CheckImprestRequiredItems(StaffAdvance);
                                        StaffAdvanceForm.PostImprest(StaffAdvance);
                                        CentralPayment.Status := CentralPayment.Status::Posted;
                                        CentralPayment.Modify;
                                    end


                                else
                                    exit;
                            end
                        until CentralPayment.Next = 0;

                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        Report.Run(39005899, false, false);
        Rec.SetRange(Rec.DocumentPosted, false);
    end;
}

