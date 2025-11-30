#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532043 "Modify member sav Date Birth"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Modify member sav Date Birth.rdlc';

    dataset
    {
        dataitem("Update Member Details";"Update Member Details")
        {
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                Members.Reset;
                Members.SetRange("No.","Update Member Details"."Member No.");
                if Members.Find('-') then begin
                  Members."Date of Birth":="Update Member Details"."Date Of Birth";
                  Members.Modify;
                  SavingsAccounts.Reset;
                  SavingsAccounts.SetRange("Member No.",Members."No.");
                  if SavingsAccounts.Find('-') then begin
                    repeat
                      SavingsAccounts."Date of Birth":="Update Member Details"."Date Of Birth";
                      SavingsAccounts.Modify;
                      until SavingsAccounts.Next=0;
                      end;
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
        Members: Record Members;
        SavingsAccounts: Record "Savings Accounts";
}
