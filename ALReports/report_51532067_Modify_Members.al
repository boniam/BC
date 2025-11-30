#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532067 "Modify Members"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Modify Members.rdlc';

    dataset
    {
        dataitem(Members;Members)
        {
            RequestFilterFields = "No.";
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                //Members.Status:=Members.Status::Active;
                //Members.MODIFY;
                SavingsAccounts.Reset;
                SavingsAccounts.SetRange("Member No.",Members."No.");
                if SavingsAccounts.Find('-') then
                  //SavingsAccounts.SETRANGE("Product Type",'SAVINGS');
                  begin
                    repeat
                      SavingsAccounts."ID No.":=Members."ID No.";
                      SavingsAccounts."Employer Code":=Members."Employer Code";
                      SavingsAccounts."Payroll/Staff No./Farm No.":=Members."Payroll/Staff No./Farm No.";
                      SavingsAccounts."Date of Birth":=Members."Date of Birth";
                      SavingsAccounts."Global Dimension 1 Code":=Members."Global Dimension 1 Code";
                      SavingsAccounts."Global Dimension 2 Code":=Members."Global Dimension 2 Code";
                      SavingsAccounts."Mobile Phone No":=Members."Mobile Phone No";
                      SavingsAccounts."Mobile No.":=Members."Mobile Phone No";
                      SavingsAccounts.Gender:=Members.Gender;
                      SavingsAccounts.Modify;
                      until SavingsAccounts.Next=0
                    end;
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        SavingsAccounts: Record "Savings Accounts";
}
