#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532044 "Modify member sav1 Gender"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Modify member sav1 Gender.rdlc';

    dataset
    {
        dataitem("Md gender";"Md gender")
        {
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                Members.Reset;
                Members.SetRange("No.","Md gender"."Member No.");
                if Members.Find('-') then begin
                  Members.Gender:="Md gender".Gender;
                  Members.Modify;
                  SavingsAccounts.Reset;
                  SavingsAccounts.SetRange("Member No.",Members."No.");
                  if SavingsAccounts.Find('-') then begin
                    repeat
                      SavingsAccounts.Gender:="Md gender".Gender;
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
