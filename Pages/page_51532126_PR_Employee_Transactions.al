#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532126 "PR Employee Transactions"
{
    Caption = 'Transaction List';
    PageType = List;
    PromotedActionCategories = 'New,Process,Reports,Approval,Budgetary Control,Cancellation,Category7_caption,Category8_caption,Category9_caption,Category10_caption';
    SourceTable = "PR Employee Transactions";

    layout
    {
        area(content)
        {
            repeater(Control1102755000)
            {
                field("Transaction Code"; Rec."Transaction Code")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        blnIsLoan := false;

                        PRTransactionCodes.Reset;
                        PRTransactionCodes.SetRange(PRTransactionCodes."Transaction Code", Rec."Transaction Code");
                        if PRTransactionCodes.Find('-') then
                            Rec."Transaction Name" := PRTransactionCodes."Transaction Name";
                        Rec."Sacco loan" := PRTransactionCodes."IsCoop/LnRep";

                        Rec."Payroll Period" := SelectedPeriod;
                        Rec."Period Month" := PeriodMonth;
                        Rec."Period Year" := PeriodYear;

                        if PRTransactionCodes."Special Transactions" = 8 then blnIsLoan := true;

                        if PRTransactionCodes."Is Formula" = true then begin
                            empCode := Rec."Employee Code";
                            //CLEAR(objOcx);
                            // curTransAmount:=objOcx.fnDisplayFrmlValues(empCode,PeriodMonth,PeriodYear,PRTransactionCodes.Formula);
                            Rec.Amount := curTransAmount;
                        end;

                        //*************ENTER IF EMPLOYER DEDUCTION IS SET UP
                        curTransAmount := 0;

                        if PRTransactionCodes."Include Employer Deduction" = true then begin
                            //  curTransAmount:=objOcx.fnDisplayFrmlValues(empCode,PeriodMonth,PeriodYear,PRTransactionCodes."Is Formula for employer");
                            Rec."Employer Amount" := curTransAmount;
                        end;


                        //  ******************* FOR NIB MWEA *****************************************

                        //  **************************************************************************
                    end;
                }
                field("Transaction Name"; Rec."Transaction Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Payroll Period"; Rec."Payroll Period")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("No of Units"; Rec."No of Units")
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        if (blnIsLoan = true) and (Rec.Balance > 0) and (Rec.Amount > 0) then begin
                            Rec."#of Repayments" := ROUND(Rec.Balance / Rec.Amount, 1, '>');
                            Rec."#of Repayments" := ROUND(Rec."#of Repayments", 1, '>');
                        end;
                    end;
                }
                field(Balance; Rec.Balance)
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        if (blnIsLoan = true) and (Rec.Balance > 0) and (Rec.Amount > 0) then begin
                            Rec."#of Repayments" := ROUND(Rec.Balance / Rec.Amount, 1, '>');
                            Rec."#of Repayments" := ROUND(Rec."#of Repayments", 1, '>');
                        end;
                    end;
                }
                field("Reference No"; Rec."Reference No")
                {
                    ApplicationArea = All;
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                }
                field("Stop for Next Period"; Rec."Stop for Next Period")
                {
                    ApplicationArea = All;
                }
                field("Amortized Loan Total Repay Amt"; Rec."Amortized Loan Total Repay Amt")
                {
                    ApplicationArea = All;
                }
                field(Stopped; Rec.Stopped)
                {
                    ApplicationArea = All;
                }
                field("Exempt from Interest"; Rec."Exempt from Interest")
                {
                    ApplicationArea = All;
                }
                field("Loan Interest Rate"; Rec."Loan Interest Rate")
                {
                    ApplicationArea = All;
                }
                field("Loan Number"; Rec."Loan Number")
                {
                    ApplicationArea = All;
                }
                field("#of Repayments"; Rec."#of Repayments")
                {
                    ApplicationArea = All;
                }
                field("Original Amount"; Rec."Original Amount")
                {
                    ApplicationArea = All;
                }
                field(Subledger; Rec.Subledger)
                {
                    ApplicationArea = All;
                }
                field("Subledger Account"; Rec."Subledger Account")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnInit()
    begin
        objPeriod.Reset;
        objPeriod.SetRange(objPeriod.Closed, false);
        if objPeriod.Find('-') then begin
            SelectedPeriod := objPeriod."Date Opened";
            PeriodName := objPeriod."Period Name";
            PeriodMonth := objPeriod."Period Month";
            PeriodYear := objPeriod."Period Year";
            //objEmpTrans.RESET;
            //objEmpTrans.SETRANGE("Payroll Period",SelectedPeriod);
        end;

        //Filter per period  - Dennis
        Rec.SetFilter(Rec."Payroll Period", Format(objPeriod."Date Opened"));
        //objPeriod.SETFILTER(objPeriod.Closed,'FALSE');
    end;

    trigger OnOpenPage()
    begin
        Rec.SetFilter(Rec."Payroll Period", Format(objPeriod."Date Opened"));
    end;

    var
        PRTransactionCodes: Record "prTransaction Codes";
        SelectedPeriod: Date;
        objPeriod: Record "PR Payroll Periods";
        PeriodName: Text[30];
        PeriodTrans: Record "PR Period Transactions";
        PeriodMonth: Integer;
        PeriodYear: Integer;
        blnIsLoan: Boolean;
        transType: Text[30];
        strExtractedFrml: Text[30];
        curTransAmount: Decimal;
        empCode: Text[30];
        PREmployeeTrans: Record "PR Employee Transactions";
        i: Integer;
        HREmp: Record "HR Employees";
    //[RunOnClient]
    // MyValue: dotnet Interaction;
}

