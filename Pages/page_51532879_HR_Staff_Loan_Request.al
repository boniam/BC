#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532879 "HR Staff Loan Request"
{
    SourceTable = "HR Staff Loan Request";

    layout
    {
        area(content)
        {
            group(Control1000000002)
            {
                field("Loan No."; Rec."Loan No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Loan Type"; Rec."Loan Type")
                {
                    ApplicationArea = All;
                }
                field("Loan Description"; Rec."Loan Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Emp No."; Rec."Emp No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Emp Name"; Rec."Emp Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Date Created"; Rec."Date Created")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Amount Requested"; Rec."Amount Requested")
                {
                    ApplicationArea = All;
                    Editable = AmountRequestedEditable;
                }
                field("Amount Approved"; Rec."Amount Approved")
                {
                    ApplicationArea = All;
                    Editable = AmountApprovedEditable;
                }
                field("Loan Disbursement Date"; Rec."Loan Disbursement Date")
                {
                    ApplicationArea = All;
                    Editable = LoanDisbDateEditable;
                }
                field(Interest; Rec.Interest)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("New Car"; Rec."New Car")
                {
                    ApplicationArea = All;
                    Editable = Logbookeditable;
                    Enabled = Logbookeditable;
                }
                field(Plot; Rec.Plot)
                {
                    ApplicationArea = All;
                }
                field(Building; Rec.Building)
                {
                    ApplicationArea = All;
                }
                field("No of Instalments"; Rec."No of Instalments")
                {
                    ApplicationArea = All;
                    Editable = NoofInstEdiatble;
                }
                field("Instalments Amount"; Rec."Instalments Amount")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Amount Paid"; Rec."Amount Paid")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Balance; Rec.Balance)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Supervisor Email"; Rec."Supervisor Email")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Supervisor; Rec.Supervisor)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Car Reg No"; Rec."Car Reg No")
                {
                    ApplicationArea = All;
                    Editable = CarloanEditable;
                    Enabled = CarloanEditable;
                }
                field("Log Book No"; Rec."Log Book No")
                {
                    ApplicationArea = All;
                    Editable = Logbookeditable;
                    Enabled = Logbookeditable;
                }
                field("Driving Licence No"; Rec."Driving Licence No")
                {
                    ApplicationArea = All;
                    Editable = DriverlicenceNoEditable;
                    HideValue = DriverlicenceNoEditable;
                }
                field("Insurance Company"; Rec."Insurance Company")
                {
                    ApplicationArea = All;
                    Editable = DriverlicenceNoEditable;
                    Enabled = DriverlicenceNoEditable;
                }
                field("Insurance No."; Rec."Insurance No.")
                {
                    ApplicationArea = All;
                    Editable = DriverlicenceNoEditable;
                    Enabled = DriverlicenceNoEditable;
                }
                field("Repayment Frequency"; Rec."Repayment Frequency")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Selected; Rec.Selected)
                {
                    ApplicationArea = All;
                }
                field("Outstanding Interest"; Rec."Outstanding Interest")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(NetPay; Rec.NetPay)
                {
                    ApplicationArea = All;
                }
            }
            part(Control1000000000; "HR Staff Loan Guarantors")
            {
                SubPageLink = "Loan No" = field("Loan No.");
            }
        }
    }

    actions
    {
    }

    var
        WhichDay: Integer;
        RepayCode: Code[10];
        Lprincipal: Decimal;
        LInterest: Decimal;
        HREmp: Record "HR Employees";
        EmpJobDesc: Text[50];
        HRJobs: Record "HR Jobs";
        SupervisorName: Text[60];
        smtp: Codeunit "Email Message";
        EMAIL: Codeunit Email;
        Recipients: List of [text];
        CcRecipients: List of [text];
        bccRecipients: List of [text];
        URL: Text[500];
        dAlloc: Decimal;
        dEarnd: Decimal;
        dTaken: Decimal;
        dLeft: Decimal;
        cReimbsd: Decimal;
        cPerDay: Decimal;
        cbf: Decimal;
        HRSetup: Record "HR Setup";
        EmpDept: Text[30];
        HRLeaveApp: Record "HR Leave Application";
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None",JV,"Member Closure","Account Opening",Batch,"Payment Voucher","Petty Cash",Requisition,Loan,Interbank,Imprest,Checkoff,"FOSA Account Opening",StandingOrder,HRJob,HRLeave,HRTraining,"HREmp Requsition",MicroTrans,"Account Reactivation","Overdraft ",BLA,"Benevolent Fund","Staff Claim",TransportRequisition,FuelRequisition,DailyWorkTicket,StaffLoan,HRBatch,Overtime,FTransfer,"Edit Member","Loan Officer",HREmp;
        ApprovalEntries: Page "Approval Entries";
        HRLeaveLedgerEntries: Record "HR Leave Ledger Entries";
        EmpName: Text[70];
        ApprovalComments: Page "Approval Comments";
        [InDataSet]
        "Application CodeEditable": Boolean;
        [InDataSet]
        "Leave TypeEditable": Boolean;
        [InDataSet]
        "Days AppliedEditable": Boolean;
        [InDataSet]
        "Responsibility CenterEditable": Boolean;
        [InDataSet]
        "Start DateEditable": Boolean;
        [InDataSet]
        "Leave Allowance AmountEditable": Boolean;
        LoanApp: Record "HR Staff Loan Request";
        [InDataSet]
        RelieverEditable: Boolean;
        [InDataSet]
        RequestLeaveAllowanceEditable: Boolean;
        [InDataSet]
        SupervisorEditable: Boolean;
        [InDataSet]
        "Cell Phone NumberEditable": Boolean;
        [InDataSet]
        "Details of ExaminationEditable": Boolean;
        [InDataSet]
        "Date of ExamEditable": Boolean;
        [InDataSet]
        NumberofPreviousAttemptsEditab: Boolean;
        NoSeriesMgt: Codeunit NoSeriesManagement;
        UserSetup: Record "User Setup";
        varDaysApplied: Integer;
        HRLeaveTypes: Record "HR Leave Types";
        BaseCalendarChange: Record "Base Calendar Change";
        ReturnDateLoop: Boolean;
        mSubject: Text[250];
        ApplicantsEmail: Text[30];
        LeaveGjline: Record "HR Leave Journal Template";
        "LineNo.": Integer;
        sDate: Record Date;
        Customized: Record "HR Leave Calendar Lines";
        HREmailParameters: Record "HR E-Mail Parameters";
        HRLeavePeriods: Record "HR Leave Periods";
        HRJournalBatch: Record "HR Leave Journal Batch";
        InPeriod: DateFormula;
        Qcounter: Integer;
        GrPrinciple: Integer;
        LoansR: Record "HR Staff Loan Request";
        LoanAmount: Decimal;
        InterestRate: Decimal;
        RepayPeriod: Integer;
        InitialInstal: Decimal;
        Lbalance: Decimal;
        Rundate: Date;
        InstalNo: Integer;
        TotalMRepay: Decimal;
        RunningDate: Date;
        AmountRequestededitable: Boolean;
        AmountApprovedEditable: Boolean;
        LoanDisbDateEditable: Boolean;
        NoofInstEdiatble: Boolean;
        CarloanEditable: Boolean;
        Logbookeditable: Boolean;
        DriverlicenceNoEditable: Boolean;
        grinterest: Integer;
        InitialGraceInt: Decimal;
        RepayInterval: DateFormula;
        Qprinciple: Decimal;
}

