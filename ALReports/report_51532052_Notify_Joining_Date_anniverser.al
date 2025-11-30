#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532052 "Notify Joining Date anniverser"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Notify Joining Date anniverser.rdlc';

    dataset
    {
        dataitem("HR Employees";"HR Employees")
        {
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                    YEARS:=Today-"HR Employees"."Date Of Join";
                    YEARS:=ROUND(YEARS/365,1,'>');
                    if Format("HR Employees"."Date Of Join",2,3)=Format(Today,2,3) then begin

                    UserSetup.Reset;
                    UserSetup.SetRange("Notify Aniversary",true);
                    if UserSetup.Find('-') then begin
                    if UserSetup."Notify Aniversary"=true then begin
                    repeat
                    SendSms.SendSms(Sourcetype::"Account Status",UserSetup."Mobile Number",'Dear Staff '+' '+"HR Employees"."Full Name"+' '+' joined the organistion on'+
                    ' '+Format("HR Employees"."Date Of Join")+' '+' thus its the '+Format(ROUND(YEARS,0.01,'>'))+' '+'th aniversary ',
                    Members."No.",'',false);
                    until UserSetup.Next=0;
                    end;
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
        SendSms: Codeunit SendSms;
        SourceType: Option "New Member","New Account","Loan Account Approval","Deposit Confirmation","Cash Withdrawal Confirm","Loan Application","Loan Appraisal","Loan Guarantors","Loan Rejected","Loan Posted","Loan defaulted","Salary Processing","Teller Cash Deposit"," Teller Cash Withdrawal","Teller Cheque Deposit","Fixed Deposit Maturity","InterAccount Transfer","Account Status","Status Order","EFT Effected"," ATM Application Failed","ATM Collection",MSACCO,"Member Changes","Cashier Below Limit","Cashier Above Limit",InternetBanking,CRM,Agency;
        Members: Record Members;
        YEARS: Integer;
        NO12: Code[15];
        UserSetup: Record "User Setup";
        DAYS: Text;
}
