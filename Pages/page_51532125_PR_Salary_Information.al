#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532125 "PR Salary Information"
{
    AutoSplitKey = false;
    Caption = 'Payment Information';
    DelayedInsert = true;
    LinksAllowed = false;
    PageType = ListPart;
    PromotedActionCategories = 'New,Process,Reports,Approval,Budgetary Control,Cancellation,Category7_caption,Category8_caption,Category9_caption,Category10_caption';
    SourceTable = "PR Salary Card";

    layout
    {
        area(content)
        {
            repeater("Payment Info")
            {
                Caption = 'Payment Info';
                field("Basic Pay"; Rec."Basic Pay")
                {
                    ApplicationArea = All;
                }
                field("Days Worked"; Rec."Days Worked")
                {
                    ApplicationArea = All;
                }
                field("Rate Per Day"; Rec."Rate Per Day")
                {
                    ApplicationArea = All;
                }
                field("Payment Mode"; Rec."Payment Mode")
                {
                    ApplicationArea = All;
                }
                field(Currency; Rec.Currency)
                {
                    ApplicationArea = All;
                }
                field("Pays NSSF"; Rec."Pays NSSF")
                {
                    ApplicationArea = All;
                }
                field("Pays NHIF"; Rec."Pays NHIF")
                {
                    ApplicationArea = All;
                }
                field("Pays PAYE"; Rec."Pays PAYE")
                {
                    ApplicationArea = All;
                }
                field("Disable Personal Relief?"; Rec."Disable Personal Relief?")
                {
                    ApplicationArea = All;
                }
                field("Disable NHIF Relief"; Rec."Disable NHIF Relief")
                {
                    ApplicationArea = All;
                }
                field("Insurance Certificate?"; Rec."Insurance Certificate?")
                {
                    ApplicationArea = All;
                }
                field("Gratuity Amount"; Rec."Gratuity Amount")
                {
                    ApplicationArea = All;
                }
                field("Suspend Pay"; Rec."Suspend Pay")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin

                        if Rec."Suspend Pay" = true then begin
                            Question := 'Suspending means the staff will NOT be paid for [' + PeriodName + '].';
                            Question := Question + '\If any transactions had been posted for [' + PeriodName + '], the system will delete them.\';
                            Question := Question + '\Do you wish to suspend the pay for the staff?';
                            Answer := Dialog.Confirm(Question, false);
                            if Answer = false then begin
                                Rec."Suspend Pay" := false;
                                Rec."Suspension Reasons" := '';
                                Rec."Suspension Date" := Today;
                            end;

                            if Answer = true then begin
                                PeriodTrans.Reset;
                                PeriodTrans.SetRange(PeriodTrans."Employee Code", Rec."Employee Code");
                                PeriodTrans.SetRange(PeriodTrans."Payroll Period", CurrentMonth);
                                PeriodTrans.DeleteAll;
                            end;
                        end;

                        if Rec."Suspend Pay" = false then Rec."Suspension Reasons" := '';
                    end;
                }
                field("Suspension Date"; Rec."Suspension Date")
                {
                    ApplicationArea = All;
                }
                field("Suspension Reasons"; Rec."Suspension Reasons")
                {
                    ApplicationArea = All;
                    MultiLine = false;
                }
                field("Cumm BasicPay"; Rec."Cumm BasicPay")
                {
                    ApplicationArea = All;
                }
                field("Cumm GrossPay"; Rec."Cumm GrossPay")
                {
                    ApplicationArea = All;
                }
                field("Cumm NetPay"; Rec."Cumm NetPay")
                {
                    ApplicationArea = All;
                }
                field("Cumm Allowances"; Rec."Cumm Allowances")
                {
                    ApplicationArea = All;
                }
                field("Cumm Deductions"; Rec."Cumm Deductions")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Cumm PAYE"; Rec."Cumm PAYE")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Cumm NSSF"; Rec."Cumm NSSF")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Cumm Pension"; Rec."Cumm Pension")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Cumm HELB"; Rec."Cumm HELB")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Cumm NHIF"; Rec."Cumm NHIF")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Disable Payee"; Rec."Disable Payee")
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
        //Get the open period
        objPeriod.Reset;
        objPeriod.SetRange(objPeriod.Closed, false);
        if objPeriod.Find('-') then begin
            CurrentMonth := objPeriod."Date Opened";
            PeriodName := objPeriod."Period Name";
        end;
    end;

    var
        BasicSalary: Decimal;
        Qtn: label '''Leave without saving changes?''';
        Question: Text[200];
        Answer: Boolean;
        objPeriod: Record "PR Payroll Periods";
        CurrentMonth: Date;
        PeriodName: Text[30];
        PeriodTrans: Record "PR Period Transactions";
}

