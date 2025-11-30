#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532137 "PR Rates & Ceilings"
{
    ApplicationArea = All;
    PageType = Card;
    SourceTable = "PR Vital Setup Info";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group("Tax Relief")
            {
                Caption = 'Tax Relief';
                field("Setup Code"; Rec."Setup Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Control20; Rec."Tax Relief")
                {
                    ApplicationArea = All;
                }
                field("Insurance Relief"; Rec."Insurance Relief")
                {
                    ApplicationArea = All;
                }
                field("NHIF Relief"; Rec."NHIF Relief")
                {
                    ApplicationArea = All;
                }
                field("Max Relief"; Rec."Max Relief")
                {
                    ApplicationArea = All;
                }
                field("Disbled Tax Limit"; Rec."Disbled Tax Limit")
                {
                    ApplicationArea = All;
                }
                field("Minimum Relief Amount"; Rec."Minimum Relief Amount")
                {
                    ApplicationArea = All;
                }
            }
            group("NSSF Contribution")
            {
                Caption = 'NSSF Contribution';
                field("NSSF Employee"; Rec."NSSF Employee")
                {
                    ApplicationArea = All;
                }
                field("NSSF Employer Factor"; Rec."NSSF Employer Factor")
                {
                    ApplicationArea = All;
                }
                field("NSSF Based on"; Rec."NSSF Based on")
                {
                    ApplicationArea = All;
                }
                field("NSSF Upper Earnings Limit"; Rec."NSSF Upper Earnings Limit")
                {
                    ApplicationArea = All;
                }
            }
            group(NHIF)
            {
                Caption = 'NHIF';
                field("NHIF Based on"; Rec."NHIF Based on")
                {
                    ApplicationArea = All;
                    Caption = 'Select one:';
                }
            }
            group(Pension)
            {
                Caption = 'Pension';
                field("Max Pension Contribution"; Rec."Max Pension Contribution")
                {
                    ApplicationArea = All;
                }
                field("Tax On Excess Pension"; Rec."Tax On Excess Pension")
                {
                    ApplicationArea = All;
                }
            }
            group(Mortgage)
            {
                Caption = 'Mortgage';
                field("Mortgage Relief"; Rec."Mortgage Relief")
                {
                    ApplicationArea = All;
                    Caption = 'Mortgage Relief (Less from Taxable Pay)';
                }
                field("Mortgage Relief Percentage"; Rec."Mortgage Relief Percentage")
                {
                    ApplicationArea = All;
                }
            }
            group("Owner Occupier Interest")
            {
                Caption = 'Owner Occupier Interest';
                field("OOI Deduction"; Rec."OOI Deduction")
                {
                    ApplicationArea = All;
                    Caption = 'Max Monthly Contribution';
                }
                field("OOI December"; Rec."OOI December")
                {
                    ApplicationArea = All;
                    Caption = 'December deduction';
                }
            }
            group("Staff Loans")
            {
                Caption = 'Staff Loans';
                field("Loan Market Rate"; Rec."Loan Market Rate")
                {
                    ApplicationArea = All;
                }
                field("Loan Corporate Rate"; Rec."Loan Corporate Rate")
                {
                    ApplicationArea = All;
                }
            }
            group(Allowances)
            {
                Caption = 'Allowances';
                field("Weekend Callout"; Rec."Weekend Callout")
                {
                    ApplicationArea = All;
                }
                field("Weekend Callout (Contract )"; Rec."Weekend Callout (Contract )")
                {
                    ApplicationArea = All;
                }
                field("Transport Non Taxable rate"; Rec."Transport Non Taxable rate")
                {
                    ApplicationArea = All;
                }
                field("Acting Allowance Percentage"; Rec."Acting Allowance Percentage")
                {
                    ApplicationArea = All;
                }
                field("Acting Allowance Based On"; Rec."Acting Allowance Based On")
                {
                    ApplicationArea = All;
                }
                field("Acting Allowance Duration"; Rec."Acting Allowance Duration")
                {
                    ApplicationArea = All;
                }
                field("Leave Allowance Percentage"; Rec."Leave Allowance Percentage")
                {
                    ApplicationArea = All;
                }
                field("Leave Allowance Based On"; Rec."Leave Allowance Based On")
                {
                    ApplicationArea = All;
                }
                field("Training Deduction Percentage"; Rec."Training Deduction Percentage")
                {
                    ApplicationArea = All;
                }
                field("Max. Leave Allowance"; Rec."Max. Leave Allowance")
                {
                    ApplicationArea = All;
                }
                field("Salary increment %"; Rec."Salary increment %")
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

