#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532158 "prRates & Ceilings List"
{
    CardPageID = "PR Rates & Ceilings";
    PageType = List;
    SourceTable = "PR Vital Setup Info";

    layout
    {
        area(content)
        {
            group("Rates & Ceilings")
            {
                Caption = 'Rates & Ceilings';
                field("Setup Code"; Rec."Setup Code")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                group("Tax Reliefs")
                {
                    Caption = 'Tax Reliefs';
                    field("Tax Relief"; Rec."Tax Relief")
                    {
                        ApplicationArea = All;
                    }
                    field("Insurance Relief"; Rec."Insurance Relief")
                    {
                        ApplicationArea = All;
                    }
                    label(Control35)
                    {
                        ApplicationArea = All;
                        CaptionClass = Text19076757;
                    }
                    field("Max Relief"; Rec."Max Relief")
                    {
                        ApplicationArea = All;
                    }
                    label(Control33)
                    {
                        ApplicationArea = All;
                        CaptionClass = Text19058477;
                    }
                }
                group("N.S.S.F Contribution %")
                {
                    Caption = 'N.S.S.F Contribution %';
                    field("NSSF Employee"; Rec."NSSF Employee")
                    {
                        ApplicationArea = All;
                    }
                    field("NSSF Employer Factor"; Rec."NSSF Employer Factor")
                    {
                        ApplicationArea = All;
                    }
                }
                group("N.H.I.F/N.S.S.F Based On")
                {
                    Caption = 'N.H.I.F/N.S.S.F Based On';
                    field("NHIF Based on"; Rec."NHIF Based on")
                    {
                        ApplicationArea = All;
                        Caption = 'NHIF Based On:';
                    }
                    field("NSSF Based on"; Rec."NSSF Based on")
                    {
                        ApplicationArea = All;
                    }
                }
                group(Pension)
                {
                    Caption = 'Pension';
                    field("Max Pension Contribution"; Rec."Max Pension Contribution")
                    {
                        ApplicationArea = All;
                    }
                    label(Control24)
                    {
                        ApplicationArea = All;
                        CaptionClass = Text19049626;
                    }
                    field("Tax On Excess Pension"; Rec."Tax On Excess Pension")
                    {
                        ApplicationArea = All;
                    }
                }
                group("Home Ownership Savings Plan")
                {
                    Caption = 'Home Ownership Savings Plan';
                    field("Mortgage Relief"; Rec."Mortgage Relief")
                    {
                        ApplicationArea = All;
                        Caption = 'Less from Taxable Pay';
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
                    label(Control15)
                    {
                        ApplicationArea = All;
                        CaptionClass = Text19080002;
                    }
                    field("Loan Corporate Rate"; Rec."Loan Corporate Rate")
                    {
                        ApplicationArea = All;
                    }
                    label(Control13)
                    {
                        ApplicationArea = All;
                        CaptionClass = Text19080003;
                    }
                }
                group("Servants Benefits")
                {
                    Caption = 'Servants Benefits';
                    field("Security Day (U)"; Rec."Security Day (U)")
                    {
                        ApplicationArea = All;
                    }
                    field("Security Night (U)"; Rec."Security Night (U)")
                    {
                        ApplicationArea = All;
                    }
                    field("Ayah (U)"; Rec."Ayah (U)")
                    {
                        ApplicationArea = All;
                    }
                    field("Gardener (U)"; Rec."Gardener (U)")
                    {
                        ApplicationArea = All;
                    }
                    field("Security Day (R)"; Rec."Security Day (R)")
                    {
                        ApplicationArea = All;
                    }
                    field("Security Night (R)"; Rec."Security Night (R)")
                    {
                        ApplicationArea = All;
                    }
                    field("Ayah (R)"; Rec."Ayah (R)")
                    {
                        ApplicationArea = All;
                    }
                    field("Gardener (R)"; Rec."Gardener (R)")
                    {
                        ApplicationArea = All;
                    }
                }
                group(Control3)
                {
                    field("Taxable Pay (Normal)"; Rec."Taxable Pay (Normal)")
                    {
                        ApplicationArea = All;
                    }
                    field("Taxable Pay (Agricultural)"; Rec."Taxable Pay (Agricultural)")
                    {
                        ApplicationArea = All;
                    }
                }
            }
        }
    }

    actions
    {
    }

    var
        Text19076757: label '(%)';
        Text19058477: label '(Personal+Insurance)';
        Text19049626: label '(Pension(self)+Nssf)';
        Text19080001: label '(%)';
        Text19080002: label '(%)';
        Text19080003: label '(%)';
}

