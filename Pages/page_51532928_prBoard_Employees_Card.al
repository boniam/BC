#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532928 "prBoard Employees Card"
{
    PageType = Card;
    SourceTable = "prBoard Employees";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field("First Name"; Rec."First Name")
                {
                    ApplicationArea = All;
                }
                field("Middle Name"; Rec."Middle Name")
                {
                    ApplicationArea = All;
                }
                field("Last Name"; Rec."Last Name")
                {
                    ApplicationArea = All;
                }
                field(Mail; Rec.Mail)
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field("Board Member"; Rec."Board Member")
                {
                    ApplicationArea = All;
                }
                field("Department Code"; Rec."Department Code")
                {
                    ApplicationArea = All;
                }
                field("Bank Account Number"; Rec."Bank Account Number")
                {
                    ApplicationArea = All;
                }
                field("Bank Branch"; Rec."Bank Branch")
                {
                    ApplicationArea = All;
                }
                field("Branch Namecode"; Rec."Branch Namecode")
                {
                    ApplicationArea = All;
                }
                field("Branch name"; Rec."Branch name")
                {
                    ApplicationArea = All;
                }
                field("National ID"; Rec."National ID")
                {
                    ApplicationArea = All;
                }
                field("P.I.N"; Rec."P.I.N")
                {
                    ApplicationArea = All;
                }
                field("Posting Group"; Rec."Posting Group")
                {
                    ApplicationArea = All;
                }
                field("Pays SSF?"; Rec."Pays SSF?")
                {
                    ApplicationArea = All;
                }
            }
            part(Control18; "prBoard Payment")
            {
                SubPageLink = "No." = field("No.");
            }
        }
    }

    actions
    {
        area(creation)
        {
            action("Process Payroll")
            {
                ApplicationArea = All;
                Caption = 'Process Payroll';
                Image = MakeOrder;
                Promoted = true;

                trigger OnAction()
                begin
                    objPeriod.Reset;
                    objPeriod.SetRange(objPeriod.Closed, false);
                    if objPeriod.Find('-') then;
                    SelectedPeriod := objPeriod."Date Opened";

                    SalCard.Get(Rec."No.");

                    //Use CODEUNIT
                    HrEmployee.Reset;
                    HrEmployee.SetRange(HrEmployee."Board Member", true);
                    HrEmployee.SetRange(HrEmployee."No.", Rec."No.");
                    if HrEmployee.Find('-') then begin
                        //Progress Window
                        ProgressWindow.Open('Processing Salary for Employee No. #1#######');
                        repeat
                            //Progress Window
                            Sleep(100);
                            //Progress Window
                            //Suspended
                            //IF NOT SalCard. THEN BEGIN
                            ProgressWindow.Update(1, HrEmployee."No." + ':' + HrEmployee."First Name" + ' ' + HrEmployee."Middle Name" + ' ' + HrEmployee."Last Name");
                            //END;
                            payrollprocessingCasual.fnProcesspayroll(SelectedPeriod, HrEmployee."No.", HrEmployee."Pays SSF?");

                        until HrEmployee.Next = 0;
                        ////Progress Window
                        ProgressWindow.Close;
                    end;
                    //CODEUNIT

                    Commit;

                    //payrollprocessing.pa


                    BoardTransactions.Reset;
                    BoardTransactions.SetRange(BoardTransactions."No.", Rec."No.");
                    BoardTransactions.SetRange(BoardTransactions.Date, SelectedPeriod);


                    Report.Run(Report::"prBoard Payslip", true, false, BoardTransactions);
                    //
                    /*
                    employees.RESET;
                    employees.SETRANGE(employees."No.", "No.");
                    REPORT.RUN(REPORT::"prBoard Payslip 2", TRUE, FALSE, employees);
                    */

                end;
            }
        }
    }

    var
        BoardTransactions: Record "PR Board Transactions";
        employees: Record "prBoard Employees";
        payrollprocessingCasual: Codeunit "PrPayroll Processing Casual";
        objEmp: Record "HR Employees";
        SalCard: Record "prBoard Employees";
        objPeriod: Record "PR Payroll Periods";
        SelectedPeriod: Date;
        PeriodName: Text[30];
        PeriodMonth: Integer;
        PeriodYear: Integer;
        HrEmployee: Record "prBoard Employees";
        Employee: Record "prBoard Employees";
        ProgressWindow: Dialog;
        prPeriodTransactions: Record "PR Board Transactions";
}

