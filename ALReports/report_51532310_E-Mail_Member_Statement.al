// #pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
// Report 51532310 "E-Mail Member Statement"
// {
//     ProcessingOnly = true;

//     dataset
//     {
//         dataitem(Members; Members)
//         {
//             DataItemTableView = where("E-Mail" = filter(<> ''));
//             RequestFilterFields = "Employer Code", "No.";
//             column(ReportForNavId_1; 1)
//             {
//             }
//             column(No_Members; Members."No.")
//             {
//             }
//             column(Name_Members; Members.Name)
//             {
//             }

//             trigger OnAfterGetRecord()
//             begin
//                 GeneralSetUp.Get();
//                 Member.Reset;
//                 Member.SetRange("No.", Members."No.");
//                 if Member.Find('-') then begin
//                     //TODO if Exists(Filename) then
//                     //Erase(Filename);

//                     smtpSetup.Get;

//                     Filename := 'C:\Member Statement\' + 'Member Statement.pdf';
//                     //TODO Report.SaveAsPdf(Report::"Member Statement", Filename, Member);
//                     encrptedfile := pdfencrypt(Filename, Filename, Member."ID No.");
//                     smtpMail.CreateMessage(smtpSetup."Email Sender Name", smtpSetup."Email Sender Address", "E-Mail", 'Member Statement as at ' + Format(Today), '', true);
//                     smtpMail.AppendToBody('<br><br>');
//                     smtpMail.AppendToBody('Dear ' + Members.Name);
//                     smtpMail.AppendToBody('<br><br>');
//                     smtpMail.AppendToBody('Your eStatement is attached and is ready for viewing. You can save, view and print it at your own convenience.');
//                     //smtpMail.AppendToBody('To provide security and confidentiality, password protection has been built in. When prompted for password, please enter your Sacco membership number.');
//                     smtpMail.AppendToBody('You can also access our services through Web portal');//, Mobile App(MSACCO+) and M-SACCO Banking services.');
//                     smtpMail.AppendToBody('<br>');
//                     smtpMail.AppendToBody('<br><br>');
//                     smtpMail.AppendToBody('Thanks & Regards');
//                     smtpMail.AppendToBody('<br><br>');
//                     smtpMail.AppendToBody('*****************************.');
//                     smtpMail.AppendToBody('<br><br>');
//                     smtpMail.AppendToBody(smtpSetup."Email Sender Name");
//                     smtpMail.AppendToBody('<br>');
//                     smtpMail.AppendToBody(CompanyInformation.Mission);
//                     smtpMail.AppendToBody('<br><br>');
//                     smtpMail.AppendToBody('<HR>');
//                     CompanyInformation.Get();
//                     smtpMail.AppendToBody('This is a system generated mail.For any complains/ compliments call ' + CompanyInformation."Phone No.");
//                     smtpMail.AddAttachment('C:\Member Statement\' + 'Member Statements.pdf', 'PDF', encrptedfile);

//                     smtpMail.Send;

//                     //TODO if Exists(Filename) then
//                     // Erase(Filename);
//                 end;
//             end;

//             trigger OnPreDataItem()
//             begin
//                 /* IF ISCLEAR(BullZipPDF) THEN
//                   CREATE(BullZipPDF,FALSE,TRUE);*/

//             end;
//         }
//     }

//     requestpage
//     {

//         layout
//         {
//         }

//         actions
//         {
//         }
//     }

//     labels
//     {
//     }

//     var
//         Member: Record Members;
//         smtpSetup: Record "SMS Setup";
//         Filename: Text[150];
//         smtpMail: Record EMAIL;
//         MailBody: label 'You can also access our services through Web portal,Mobile App(MSACCO+) and M-SACCO Banking services. ''+
// For more details, please visit our website at a hrefwwwushurusaccocom at You can also follow our facebook page wwwfacebookcom        CompanyInformation: Record "Company Information";
//         RunOnceFile: Text;
//         GeneralSetUp: Record "General Set-Up";
//         encrptedfile: Text;

//     local procedure pdfencrypt(inputfile: Text; filename: Text; userpassword: Text): Text
//     var
//         outputfile: Text;
//         pdfencrypt: dotnet EncryptThisPdf;
//     begin

//         //pdfencrypt:=pdfencrypt.pdfencrypt;
//         outputfile := 'c:\Member Statement\' + 'Member Statements.pdf';
//         pdfencrypt := pdfencrypt.EncryptThisPdf(inputfile, outputfile, userpassword);

//         exit(outputfile);
//     end;
// }

//TODO