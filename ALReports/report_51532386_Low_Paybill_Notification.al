#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532386 "Low Paybill Notification"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Low Paybill Notification.rdlc';

    dataset
    {
        dataitem("G/L Account";"G/L Account")
        {
            DataItemTableView = where("No."=const('400-000-412'));
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            var
                AdminDetails: Record AdminDetails;
                AdminMobileNo: Code[20];
                SmsAmt: Decimal;
            begin
                GLEntry.SetRange("G/L Account No.",'400-000-412');
                GlBal.Reset;
                GlBal.SetRange("No.",'400-000-412');
                if GlBal.Find('-') then begin
                  GlBal.CalcFields("Net Change");
                  Floatlevel:=GlBal."Net Change";
                  method:=GlBal."Account Type";
                
                end;
                /*IF GlBal."Account Type"=GlBal."Account Type"::Posting THEN BEGIN
                IF Floatlevel <= 300000 THEN BEGIN
                
                  SendSMS.SendSms(SourceType::"InterAccount Transfer",AdminMobileNo,Text0001+''+FORMAT(ROUND(Floatlevel,0.01,'>'))
                  ,AdminMobileNo,AdminMobileNo,FALSE);
                  END;*/
                 if AdminDetails.Find('-') then begin
                  AdminDetails.Reset;
                  AdminDetails.SetRange("No.",'1');
                  AdminMobileNo:=AdminDetails."Phone No.";
                  end;
                  //END
                 if Floatlevel < 300000 then begin
                 //IF method=GlBal."Account Type"::Posting THEN BEGIN
                
                    SendSMS.SendSms(Sourcetype::"Cashier Below Limit",AdminMobileNo,Text0001+''+Format(ROUND(Floatlevel,0.01,'>'))
                  ,AdminMobileNo,AdminMobileNo,false);
                  end;
                  //END;
                
                  /*IF Type=Type::"Cash Withdrawal" THEN
                SendSMS.SendSms(SourceType::"Cash Withdrawal Confirm",MobileNo,FORMAT(Type)+Text0009 +FORMAT(Amount)+Text0011+
                           FORMAT(TODAY)+' '+FORMAT(TIME)+Text0012+Text0013+COMPANYNAME+Text0019,"Account No","Account No",FALSE)*/

            end;

            trigger OnPreDataItem()
            begin
                Floatlevel:=0;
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
        GlBal: Record "G/L Account";
        GLEntry: Record "G/L Entry";
        Floatlevel: Decimal;
        SendSMS: Codeunit SendSms;
        AdminDetails: Record AdminDetails;
        Text0001: label 'Dear Administrator, Mobile banking Float is running low. Current balance is;';
        AdminMobileNo: Code[20];
        Sourcetype: Option "New Member","New Account","Loan Account Approval","Deposit Confirmation","Cash Withdrawal Confirm","Loan Application","Loan Appraisal","Loan Guarantors","Loan Rejected","Loan Posted","Loan defaulted","Salary Processing","Teller Cash Deposit"," Teller Cash Withdrawal","Teller Cheque Deposit","Fixed Deposit Maturity","InterAccount Transfer","Account Status","Status Order","EFT Effected"," ATM Application Failed","ATM Collection",MSACCO,"Member Changes","Cashier Below Limit","Cashier Above Limit","Chq Book",Bulk;
        method: Option;
}
