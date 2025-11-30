#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532296 "MSACCO Bulk SMS Header"
{
    SourceTable = "M-SACCO Bulk SMS Header";

    layout
    {
        area(content)
        {
            field(No; Rec.No)
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("Date Entered"; Rec."Date Entered")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("Time Entered"; Rec."Time Entered")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("Entered By"; Rec."Entered By")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("SMS Type"; Rec."SMS Type")
            {
                ApplicationArea = All;
            }
            field("SMS Status"; Rec."SMS Status")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("Status Date"; Rec."Status Date")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("Status Time"; Rec."Status Time")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("Status By"; Rec."Status By")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field(Message_; Rec.Message_)
            {
                ApplicationArea = All;
                Editable = Mssage;
            }
            field("Approval Status"; Rec."Approval Status")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("Responsibility Center"; Rec."Responsibility Center")
            {
                ApplicationArea = All;
            }
            part(Control1000000012; "M-SACCO Bulk SMS Lines Part")
            {
                Editable = BulkSMSLines;
                SubPageLink = No = field(No);
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Send)
            {
                ApplicationArea = All;
                Image = PutawayLines;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    /*
                    IF "Approval Status" <> "Approval Status"::Approved THEN
                        ERROR('This document requires approval');
                        */

                    if Rec."SMS Status" <> Rec."sms status"::Pending then
                        Error('This sms has already been sent');
                    if Confirm('Are you sure you would like to send the SMS(ES)?', false) = true then begin
                        if Rec."SMS Type" <> Rec."sms type"::Telephone then begin
                            Rec.TestField(Rec.Message_);
                        end;

                        if Rec."SMS Type" = Rec."sms type"::Telephone then begin
                            if Rec."Use Line Message" = true then begin
                                Rec.TestField(Rec.Message_);
                            end;
                        end;


                        BulkHeader.Reset;
                        BulkHeader.SetRange(BulkHeader.No, Rec.No);
                        if BulkHeader.Find('-') then begin
                            /*
                            //ALL
                            IF BulkHeader."SMS Type"=BulkHeader."SMS Type"::Everyone THEN BEGIN
                            Vend.RESET;
                            Vend.SETRANGE(Vend."Creditor Type",Vend."Creditor Type"::Account);
                            Vend.SETRANGE(Vend."Vendor Posting Group",'SAVINGS');
                            IF Vend.FIND('-') THEN BEGIN
                            REPEAT
                            //SMS MESSAGE
                            SMSMessage.RESET;
                            IF SMSMessage.FIND('+') THEN BEGIN
                            iEntryNo:=SMSMessage."Entry No";
                            iEntryNo:=iEntryNo+1;
                            END
                            ELSE BEGIN
                            iEntryNo:=1;
                            END;

                            SMSMessage.INIT;
                            SMSMessage."Entry No":=iEntryNo;
                            SMSMessage."Batch No":=No;
                            SMSMessage."Document No":='';
                            SMSMessage."Account No":=Vend."No.";
                            SMSMessage."Date Entered":=TODAY;
                            SMSMessage."Time Entered":=TIME;
                            SMSMessage.Source:='BULK';
                            SMSMessage."Entered By":=USERID;
                            SMSMessage."Sent To Server":=SMSMessage."Sent To Server"::No;
                            SMSMessage."SMS Message":=Message;
                            SMSMessage."Telephone No":=Vend."MPESA Mobile No";
                            IF Vend."MPESA Mobile No"<>'' THEN
                            SMSMessage.INSERT;

                            UNTIL Vend.NEXT=0
                            END;
                            END;


                            //DIMENSION
                            IF BulkHeader."SMS Type"=BulkHeader."SMS Type"::Dimension THEN BEGIN
                            BulkLines.RESET;
                            BulkLines.SETRANGE(BulkLines.No,No);
                            IF BulkLines.FIND('-') THEN BEGIN
                            REPEAT

                            Vend.RESET;
                            Vend.SETRANGE(Vend."Creditor Type",Vend."Creditor Type"::Account);
                            Vend.SETRANGE(Vend."Vendor Posting Group",'SAVINGS');
                            Vend.SETRANGE(Vend."Global Dimension 1 Code",BulkLines.Code);
                            IF Vend.FIND('-') THEN BEGIN
                            REPEAT
                            //SMS MESSAGE
                            SMSMessage.RESET;
                            IF SMSMessage.FIND('+') THEN BEGIN
                            iEntryNo:=SMSMessage."Entry No";
                            iEntryNo:=iEntryNo+1;
                            END
                            ELSE BEGIN
                            iEntryNo:=1;
                            END;

                            SMSMessage.INIT;
                            SMSMessage."Entry No":=iEntryNo;
                            SMSMessage."Batch No":=No;
                            SMSMessage."Document No":='';
                            SMSMessage."Account No":=Vend."No.";
                            SMSMessage."Date Entered":=TODAY;
                            SMSMessage."Time Entered":=TIME;
                            SMSMessage.Source:='BULK';
                            SMSMessage."Entered By":=USERID;
                            SMSMessage."Sent To Server":=SMSMessage."Sent To Server"::No;
                            SMSMessage."SMS Message":=Message;
                            SMSMessage."Telephone No":=Vend."MPESA Mobile No";
                            IF Vend."MPESA Mobile No"<>'' THEN
                            SMSMessage.INSERT;

                            UNTIL Vend.NEXT=0
                            END;

                            UNTIL BulkLines.NEXT=0
                            END;
                            END;
                            */

                            //Telephone
                            if BulkHeader."SMS Type" = BulkHeader."sms type"::Telephone then begin
                                BulkLines.Reset;
                                BulkLines.SetRange(BulkLines.No, Rec.No);
                                if BulkLines.Find('-') then begin
                                    repeat

                                        //SMS MESSAGE
                                        SMSMessage.Reset;
                                        if SMSMessage.Find('+') then begin
                                            iEntryNo := SMSMessage."Entry No";
                                            iEntryNo := iEntryNo + 1;
                                        end
                                        else begin
                                            iEntryNo := 1;
                                        end;



                                        SMSMessage.Init;
                                        SMSMessage."Entry No" := iEntryNo;
                                        SMSMessage."Document No" := '';
                                        SMSMessage."Account No" := BulkLines.Code;
                                        SMSMessage."Date Entered" := Today;
                                        SMSMessage."Time Entered" := Time;
                                        //SMSMessage.Source:= 'BULK';
                                        SMSMessage."Entered By" := UserId;
                                        SMSMessage."Sent To Server" := SMSMessage."sent to server"::No;
                                        if Rec."Use Line Message" = true then begin
                                            SMSMessage."SMS Message" := Rec.Message_;
                                        end
                                        else begin
                                            SMSMessage."SMS Message" := BulkLines.Description;
                                        end;

                                        SMSMessage."Telephone No" := BulkLines.Code;
                                        if BulkLines.Code <> '' then
                                            SMSMessage.Insert;



                                    until BulkLines.Next = 0
                                end;
                            end;


                        end;

                        Rec."SMS Status" := Rec."sms status"::Sent;
                        Rec."Status Date" := Today;
                        Rec."Status Time" := Time;
                        Rec."Status By" := UserId;
                        Rec.Modify;

                    end;

                end;
            }
            action("Import Telephone Nos")
            {
                ApplicationArea = All;
                Image = Import;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin

                    if Rec."SMS Type" <> Rec."sms type"::Telephone then begin
                        Error('SMS Type must be Telephone.');
                    end;

                    BulkHeader.Reset;
                    BulkHeader.SetRange(BulkHeader.No, Rec.No);
                    if BulkHeader.Find('-') then begin
                        BulkLines.Reset;
                        BulkLines.SetRange(BulkLines.No, BulkHeader.No);
                        Xmlport.Run(39004245);
                    end;
                end;
            }
            separator(Action4)
            {
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        UpdateControl();
    end;

    var
        BulkHeader: Record "M-SACCO Bulk SMS Header";
        BulkLines: Record "M-SACCO Bulk SMS Lines";
        Vend: Record "Savings Accounts";
        SMSMessage: Record "M-SACCO SMS Messages";
        iEntryNo: Integer;
        StatusPermissions: Record "Credit Ledger Entry";
        ApprovalEntries: Page "Approval Entries";
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None",JV,"Member Closure","Account Opening",Batches,"Payment Voucher","Petty Cash",Requisition,Loan,Interbank,Imprest,Checkoff,"FOSA Account Opening",StandingOrder,HRJob,HRLeave,"HRTransport Request",HRTraining,"HREmp Requsition",MicroTrans,"Account Reactivation","Overdraft ",BLA,"Member Editable","Member Refund",FosaAct,mpesaTrans,"change Pin","Bulk SMS";
        text001: label 'Status must be Open';
        text002: label 'Status must be Pending';
        Mssage: Boolean;
        UseHeader: Boolean;
        BulkSMSLines: Boolean;


    procedure UpdateControl()
    begin
        if Rec.Status = Rec.Status::Open then begin
            Mssage := true;
            UseHeader := true;
            BulkSMSLines := true;
        end;

        if Rec.Status = Rec.Status::Pending then begin
            Mssage := false;
            UseHeader := false;
            BulkSMSLines := false;
        end;

        if Rec.Status = Rec.Status::Rejected then begin
            Mssage := false;
            UseHeader := false;
            BulkSMSLines := false;
        end;


        if Rec.Status = Rec.Status::Approved then begin
            Mssage := false;
            UseHeader := false;
            BulkSMSLines := false;
        end;
    end;
}

