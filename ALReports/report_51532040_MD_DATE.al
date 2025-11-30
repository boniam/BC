#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532040 "MD DATE"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/MD DATE.rdlc';

    dataset
    {
        dataitem("Savings Accounts";"Savings Accounts")
        {
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                Message('Acc %2 Stat %2',"Savings Accounts"."No.","Savings Accounts".Status);
                "Savings Accounts".CalcFields("Savings Accounts"."Last Transaction Date");
                if "Savings Accounts"."Last Transaction Date" <> 0D then
                "Savings Accounts"."Date of Dormancy":=CalcDate('6M',"Savings Accounts"."Last Transaction Date");
                "Savings Accounts".Modify;
            end;

            trigger OnPostDataItem()
            begin
                /*//DAYS:=0;
                //"Savings Accounts"."Date of Dormancy":="Savings Accounts"."Last Withdrawal Date";
                //"Savings Accounts".MODIFY;
                SavingsAccounts1.RESET;
                SavingsAccounts1.SETRANGE(SavingsAccounts1."No.","Savings Accounts"."No.");
                //SavingsAccounts1.SETRANGE(SavingsAccounts1.Status,"Savings Accounts".Status::Dormant);
                IF SavingsAccounts1.FIND('-') THEN BEGIN
                  SavingsAccounts1.CALCFIELDS("Last Transaction Date");
                 // DAYS:=TODAY-SavingsAccounts1."Last Date Modified";
                  REPEAT
                       { IF DAYS>180 THEN BEGIN
                
                 SavingsAccounts1."Date of Dormancy":=CALCDATE('6M',"Savings Accounts"."Last Transaction Date");
                    END ELSE IF DAYS=0 THEN } IF SavingsAccounts1.Status=SavingsAccounts1.Status::Dormant THEN BEGIN
                     SavingsAccounts1."Date of Dormancy":=CALCDATE('6M',"Savings Accounts"."Last Transaction Date");END;
                   // SavingsAccounts1."Date of Dormancy":=SavingsAccounts1."Last Withdrawal Date";
                  SavingsAccounts1.MODIFY;
                  //END;
                  UNTIL SavingsAccounts1.NEXT=0;
                  END;
                */

            end;

            trigger OnPreDataItem()
            begin
                Message('Start');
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
        DAYS: Integer;
        SavingsAccounts1: Record "Savings Accounts";
}
