#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532930 "prBoard Earning"
{
    ApplicationArea = All;
    PageType = List;
    SourceTable = "prBoard Earnings";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Journal Entry"; Rec."Journal Entry")
                {
                    ApplicationArea = All;
                }
                field("Total Board"; Rec."Total Board")
                {
                    ApplicationArea = All;
                }
                field("Is PV Item"; Rec."Is PV Item")
                {
                    ApplicationArea = All;
                }
                field("Is Other Relief"; Rec."Is Other Relief")
                {
                    ApplicationArea = All;
                }
                field("Is Leave Allowance"; Rec."Is Leave Allowance")
                {
                    ApplicationArea = All;
                }
                field(IsMandatory; Rec.IsMandatory)
                {
                    ApplicationArea = All;
                }
                field("Is Pension Relief"; Rec."Is Pension Relief")
                {
                    ApplicationArea = All;
                }
                field("Is Insurance Relief"; Rec."Is Insurance Relief")
                {
                    ApplicationArea = All;
                }
                field("Is HouseAll/NonPensionable"; Rec."Is HouseAll/NonPensionable")
                {
                    ApplicationArea = All;
                }
                field(Rounding; Rec.Rounding)
                {
                    ApplicationArea = All;
                }
                field("Insurance Relief"; Rec."Insurance Relief")
                {
                    ApplicationArea = All;
                }
                field("G/L Account"; Rec."G/L Account")
                {
                    ApplicationArea = All;
                }
                field("Pay Type"; Rec."Pay Type")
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
                field("Calculation Method"; Rec."Calculation Method")
                {
                    ApplicationArea = All;
                }
                field("Flat Amount"; Rec."Flat Amount")
                {
                    ApplicationArea = All;
                }
                field(Percentage; Rec.Percentage)
                {
                    ApplicationArea = All;
                }
                field(Taxable; Rec.Taxable)
                {
                    ApplicationArea = All;
                }
                field("Is Deduction"; Rec."Is Deduction")
                {
                    ApplicationArea = All;
                }
                field("Reduces Tax"; Rec."Reduces Tax")
                {
                    ApplicationArea = All;
                }
                field("Non-Cash Benefit"; Rec."Non-Cash Benefit")
                {
                    ApplicationArea = All;
                }
                field(Months; Rec.Months)
                {
                    ApplicationArea = All;
                }
                field(Quarters; Rec.Quarters)
                {
                    ApplicationArea = All;
                }
                field("Overtime Factor"; Rec."Overtime Factor")
                {
                    ApplicationArea = All;
                }
                field("Is Telephone Allowance"; Rec."Is Telephone Allowance")
                {
                    ApplicationArea = All;
                }
                field("Minimum Limit"; Rec."Minimum Limit")
                {
                    ApplicationArea = All;
                }
                field("Maximum Limit"; Rec."Maximum Limit")
                {
                    ApplicationArea = All;
                }
                field("Is Salary Advance"; Rec."Is Salary Advance")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }
}

