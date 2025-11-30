#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532007 "HR Leave Year - Close"
{
    TableNo = "HR Leave Periods";

    trigger OnRun()
    begin
        AccountingPeriod.Copy(Rec);
        Code;
        Rec := AccountingPeriod;
    end;

    var
        Text001: label 'You must create a new fiscal year before you can close the old year.';
        Text002: label 'This function closes the fiscal year from %1 to %2. ';
        Text003: label 'Once the fiscal year is closed it cannot be opened again, and the periods in the fiscal year cannot be changed.\\';
        Text004: label 'Do you want to close the fiscal year?';
        LeaveTypes: Record "HR Leave Types";
        LeaveLedgerEntries2: Record "HR Leave Ledger Entries";
        DaystoCarryOver: Decimal;
        LeaveBalance: Decimal;
        Employees: Record "HR Employees";
        AccountingPeriod: Record "HR Leave Periods";
        AccountingPeriod2: Record "HR Leave Periods";
        AccountingPeriod3: Record "HR Leave Periods";
        FiscalYearStartDate: Date;
        FiscalYearEndDate: Date;
        LeaveLedgerEntries: Record "HR Leave Ledger Entries";
        HRJournalBatch: Record "HR Leave Journal Batch";
        HRSetup: Record "HR Setup";
        HRJournalLine: Record "HR Leave Journal Line";
        "LineNo.": Integer;
        Txt006: label 'There are no Leave Type Defined as Annual in the Leave Types';

    local procedure "Code"()
    begin
        begin
          AccountingPeriod2.SetRange(Closed,false);
          AccountingPeriod2.Find('-');

          FiscalYearStartDate := AccountingPeriod2."Starting Date";
          //error(format(FiscalYearStartDate));
          AccountingPeriod := AccountingPeriod2;
          AccountingPeriod.TestField(AccountingPeriod."New Fiscal Year",true);

          AccountingPeriod2.SetRange("New Fiscal Year",true);
          if AccountingPeriod2.Find('>') then begin
          //error(format(AccountingPeriod2."Starting Date"));
            //Set the fiscal year end date to be the 1st Day of the Next Month
             FiscalYearEndDate := CalcDate('<-1D>',AccountingPeriod2."Starting Date");
            //error(format(FiscalYearEndDate));

            AccountingPeriod3 := AccountingPeriod2;
            AccountingPeriod2.SetRange("New Fiscal Year");
            AccountingPeriod2.Find('<');
          end else
            Error(Text001);

          if not
             Confirm(
               Text002 +
               Text003 +
               Text004,false,
               FiscalYearStartDate,FiscalYearEndDate)
          then
            exit;

          AccountingPeriod.Reset;

          AccountingPeriod.SetRange(AccountingPeriod."Starting Date",FiscalYearStartDate,AccountingPeriod2."Starting Date");
          AccountingPeriod.ModifyAll(AccountingPeriod.Closed,true);

          AccountingPeriod.SetRange(AccountingPeriod."Starting Date",FiscalYearStartDate,AccountingPeriod3."Starting Date");
          AccountingPeriod.ModifyAll(AccountingPeriod."Date Locked",true);

          AccountingPeriod.Reset;
        end;
        //Mark Ledger Entries for that Period as Closed
          LeaveLedgerEntries.Reset;
          LeaveLedgerEntries.SetRange(LeaveLedgerEntries."Leave Start Date",FiscalYearStartDate,AccountingPeriod3."Starting Date");
          if LeaveLedgerEntries.FindSet then begin
            repeat
              LeaveLedgerEntries.Closed := true;
              LeaveLedgerEntries.Modify;
            until LeaveLedgerEntries.Next = 0;
          end;

                    //Carry Forward Leave Balances
                    HRJournalBatch.Reset;
                    HRSetup.Get;
                    HRSetup.TestField(HRSetup."Default Leave Posting Template");
                    HRSetup.TestField(HRSetup."Positive Leave Posting Batch");

                    HRJournalBatch.Get(HRSetup."Default Leave Posting Template",HRSetup."Positive Leave Posting Batch");

                    //Check whether Journal Line has any entries
                    HRJournalLine.Reset;
                    HRJournalLine.SetRange(HRJournalLine."Journal Template Name",HRSetup."Default Leave Posting Template");
                    HRJournalLine.SetRange(HRJournalLine."Journal Batch Name",HRSetup."Positive Leave Posting Batch");
                    if HRJournalLine.Find('-') then
                      HRJournalLine.DeleteAll;

                    "LineNo." := 0;


                      //Get employees whose balances to carry over
                      Employees.Reset;
                      Employees.SetRange(Employees.Status,Employees.Status::Active);
                      if Employees.Find('-') then begin

                          repeat
                          LeaveBalance := 0;
                          DaystoCarryOver := 0;
                          LeaveLedgerEntries2.Reset;
                          LeaveLedgerEntries2.SetRange(LeaveLedgerEntries2."Leave Start Date",FiscalYearStartDate,AccountingPeriod3."Starting Date");
                          LeaveLedgerEntries2.SetRange(LeaveLedgerEntries2."Staff No.",Employees."No.");
                          LeaveLedgerEntries2.SetRange(LeaveLedgerEntries2."Is For Annual Leave",true);
                          if LeaveLedgerEntries2.FindSet then begin
                            repeat
                              LeaveBalance := LeaveBalance + LeaveLedgerEntries2."No. of days";
                            until LeaveLedgerEntries2.Next = 0;

                            //Get Maximum Days to Carry Over
                            LeaveTypes.Reset;
                            LeaveTypes.SetRange(LeaveTypes."Is Annual Leave",true);
                            if LeaveTypes.Find('-') then begin
                              if LeaveTypes."Carry Forward Allowed" = true then begin
                                if LeaveBalance > LeaveTypes."Max Carry Forward Days" then
                                DaystoCarryOver := LeaveTypes."Max Carry Forward Days"
                                else
                                DaystoCarryOver := LeaveBalance;
                              end;
                            end
                            else Error(Txt006);

                          end;


                                //Populate Journal Lines
                                "LineNo." := "LineNo." + 1000;

                                HRJournalLine.Init;
                                HRJournalLine."Journal Template Name" := HRSetup."Default Leave Posting Template";
                                HRJournalLine."Journal Batch Name" := HRSetup."Positive Leave Posting Batch";
                                HRJournalLine."Line No.":= "LineNo.";
                                HRJournalLine."Leave Calendar Code" := Format(AccountingPeriod3."Starting Date");
                                HRJournalLine."Document No." := Format(AccountingPeriod3."Starting Date");
                                HRJournalLine."Staff No." := Employees."No.";
                                HRJournalLine.Validate(HRJournalLine."Staff No.");
                                HRJournalLine."Posting Date" := Today;
                                HRJournalLine."Leave Entry Type" := HRJournalLine."leave entry type"::Reimbursement;
                                HRJournalLine."Leave Approval Date" := Today;
                                HRJournalLine.Description := Format(AccountingPeriod3."Starting Date");
                                HRJournalLine."Leave Type" := LeaveTypes.Code;
                                HRJournalLine."No. of Days" := DaystoCarryOver;

                                HRJournalLine.Insert(true);

                          until Employees.Next = 0;

                        //Post Journal
                        HRJournalLine.Reset;
                        HRJournalLine.SetRange("Journal Template Name",HRSetup."Default Leave Posting Template");
                        HRJournalLine.SetRange("Journal Batch Name",HRSetup."Positive Leave Posting Batch");
                        if HRJournalLine.Find('-') then begin
                            Codeunit.Run(Codeunit::"HR Leave Jnl.-Post",HRJournalLine);
                        end;

                    end;

            //END //ELSE
            //ERROR(Txt002);
          //END;
    end;


    procedure fnLeavebalance(lvApplicationcode: Code[10];lvLeavetype: Code[10];lvStaffno: Code[10];lvBalance: Decimal)
    var
        lvLeavebalance: Record "HR Employees";
        HRLeaveTypes: Record "HR Leave Types";
    begin
        /*IF Balance = 0 THEN EXIT;
        WITH fnLeavebalance DO BEGIN
            INIT;
            "No.":= Staffno;
            "Transaction Code" := TCode;
            "Group Text" := TGroup;
            "Transaction Name" := Description;
            INSERT;
          //Update the prEmployee Transactions  with the Amount
           fnLeavebalance( "No.","Transaction Code",Amount,"Period Month","Period Year","Payroll Period");
        END;
        
        
        lvLeavebalance.RESET;
        lvLeavebalance.SETRANGE(lvLeavebalance."No.",lvStaffno);
        lvLeavebalance.SETRANGE(lvLeavebalance."Leave Type Filter",lvLeavetype);
        
        IF lvLeavebalance.FIND('-') THEN BEGIN
        IF lvLeavebalance."Leave Balance" >=  HRLeaveTypes."Max Carry Forward Days" THEN BEGIN
        lvLeavebalance."Reimbursed Leave Days":=HRLeaveTypes."Max Carry Forward Days";
        END ELSE IF
        lvLeavebalance."Leave Balance" < HRLeaveTypes."Max Carry Forward Days" THEN
        lvLeavebalance."Reimbursed Leave Days":=lvLeavebalance."Leave Balance";
        lvLeavebalance.MODIFY;
        
        
        SETFILTER("Leave Type Filter","HR Employees".GETFILTER("HR Employees"."Leave Type Filter"));
        
        HRLeaveTypes.GET("HR Employees".GETFILTER("Leave Type Filter"));
        
        VALIDATE("Allocated Leave Days");
        
        IF "HR Employees"."Leave Balance" >=  HRLeaveTypes."Max Carry Forward Days" THEN BEGIN
        "HR Employees"."Reimbursed Leave Days":=HRLeaveTypes."Max Carry Forward Days";
        END ELSE IF
        "HR Employees"."Leave Balance" < HRLeaveTypes."Max Carry Forward Days" THEN
        "HR Employees"."Reimbursed Leave Days":="HR Employees"."Leave Balance";
        "HR Employees".MODIFY;
        
        END;
          */

    end;
}
