#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532129 "prEmployee History"
{
    PageType = List;
    SourceTable = "PR Employee P9 Info";

    layout
    {
        area(content)
        {
            repeater(Control1102755000)
            {
                field("Employee Code"; Rec."Employee Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Basic Pay"; Rec."Basic Pay")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Gross Pay"; Rec."Gross Pay")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Net Pay"; Rec."Net Pay")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Allowances; Rec.Allowances)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Deductions; Rec.Deductions)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(PAYE; Rec.PAYE)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(NSSF; Rec.NSSF)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(NHIF; Rec.NHIF)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Payroll Period"; Rec."Payroll Period")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }
}

