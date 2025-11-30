#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532311 "E-Mail Savings Statement"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem("Savings Accounts"; "Savings Accounts")
        {
            DataItemTableView = where("E-Mail" = filter(<> ''));
            RequestFilterFields = "Employer Code", "No.";
            column(ReportForNavId_1; 1)
            {
            }
            column(No_SavingsAccounts; "Savings Accounts"."No.")
            {
            }
            column(Name_SavingsAccounts; "Savings Accounts".Name)
            {
            }

            trigger OnAfterGetRecord()
            begin
                GeneralSetUp.Get();
                Member.Reset;
                Member.SetRange("No.", "Savings Accounts"."Member No.");
                if Member.Find('-') then begin
                    //TODO if Exists(Filename) then
                    // Erase(Filename);

                    smtpSetup.Get;

                    Filename := 'C:\Member Statement\' + 'Savings Statement.pdf';
                    //TODO Report.SaveAsPdf(Report::"Savings Statement", Filename, "Savings Accounts");
                    //TODO encrptedfile := pdfencrypt(Filename, Filename, "Savings Accounts"."ID No.");
                    if "Savings Accounts"."E-Mail" <> '' then
                        //TODO smtpMail.Create(smtpSetup."Email Sender Name", smtpSetup."Email Sender Address", "E-Mail", 'Savings Statement as at ' + Format(Today), '', true) else
                        // smtpMail.Create(smtpSetup."Email Sender Name", smtpSetup."Email Sender Address", Member."E-Mail", 'Savings Statement as at ' + Format(Today), '', true);

                    smtpMail.AppendToBody('<br><br>');
                    smtpMail.AppendToBody('Dear ' + "Savings Accounts".Name);
                    smtpMail.AppendToBody('<br><br>');
                    smtpMail.AppendToBody('Your eStatement is attached and is ready for viewing. You can save, view and print it at your own convenience.');
                    //smtpMail.AppendToBody('To provide security and confidentiality, password protection has been built in. When prompted for password, please enter your Sacco membership number.');
                    smtpMail.AppendToBody('You can also access our services through Web portal');//, Mobile App(MSACCO+) and M-SACCO Banking services.');
                    smtpMail.AppendToBody('<br>');
                    smtpMail.AppendToBody('<br><br>');
                    smtpMail.AppendToBody('Thanks & Regards');
                    smtpMail.AppendToBody('<br><br>');
                    smtpMail.AppendToBody('*****************************.');
                    smtpMail.AppendToBody('<br><br>');
                    //TODO  smtpMail.AppendToBody(smtpSetup."Email Sender Name");
                    smtpMail.AppendToBody('<br>');
                    //TODO smtpMail.AppendToBody(CompanyInformation.Mission);
                    smtpMail.AppendToBody('<br><br>');
                    smtpMail.AppendToBody('<HR>');
                    //TODO CompanyInformation.Get();
                    smtpMail.AppendToBody('This is a system generated mail.For any complains/ compliments call ');// + CompanyInformation."Phone No.");
                                                                                                                  //TODO  smtpMail.AddAttachment('C:\Member Statement\' + 'statement.pdf', encrptedfile);

                    //TODO smtpMail.Send;

                    //TODO if Exists(Filename) then
                    // Erase(Filename);
                end;
            end;

            trigger OnPreDataItem()
            begin
                /* IF ISCLEAR(BullZipPDF) THEN
                  CREATE(BullZipPDF,FALSE,TRUE);*/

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
        Member: Record Members;
        smtpSetup: Record "SMS Setup";
        Filename: Text[150];
        smtpMail: Codeunit "Email Message";
        //         MailBody: label 'You can also access our services through Web portal,Mobile App(MSACCO+) and M-SACCO Banking services. ''+
        // For more details, please visit our website at a hrefwwwushurusaccocom at You can also follow our facebook page wwwfacebookcom        CompanyInformation: Record "Company Information";
        RunOnceFile: Text;
        GeneralSetUp: Record "General Set-Up";
        encrptedfile: Text;

    // local procedure pdfencrypt(inputfile: Text; filename: Text; userpassword: Text): Text
    // var
    //     outputfile: Text;
    //   //  pdfencrypt: dotnet EncryptThisPdf;
    // begin

    //     //pdfencrypt:=pdfencrypt.pdfencrypt;
    //     outputfile := 'c:\Member Statement\' + 'statement.pdf';
    //     pdfencrypt := pdfencrypt.EncryptThisPdf(inputfile, outputfile, userpassword);

    //     exit(outputfile);
    // end;
}

