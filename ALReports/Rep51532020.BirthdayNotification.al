report 51532020 "Birthday Notification"
{
    Caption = 'BirthDay Notifcations';
    ProcessingOnly = true;
    //DefaultLayout = RDLC;
    // RDLCLayout  = 
    dataset
    {
        dataitem(Members; Members)
        {
            RequestFilterFields = "Date of Birth";



            trigger OnAfterGetRecord()
            var
                SendSms: Codeunit SendSms;
                smstxt: Label 'Happy Birthday!, %1, we at %2 hope that your birthday this year will bring you many opportunities to prosper. May all you hopes and ambitions be fulfilled. Happy Birthday!!!.';

                Source: Option "New Member","New Account","Loan Approval","Deposit Confirmation","Cash Withdrawal Confirm","Loan Application","Loan Appraisal","Loan Guarantors","Loan Rejected","Loan Posted","Loan defaulted","Salary Processing","Teller Cash Deposit","Teller Cash Withdrawal","Teller Cheque Deposit","Fixed Deposit Maturity","InterAccount Transfer","Account Status","Status Order","EFT Effected"," ATM Application Failed","ATM Collection",MSACCO,"Member Changes","Cashier Below Limit","Cashier Above Limit","Chq Book","Bankers Cheque","Teller Cheque Transfer","Defaulter Loan Issued",Bonus,Dividend,Bulk,"Standing Order","Loan Bill Due","POS Deposit","Mini Bonus","Leave Application","Loan Witness",PV,"Insurance Expiry";

            begin
                if Members."Date of Birth" <> 0D then
                    if (Date2DMY(Members."Date of Birth", 1) <> Date2DMY(Today, 1)) then
                        CurrReport.Skip();
                if Members."Date of Birth" <> 0D then begin
                    if ((Date2DMY(Members."Date of Birth", 2) = Date2DMY(Today, 2))
                    and (Date2DMY(Members."Date of Birth", 1) = Date2DMY(Today, 1))) then begin
                        if Members."Mobile Phone No" <> '' then
                            SendSms.SendSms(Source::"Account Status", Members."Mobile Phone No", StrSubstNo(smstxt, Members."First Name", CompanyName), Members."No.", Members."No.", false);
                    end;
                end;
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(processing)
            {
            }
        }
    }
}
