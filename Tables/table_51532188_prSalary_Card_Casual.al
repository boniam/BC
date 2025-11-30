#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532188 "prSalary Card Casual"
{

    fields
    {
        field(1; "Employee Code"; Code[20])
        {
            TableRelation = "HR Employees"."No.";
        }
        field(2; "Basic Pay"; Decimal)
        {
            Editable = true;
            Enabled = true;

            trigger OnValidate()
            begin
                if Employee.Get("Employee Code") then begin
                    "Location/Division" := Employee."Location/Division Code";
                    Department := Employee."Department Code";
                    "Cost Centre" := Employee."Cost Center Code";
                    "Salary Grade" := Employee."Salary Grade";
                    "Salary Notch" := Employee."Salary Notch/Step";
                    "Employee Classification" := Employee."Employee Classification";
                    State := Employee."Post Code";
                end;
            end;
        }
        field(3; "Payment Mode"; Option)
        {
            Description = 'Bank Transfer,Cheque,Cash,SACCO';
            OptionMembers = " ","Bank Transfer",Cheque,Cash,FOSA;
        }
        field(4; Currency; Code[10])
        {
        }
        field(5; "Pays NSSF"; Boolean)
        {
        }
        field(6; "Pays NHIF"; Boolean)
        {
        }
        field(7; "Pays PAYE"; Boolean)
        {
        }
        field(8; "Payslip Message"; Text[100])
        {
        }
        field(9; "Cumm BasicPay"; Decimal)
        {
            CalcFormula = sum("PR Employee P9 Info"."Basic Pay" where("Employee Code" = field("Employee Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Cumm GrossPay"; Decimal)
        {
            CalcFormula = sum("PR Employee P9 Info"."Gross Pay" where("Employee Code" = field("Employee Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "Cumm NetPay"; Decimal)
        {
            CalcFormula = sum("PR Employee P9 Info"."Net Pay" where("Employee Code" = field("Employee Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; "Cumm Allowances"; Decimal)
        {
            CalcFormula = sum("PR Period Transactions".Amount where("Group Order" = filter(3),
                                                                     "Employee Code" = field("Employee Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; "Cumm Deductions"; Decimal)
        {
            CalcFormula = sum("PR Period Transactions".Amount where("Group Order" = filter(8),
                                                                     "Sub Group Order" = filter(0 | 1),
                                                                     "Employee Code" = field("Employee Code"),
                                                                     "Transaction Code" = filter(<> 'Total Deductions')));
            Editable = false;
            FieldClass = FlowField;
        }
        field(14; "Suspend Pay"; Boolean)
        {
        }
        field(15; "Suspension Date"; Date)
        {
        }
        field(16; "Suspension Reasons"; Text[200])
        {
        }
        field(17; "Period Filter"; Date)
        {
            FieldClass = FlowFilter;
            TableRelation = "PR Payroll Periods"."Date Opened";
        }
        field(18; Exists; Boolean)
        {
        }
        field(19; "Cumm PAYE"; Decimal)
        {
            CalcFormula = sum("PR Period Transactions".Amount where("Transaction Code" = filter('PAYE'),
                                                                     "Employee Code" = field("Employee Code")));
            FieldClass = FlowField;
        }
        field(20; "Cumm NSSF"; Decimal)
        {
            CalcFormula = sum("PR Period Transactions".Amount where("Transaction Code" = filter('NSSF'),
                                                                     "Employee Code" = field("Employee Code")));
            FieldClass = FlowField;
        }
        field(21; "Cumm Pension"; Decimal)
        {
            CalcFormula = sum("PR Period Transactions".Amount where("Transaction Code" = filter('0007'),
                                                                     "Employee Code" = field("Employee Code")));
            FieldClass = FlowField;
        }
        field(22; "Cumm HELB"; Decimal)
        {
            CalcFormula = sum("PR Period Transactions".Amount where("Employee Code" = field("Employee Code"),
                                                                     "Transaction Code" = filter('320')));
            FieldClass = FlowField;
        }
        field(23; "Cumm NHIF"; Decimal)
        {
            CalcFormula = sum("PR Period Transactions".Amount where("Employee Code" = field("Employee Code"),
                                                                     "Transaction Code" = filter('NHIF')));
            FieldClass = FlowField;
        }
        field(24; "Bank Account Number"; Code[50])
        {
        }
        field(25; "Bank Branch"; Code[50])
        {
        }
        field(26; "Employee's Bank"; Code[50])
        {
        }
        field(27; "Posting Group"; Code[20])
        {
            NotBlank = false;
            TableRelation = "prEmployee Posting Group";
        }
        field(28; "Cumm Employer Pension"; Decimal)
        {
            CalcFormula = sum("prEmployer Deductions".Amount where("Employee Code" = field("Employee Code"),
                                                                    "Transaction Code" = const('0007')));
            FieldClass = FlowField;
        }
        field(29; "Location/Division"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(4));
        }
        field(30; Department; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
        }
        field(31; "Cost Centre"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
        }
        field(32; "Salary Grade"; Code[20])
        {
            TableRelation = "prInstitutional Membership"."Group No";
        }
        field(33; "Salary Notch"; Code[20])
        {
        }
        field(34; "Pension House Filter"; Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "prInstitutional Membership"."Institution No" where("Group No" = const('PENSION'));
        }
        field(35; "Days Absent"; Decimal)
        {
        }
        field(323; "Payroll Type"; Option)
        {
            //TODO CalcFormula = lookup(prTimeSheets."Schedule Code" where ("Schedule Code"=field("Employee Code")));
            //FieldClass = FlowField;
            OptionCaption = 'General,Directors';
            OptionMembers = General,Directors;
        }
        field(324; "Hourly Rate"; Decimal)
        {
        }
        field(325; "Employee Classification"; Code[20])
        {
        }
        field(326; State; Code[20])
        {
            TableRelation = "Post Code";
        }
        field(327; "Non Taxable"; Decimal)
        {
        }
        field(328; "Selected Period"; Date)
        {
        }
        field(329; "Hours Worked"; Decimal)
        {
        }
        field(330; "Overtime Hours"; Decimal)
        {
        }
        field(331; "Public Holidays&Weekend Hours"; Decimal)
        {
        }
        field(332; "Insurance Ceritifacte?"; Boolean)
        {
        }
    }

    keys
    {
        key(Key1; "Employee Code")
        {
            Clustered = true;
            SumIndexFields = "Basic Pay";
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        Error('Delete not allowed');
    end;

    var
        Employee: Record "HR Employees";
}
