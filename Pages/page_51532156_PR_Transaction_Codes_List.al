#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532156 "PR Transaction Codes List"
{
    ApplicationArea = All;
    CardPageID = "PR Transaction Code Card";
    PageType = List;
    SourceTable = "prTransaction Codes";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1102755000)
            {
                Enabled = true;
                field("Transaction Code"; Rec."Transaction Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Transaction Name"; Rec."Transaction Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                    ApplicationArea = All;
                    Enabled = true;
                }
                field("Balance Type"; Rec."Balance Type")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Enabled = true;
                }
                field(Taxable; Rec.Taxable)
                {
                    ApplicationArea = All;
                    Editable = true;
                    Enabled = true;
                }
                field("Special Transactions"; Rec."Special Transactions")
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
        PRTransCodes: Record prInsurancePolicies;
        PREmpTrans: Record "prSalary Arrears";
        String: Text;
        PREmpTrans_2: Record "prSalary Arrears";
        HREmp: Record "HR Succession Job Rotation";
        HRJobs: Record "HR Jobs";
        UserSetup: Record "User Setup";
}

