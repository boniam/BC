#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532082 "HR Leave Adjustment"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem("HR Employees"; "HR Employees")
        {
            DataItemTableView = sorting("No.") order(ascending) where(Status = filter(Active));
            RequestFilterFields = "No.", "Global Dimension 1 Code", "Global Dimension 2 Code";
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin

                "HR Employees".TestField(Gender);
                "HR Employees".TestField("Global Dimension 1 Code");
                "HR Employees".TestField("Global Dimension 2 Code");

                //Get current leave period
                HRLeaveCal.Reset;
                HRLeaveCal.SetRange(HRLeaveCal."Current Leave Calendar", true);
                if HRLeaveCal.Find('-') then begin
                    HRLeaveTypes.Reset;
                    if LeaveTypeFilter <> '' then begin
                        HRLeaveTypes.SetRange(HRLeaveTypes.Code, LeaveTypeFilter);
                    end;

                    if HRLeaveTypes.Find('-') then begin
                        repeat
                            HRLeaveLedger.SetRange(HRLeaveLedger."Staff No.", "HR Employees"."No.");
                            HRLeaveLedger.SetRange(HRLeaveLedger."Leave Type", HRLeaveTypes.Code);
                            HRLeaveLedger.SetRange(HRLeaveLedger."Leave Entry Type", LeaveEntryType);
                            HRLeaveLedger.SetRange(HRLeaveLedger."Leave Calendar Code", HRLeaveCal."Calendar Code");
                            if not HRLeaveLedger.Find('-') then begin
                                OK := CheckGender("HR Employees", HRLeaveTypes);
                                if OK then begin
                                    begin
                                        HRJournalLine.Init;
                                        HRJournalLine."Journal Template Name" := Text0001;
                                        HRJournalLine.Validate(HRJournalLine."Journal Template Name");

                                        HRJournalLine."Journal Batch Name" := Format(BatchName);
                                        HRJournalLine."Line No." := HRJournalLine."Line No." + 1000;

                                        HRJournalLine."Leave Calendar Code" := HRLeaveCal."Calendar Code";
                                        HRJournalLine.Validate(HRJournalLine."Leave Calendar Code");

                                        HRJournalLine."Leave Period Start Date" := HRLeaveCal."Start Date";
                                        HRJournalLine.Validate(HRJournalLine."Leave Period Start Date");

                                        HRJournalLine."Staff No." := "HR Employees"."No.";
                                        HRJournalLine.Validate(HRJournalLine."Staff No.");

                                        HRJournalLine."Posting Date" := Today;
                                        HRJournalLine.Description := PostingDescription;

                                        HRJournalLine."Leave Entry Type" := LeaveEntryType;
                                        HRJournalLine."Leave Type" := HRLeaveTypes.Code;
                                        HRJournalLine."Document No." := HRLeaveCal."Calendar Code";

                                        HRJournalLine."Global Dimension 1 Code" := "HR Employees"."Global Dimension 1 Code";
                                        HRJournalLine.Validate(HRJournalLine."Global Dimension 1 Code");

                                        HRJournalLine."Global Dimension 2 Code" := "HR Employees"."Global Dimension 2 Code";
                                        HRJournalLine.Validate(HRJournalLine."Global Dimension 2 Code");
                                        HRJournalLine."No. of Days" := HRLeaveTypes.Days;

                                        HRJournalLine.Insert(true);

                                    end;
                                end;
                            end else begin
                                Error('Allocation has already been done');
                            end;
                        until HRLeaveTypes.Next = 0;
                    end else begin
                        Error('No Leave Type found within the applied filters [%1]', HRLeaveTypes.GetFilters);
                    end;
                end else begin
                    Error('No Leave Period have been created');
                end;
            end;
        }
        dataitem("HR Leave Types"; "HR Leave Types")
        {
            RequestFilterFields = "Code";
            column(ReportForNavId_2; 2)
            {
            }
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(LeaveEntryType; LeaveEntryType)
                {
                    ApplicationArea = All;
                    Caption = 'Leave Entry Type';
                }
                field(PostingDescription; PostingDescription)
                {
                    ApplicationArea = All;
                    Caption = 'Posting Description';
                }
                field(BatchName; BatchName)
                {
                    ApplicationArea = All;
                    Caption = 'Batch Name';
                }
            }
        }

        actions
        {
        }

        trigger OnOpenPage()
        begin
            PostingDescription := 'Leave Allocation on ' + Format(Today);
        end;
    }

    labels
    {
    }

    trigger OnPostReport()
    begin
        Message('Process complete');
    end;

    trigger OnPreReport()
    begin
        if PostingDescription = '' then Error('Please enter posting description');

        begin
            if not HRJournalLine.IsEmpty then begin
                if Confirm(Text0002 + Text0003, false, HRJournalLine.Count, UpperCase(HRJournalLine.TableCaption), Text0001, BatchName) = true then begin
                    HRJournalLine.DeleteAll;
                end else begin
                    Error('Process aborted');
                end;
            end;
        end;

        //Get Leave type filter
        LeaveTypeFilter := "HR Leave Types".GetFilter("HR Leave Types".Code);
    end;

    var
        AllocationDone: Boolean;
        HRLeaveTypes: Record "HR Leave Types";
        HRLeaveLedger: Record "HR Leave Ledger Entries";
        LeaveEntryType: Option Postive,Negative,Reimbursement;
        OK: Boolean;
        HRJournalLine: Record "HR Leave Journal Line";
        PostingDescription: Text;
        BatchName: Option POSITIVE,NEGATIVE;
        JournalTemplate: Code[20];
        Text0001: label 'LEAVE';
        Text0002: label 'There are [%1] entries in [%2  TABLE], Journal Template Name - [%3], Journal Batch Name [%4]';
        Text0003: label '\\Do you want to proceed and overwite these entries?';
        LeaveTypeFilter: Text;
        i: Integer;
        HRLeaveCal: Record "HR Leave Calendar";


    procedure CheckGender(Emp: Record "HR Employees"; LeaveType: Record "HR Leave Types") Allocate: Boolean
    begin
        if Emp.Gender = Emp.Gender::Male then begin
            if LeaveType.Gender = LeaveType.Gender::Male then Allocate := true;
        end;

        if Emp.Gender = Emp.Gender::" " then begin
            if LeaveType.Gender = LeaveType.Gender::Female then Allocate := true;
        end;

        if LeaveType.Gender = LeaveType.Gender::Both then Allocate := true;
        exit(Allocate);

        if Emp.Gender <> LeaveType.Gender then Allocate := false;

        exit(Allocate);
    end;
}
