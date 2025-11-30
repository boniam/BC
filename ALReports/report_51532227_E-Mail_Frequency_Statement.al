#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532227 "E-Mail Frequency Statement"
{
    ProcessingOnly = true;
    UsageCategory = Tasks;

    dataset
    {
        dataitem(SavingsAccounts; "Savings Accounts")
        {
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                SavingsAccounts.TestField(SavingsAccounts."E-Mail");
                //Variablename = Newmessage(To,CC,Subject,Body,Attachfilename,opendialog)
                AccountNotification.Reset;
                AccountNotification.SetFilter(AccountNotification."Document Type", '%1', AccountNotification."document type"::"Account Statement");
                if AccountNotification.Find('-') then begin
                    AccountNotification.TestField(AccountNotification."Sender Name");
                    AccountNotification.TestField(AccountNotification."Sender E-Mail");

                    FileName := AccountNotification."Path To Save Report" + SavingsAccounts."No." + '-' + 'Savings Statement.pdf';
                    //TODO if FILE.Exists(FileName) then
                    //TODO FILE.Erase(FileName);
                    //TODO Report.SaveAs(39004257,'',ReportFormat::Pdf,VARIABLENAME,FileName);

                    //TODO smtpMail.Create(AccountNotification."Send To CC", AccountNotification."Sender E-Mail", SavingsAccounts."E-Mail",
                    // AccountStatementTxt, '', true);
                    smtpMail.AppendToBody(SalutationTxt);
                    smtpMail.AppendToBody('<br><br>');
                    smtpMail.AppendToBody(BodyTxt);
                    smtpMail.AppendToBody('<br><br>');
                    smtpMail.AppendToBody(RegardsTxt);
                    smtpMail.AppendToBody('<br>');
                    smtpMail.AppendToBody(COMPANYNAME);
                    smtpMail.AppendToBody('<br><br>');
                    smtpMail.AppendToBody('<HR>');
                    smtpMail.AppendToBody(DesclaimerTxt);
                    smtpMail.AddAttachment(AccountNotification."Path To Save Report", 'PDF', SavingsAccounts."No." + '-' + 'Savings Statement.pdf');
                    // if AccountNotification."Send To CC" <> '' then
                    //TODO smtpMail.AddCC(AccountNotification."Send To CC");
                    // if AccountNotification."Send To BCC" <> '' then
                    // smtpMail.AddBCC(AccountNotification."Send To BCC");
                    // smtpMail.Send;
                end;

                SavingsAccounts."Last Statement Date" := CalcDate(SavingsAccounts."Send Statement Freq.", SavingsAccounts."Last Statement Date");
                SavingsAccounts.Modify;
            end;

            trigger OnPostDataItem()
            begin
                Message(ProcessTxt);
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
        FileName: Text;
        smtpSetup: Record "SMS Setup";
        smtpMail: Codeunit "Email Message";
        AccountNotification: Record "E-Mail Notification";
        AccountStatementTxt: label 'Account Statement';
        SalutationTxt: label 'Dear Sir / Madam,';
        BodyTxt: label 'Please find attached you Account Statement.';
        RegardsTxt: label 'Regards.';
        DesclaimerTxt: label 'This is a system generated email. please do not respone to this email';
        ProcessTxt: label 'Successfully Processed.';
}
