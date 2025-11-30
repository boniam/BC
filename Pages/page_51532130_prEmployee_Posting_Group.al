#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532130 "prEmployee Posting Group"
{
    ApplicationArea = All;
    PageType = List;
    SourceTable = "prEmployee Posting Group";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1102756000)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Salary Account"; Rec."Salary Account")
                {
                    ApplicationArea = All;
                }
                field("Income Tax Account"; Rec."Income Tax Account")
                {
                    ApplicationArea = All;
                }
                field("SSF Employer Account"; Rec."SSF Employer Account")
                {
                    ApplicationArea = All;
                    Caption = 'SSF Employer Expense Account';
                }
                field("H EMPLOYER ACC"; Rec."H EMPLOYER ACC")
                {
                    ApplicationArea = All;
                }
                field("H EMPLOYEE ACC"; Rec."H EMPLOYEE ACC")
                {
                    ApplicationArea = All;
                }
                field("SSF Employee Account"; Rec."SSF Employee Account")
                {
                    ApplicationArea = All;
                    Caption = 'SSF Total Payable Account';
                }
                field("Net Salary Payable"; Rec."Net Salary Payable")
                {
                    ApplicationArea = All;
                }
                field("Pension Employer Acc"; Rec."Pension Employer Acc")
                {
                    ApplicationArea = All;
                    Caption = 'PF Employer Expense Account';
                }
                field("Pension Employee Acc"; Rec."Pension Employee Acc")
                {
                    ApplicationArea = All;
                    Caption = 'PF Total Payable Account';
                }
                field("Tax Code"; Rec."Tax Code")
                {
                    ApplicationArea = All;
                }
                field("Payslip Report"; Rec."Payslip Report")
                {
                    ApplicationArea = All;
                }
                field("Employment Tax Debit"; Rec."Employment Tax Debit")
                {
                    ApplicationArea = All;
                }
                field("Employment Tax Credit"; Rec."Employment Tax Credit")
                {
                    ApplicationArea = All;
                }
                field("NHIF Employee Account"; Rec."NHIF Employee Account")
                {
                    ApplicationArea = All;
                }
                field("FOSA Transfer Charges"; Rec."FOSA Transfer Charges")
                {
                    ApplicationArea = All;
                }
                field("FOSA Transfer Charges G/L"; Rec."FOSA Transfer Charges G/L")
                {
                    ApplicationArea = All;
                }
                field("Excise Duty"; Rec."Excise Duty")
                {
                    ApplicationArea = All;
                }
                field("Excise Duty G/L"; Rec."Excise Duty G/L")
                {
                    ApplicationArea = All;
                }
                field("Excise Duty Vendor"; Rec."Excise Duty Vendor")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        UserSetup.Reset;
        UserSetup.SetRange(UserSetup."User ID", UserId);
        if UserSetup.Find('-') then begin
            if UserSetup."Allow Payroll" = false then
                Error('You have no rights')
        end;
    end;

    var
        UserSetup: Record "User Setup";
}

