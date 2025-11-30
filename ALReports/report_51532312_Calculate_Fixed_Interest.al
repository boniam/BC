#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532312 "Calculate Fixed Interest"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem("Sacco Account"; "Savings Accounts")
        {
            //TODO  DataItemTableView = where("Fixed Deposit" = filter(Active));
            RequestFilterFields = "no.";
            RequestFilterHeading = 'Account';
            column(ReportForNavId_1102755000; 1102755000)
            {
            }

            trigger OnAfterGetRecord()
            begin

                IntRate := 0;
                AccruedInt := 0;
                MidMonthFactor := 1;
                MinBal := false;
                RIntDays := IntDays;
                AsAt := PostStart;
                //TODO Account."Not Qualify for Interest" := false;
                //Account.MODIFY;


                //**IF "Sacco Account"."FD Maturity Date"=PDate THEN BEGIN



                if ProductFactory.Get("Sacco Account"."Product Type") then begin
                    FXDCODE := ProductFactory."Product ID";
                    //MESSAGE('THE FXD CODE IS %1',AccountType.Code);
                    if ProductFactory."Earns Interest" = true then begin
                        Account.Reset;
                        Account.SetRange(Account."No.", "Sacco Account"."No.");
                        Account.SetFilter(Account."Date Filter", DFilter);
                        if Account.Find('-') then begin
                            if Account."Relates to Business/Group" = true then begin
                                Account.CalcFields(Account."Balance (LCY)");
                                Bal := Account."Balance (LCY)";
                                DBALANCE := ROUND(((3 / 1200) * Bal) * 1, 0.05, '=');

                            end;

                            FixedDtype.Reset;
                            FixedDtype.SetRange(FixedDtype.Code, "Sacco Account"."Fixed Deposit Type");
                            if FixedDtype.Find('-') then begin
                                repeat
                                    FXDCODE := FixedDtype.Code;


                                    FDInterestCalc.Reset;
                                    FDInterestCalc.SetRange(FDInterestCalc.Code, "Sacco Account"."Fixed Deposit Type");
                                    if FDInterestCalc.Find('-') then begin
                                        repeat
                                            if (Bal >= FDInterestCalc."Minimum Amount") and (Bal <= FDInterestCalc."Maximum Amount") then begin
                                                if "Sacco Account"."Neg. Interest Rate" = 0 then
                                                    Rate := FDInterestCalc."Interest Rate"
                                                else
                                                    Rate := "Sacco Account"."Neg. Interest Rate";
                                                //MESSAGE('the rate is %1',Rate);
                                                DURATION := FixedDtype."No. of Months";
                                                FXDINterest := Bal * Power((1 + (Rate / 1200)), DURATION);
                                                FXDINterest := ROUND(FXDINterest - Bal, 2);
                                                //MESSAGE('the comp interest is %1',FXDINterest);
                                            end;


                                        until FDInterestCalc.Next = 0;


                                    end;
                                until FixedDtype.Next = 0;
                            end;







                            AccruedInt := FXDINterest;
                            //MESSAGE('%1',AccruedInt);
                            //Check Interest Buffer

                            IntBuffer.Reset;
                            IntBuffer.SetRange(IntBuffer."No.", "Sacco Account"."No.");
                            //TODO IntBuffer.SetRange(IntBuffer."Employer Code", "Sacco Account"."Product Type");
                            IntBuffer.SetRange(IntBuffer."Posting Date", Today);
                            if IntBuffer.Find('-') then begin
                                //**AccruedInt:=0;
                            end;

                            //End check interest buffer

                            if (AccruedInt > 0) then begin
                                //MESSAGE('%1',AccruedInt);
                                LineNo := LineNo + 10000;

                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := 'PURCHASES';
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Journal Batch Name" := 'INTCALC';
                                GenJournalLine."Document No." := DocNo;
                                GenJournalLine."External Document No." := "Sacco Account"."No.";
                                GenJournalLine."Account Type" := GenJournalLine."account type"::"G/L Account";
                                GenJournalLine."Account No." := ProductFactory."Interest Expense Account";
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine."Posting Date" := PDate;
                                GenJournalLine.Description := "Sacco Account".Name;
                                GenJournalLine.Validate(GenJournalLine."Currency Code");
                                //IF AccountType."Fixed Deposit" = TRUE THEN
                                //GenJournalLine.Amount:=AccruedInt
                                //ELSE

                                //AccruedInt:=AccruedInt+ROUND(((IntRate/1200)*Bal)*MidMonthFactor,0.05,'>');
                                GenJournalLine.Amount := AccruedInt;
                                //MESSAGE('THE FXD CODE IS %1',FixedDtype.Code);
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                GenJournalLine."Bal. Account No." := ProductFactory."Interest Payable Account";
                                GenJournalLine."Shortcut Dimension 1 Code" := "Sacco Account"."Global Dimension 1 Code";
                                GenJournalLine."Shortcut Dimension 2 Code" := "Sacco Account"."Global Dimension 2 Code";
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;
                                /*
                               //POST WITHHOLDING TAX

                               LineNo:=LineNo+10000;

                               GenJournalLine.INIT;
                               GenJournalLine."Journal Template Name":='PURCHASES';
                               GenJournalLine."Line No.":=LineNo;
                               GenJournalLine."Journal Batch Name":='INTCALC';
                               GenJournalLine."Document No.":=DocNo;
                               GenJournalLine."External Document No.":="Sacco Account"."No.";
                               GenJournalLine."Account Type":=GenJournalLine."Account Type"::"G/L Account";
                               GenJournalLine."Account No.":=ProductFactory."Interest Expense Account";
                               GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                               GenJournalLine."Posting Date":=PDate;
                               GenJournalLine.Description:='Witholding Tax on Int';
                               GenJournalLine.VALIDATE(GenJournalLine."Currency Code");
                               //IF AccountType."Fixed Deposit" = TRUE THEN
                               GenJournalLine.Amount:=AccruedInt*0.15;
                               //ELSE
                               //GenJournalLine.Amount:=ROUND(((IntRate/1200)*"Sacco Account"."Balance (LCY)")*MidMonthFactor*0.15,0.05,'>');
                               GenJournalLine.VALIDATE(GenJournalLine.Amount);
                               GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                               GenJournalLine."Bal. Account No.":='21413';
                               //GenJournalLine."Bal. Account No.":=AccountType."Interest Payable Account";
                               GenJournalLine."Shortcut Dimension 1 Code":="Sacco Account"."Global Dimension 1 Code";
                               GenJournalLine."Shortcut Dimension 2 Code":="Sacco Account"."Global Dimension 2 Code";
                               GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                               GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                               GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                               //IF GenJournalLine.Amount<>0 THEN
                               GenJournalLine.INSERT;



                               //POST FXD TO ACCOUNT

                               LineNo:=LineNo+10000;

                               GenJournalLine.INIT;
                               GenJournalLine."Journal Template Name":='PURCHASES';
                               GenJournalLine."Line No.":=LineNo;
                               GenJournalLine."Journal Batch Name":='INTCALC';
                               GenJournalLine."Document No.":=DocNo;
                               GenJournalLine."External Document No.":="Sacco Account"."No.";
                               GenJournalLine."Account Type":=GenJournalLine."Account Type"::Member;
                               IF ProductFactory.GET("Sacco Account"."Product Type") THEN BEGIN
                               IF "Sacco Account"."FD Maturity Instructions"="Sacco Account"."FD Maturity Instructions"::"Transfer to Saving" THEN BEGIN
                               IF ProductFactory."Fixed Deposit" = TRUE THEN
                               GenJournalLine."Account No.":="Sacco Account"."Savings Account"
                               //ELSE
                               //GenJournalLine."Account No.":="Sacco Account"."No.";
                               END ELSE IF "Sacco Account"."FD Maturity Instructions"="Sacco Account"."FD Maturity Instructions"::Capitalize THEN

                               GenJournalLine."Account No.":="Sacco Account"."No.";
                               END;
                               GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                               GenJournalLine."Posting Date":=PDate;
                               GenJournalLine.Description:='FXD Interest';
                               GenJournalLine.VALIDATE(GenJournalLine."Currency Code");
                               GenJournalLine.Amount:=-(AccruedInt-(AccruedInt*0.15));
                               GenJournalLine.VALIDATE(GenJournalLine.Amount);
                               GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                               GenJournalLine."Bal. Account No.":=ProductFactory."Interest Payable Account";
                               GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                               IF GenJournalLine.Amount<>0 THEN
                               GenJournalLine.INSERT;
                               */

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
                                //TODO SMSMessage."Batch No" := 'FIXED';
                                SMSMessage."Document No" := DocNo;
                                SMSMessage."Account No" := "Sacco Account"."No.";
                                SMSMessage."Date Entered" := Today;
                                SMSMessage."Time Entered" := Time;
                                // SMSMessage.Source := 'FIXED';
                                SMSMessage."Entered By" := UserId;
                                SMSMessage."System Created Entry" := true;
                                SMSMessage."Sent To Server" := SMSMessage."sent to server"::No;
                                SMSMessage."SMS Message" := 'Dear member, your fixed deposit has matured. Kindly contact the sacco to roll over' +
                                ' or withdraw your funds.';
                                SMSMessage."Telephone No" := "Sacco Account"."Phone No.";
                                SMSMessage.Insert;
                                ///END OF SMS


                                /*
                                //Post Transaction
                                GenJournalLine.RESET;
                                GenJournalLine.SETRANGE(GenJournalLine."Journal Template Name",'PURCHASES');
                                GenJournalLine.SETRANGE(GenJournalLine."Journal Batch Name",'INTCALC');
                                CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJournalLine);
                                MODIFY;




                                //Post New
                                GenJournalLine.RESET;
                                GenJournalLine.SETRANGE("Journal Template Name",'PURCHASES');
                                GenJournalLine.SETRANGE("Journal Batch Name",'INTCALC');
                                IF GenJournalLine.FIND('-') THEN BEGIN
                                CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post B",GenJournalLine);
                                END;

                                //Post New
                                */

                                //Post
                                GenJournalLine.Reset;
                                GenJournalLine.SetRange("Journal Template Name", 'PURCHASES');
                                GenJournalLine.SetRange("Journal Batch Name", 'INTCALC');
                                if GenJournalLine.Find('-') then begin
                                    repeat
                                        GLPosting.Run(GenJournalLine);
                                    until GenJournalLine.Next = 0;
                                end;


                                GenJournalLine.Reset;
                                GenJournalLine.SetRange("Journal Template Name", 'PURCHASES');
                                GenJournalLine.SetRange("Journal Batch Name", 'INTCALC');
                                GenJournalLine.DeleteAll;




                                //INTEREST BUFFER



                                IntBufferNo := IntBufferNo + 1;

                                InterestBuffer.Init;
                                //TODO InterestBuffer."Loan No." := IntBufferNo;
                                InterestBuffer."Member No." := "Sacco Account"."No.";
                                InterestBuffer."Loan Category" := Account."Product Type";
                                //TODO InterestBuffer."Interest Date" := Today;
                                //IF AccountType."Fixed Deposit" = TRUE THEN
                                //TODO InterestBuffer."Interest Amount" := AccruedInt;
                                //ELSE
                                //InterestBuffer."Interest Amount":=ROUND(((IntRate/1200)*"Sacco Account"."Balance (LCY)")*MidMonthFactor,0.05,'>');
                                //TODO InterestBuffer."User ID" := UserId;
                                //TODO  if InterestBuffer."Interest Amount" <> 0 then
                                InterestBuffer.Insert(true);


                            end;

                        end;
                    end;
                end;

                "Sacco Account"."Fixed Deposit Status" := "Sacco Account"."fixed deposit status"::Active;
                "Sacco Account".Modify;

                //**END;

            end;

            trigger OnPostDataItem()
            begin

                /*GenJournalLine.RESET;
                GenJournalLine.SETRANGE("Journal Template Name",'PURCHASES');
                GenJournalLine.SETRANGE("Journal Batch Name",'INTCALC');
                IF GenJournalLine.FIND('-') THEN BEGIN
                REPEAT
                GLPosting.RUN(GenJournalLine);
                UNTIL GenJournalLine.NEXT = 0;
                END;
                
                
                GenJournalLine.RESET;
                GenJournalLine.SETRANGE("Journal Template Name",'PURCHASES');
                GenJournalLine.SETRANGE("Journal Batch Name",'INTCALC');
                GenJournalLine.DELETEALL; */

            end;

            trigger OnPreDataItem()
            begin

                GenJournalLine.Reset;
                GenJournalLine.SetRange("Journal Template Name", 'PURCHASES');
                GenJournalLine.SetRange("Journal Batch Name", 'INTCALC');
                GenJournalLine.DeleteAll;

                //IF DocNo = '' THEN
                //ERROR('Please specify the Document No.');

                //IF PDate = 0D THEN
                //ERROR('Please specify the Posting Date.');

                DocNo := 'INT EARNED';
                if PDate = 0D then
                    //PDate := "Sacco Account"."FD Maturity Date";//TODAY;

                    InterestBuffer.Reset;
                // if InterestBuffer.Find('+') then
                //TODO IntBufferNo := InterestBuffer."Loan No.";

                //StartDate:=CALCDATE('-1M',CALCDATE('1D',TODAY));
                //MESSAGE('start date %1',StartDate);
                //IntDays:=(TODAY-StartDate)+1;
                //IntDays:=(PostEnd-PostStart)+1;
                //MESSAGE('the number of days %1',IntDays);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(PDate; PDate)
                {
                    ApplicationArea = All;
                    Caption = 'Posting Date';
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        GenJournalLine: Record "Gen. Journal Line";
        GLPosting: Codeunit "Gen. Jnl.-Post Line";
        Account: Record "Savings Accounts";
        ProductFactory: Record "Product Factory";
        LineNo: Integer;
        ChequeType: Record "Cheque Types";
        FDInterestCalc: Record "FD Interest Calculation Rules";
        InterestBuffer: Record "Loan Repayment Schedule";
        IntRate: Decimal;
        DocNo: Code[10];
        PDate: Date;
        IntBufferNo: Integer;
        MidMonthFactor: Decimal;
        DaysInMonth: Integer;
        StartDate: Date;
        IntDays: Integer;
        AsAt: Date;
        MinBal: Boolean;
        AccruedInt: Decimal;
        RIntDays: Integer;
        Bal: Decimal;
        DFilter: Text[50];
        FixedDtype: Record "Fixed Deposit Type";
        DURATION: Integer;
        Dfilter2: Date;
        Dfilter3: Text[30];
        PostStart: Date;
        PostEnd: Date;
        DBALANCE: Decimal;
        FXDCODE: Code[20];
        SMSMessage: Record "M-SACCO SMS Messages";
        Rate: Decimal;
        FXDINterest: Decimal;
        IntBuffer: Record "Interest Header";
        iEntryNo: Integer;
}
