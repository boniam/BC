#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532191 "Email Payslips PDF"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem("HR Employees"; "HR Employees")
        {
            DataItemTableView = where(Status = const(New), "E-Mail" = filter(<> ''));
            RequestFilterFields = "No.", "Current Month Filter", "E-Mail", "Location/Division Code";
            column(ReportForNavId_1000000001; 1000000001)
            {
            }
            column(No; "HR Employees"."No.")
            {
            }

            trigger OnAfterGetRecord()
            begin
                //cyrus
                /*
                {
                "HR-Employee".RESET;
                IF "HR-Employee"."E-Mail"='' THEN
                ERROR('Email address has to be specified in Employee %1',"HR-Employee"."No.");
                 }
                
                //TODO SMTPSetup.GET;
                
                IF "Selected Period"=0D THEN ERROR(' Kindly select a period to continue ');
                
                objPayrollPeriod.RESET;
                objPayrollPeriod.SETRANGE(objPayrollPeriod."Chosen To Send",TRUE);
                IF objPayrollPeriod.FIND('-') THEN
                BEGIN
                 objPayrollPeriod."Chosen To Send":=FALSE;
                 objPayrollPeriod.MODIFY;
                END;
                
                objPayrollPeriod.RESET;
                objPayrollPeriod.SETRANGE(objPayrollPeriod."Date Opened","Selected Period");
                IF objPayrollPeriod.FIND('-') THEN BEGIN
                 objPayrollPeriod."Chosen To Send":= TRUE;
                 objPayrollPeriod.MODIFY;
                END;
                
                
                HR.RESET;
                HR.SETRANGE(HR."No.","HR-Employee"."No.");
                HR.SETRANGE(HR."Current Month Filter","Selected Period");
                IF HR.FIND('-') THEN BEGIN
                REPEAT
                
                //TODO if Exists(Filename) THEN
                ERASE(Filename);
                
                prPostingGroup.GET("HR-Employee"."Posting Group");
                PayslipReportToPrint :=prPostingGroup."Payslip Report";
                IF PayslipReportToPrint = 0 THEN
                  PayslipReportToPrint := 39005585;
                
                Filename:= //TODO SMTPSetup."Path to Save Report"+'Payslip.pdf';
                REPORT.SAVEASPDF(PayslipReportToPrint,Filename,HR);
                //TODO SMTPMail.CreateMessage(//TODO SMTPSetup."Email Sender Name",//TODO SMTPSetup."Email Sender Address",{'awaweru@coretec.co.ke'}"HR-Employee"."E-Mail",'Payslip','',TRUE);
                //TODO smtpMail.AppendToBody('*******************************');
                //TODO smtpMail.AppendToBody('<br><br>');
                ////TODO smtpMail.AppendToBody('Dear '+ HR."First Name" +' '+ HR."Middle Name"+' ,');
                //TODO smtpMail.AppendToBody('Hello, ');
                //TODO smtpMail.AppendToBody('<br><br>');
                //TODO smtpMail.AppendToBody('Please find attached your payslip for '+ FORMAT("Selected Period"));// for the month of January 2014');
                //TODO smtpMail.AppendToBody('<br><br>');
                //TODO smtpMail.AppendToBody('Thanks & Regards');
                //TODO smtpMail.AppendToBody('<br><br>');
                //TODO smtpMail.AppendToBody(//TODO SMTPSetup."Email Sender Name");
                //TODO smtpMail.AppendToBody('<br><br>');
                //TODO smtpMail.AppendToBody('<HR>');
                ////TODO smtpMail.AppendToBody('blaaaaaaaaaaaaaaaaaaaaaaaaaaPlease find attached your payslip');
                ////TODO smtpMail.AppendToBody('<br><br>');
                //TODO smtpMail.AppendToBody('This is a system generated mail.');
                //TODO smtpMail.AppendToBody('<br><br>');
                //TODO smtpMail.AppendToBody('All Enquires regarding wages should be sent to '+ //TODO SMTPSetup."Email Sender Address");
                //TODO smtpMail.AppendToBody('<br><br>');
                
                //TODO SMTPMail.AddAttachment(Filename);
                //TODO SMTPMail.Send;
                
                //TODO if Exists(Filename) THEN
                ERASE(Filename);
                
                //MESSAGE('Passed through');
                
                UNTIL HR.NEXT=0
                END;
                */

            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Selected Period"; "Selected Period")
                {
                    ApplicationArea = All;
                    Caption = 'Payroll Period';
                    TableRelation = "PR Payroll Periods";
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        Filename: Text[50];
        //TODO SMTPSetup: Record "//TODO SMTP Mail Setup";
        //TODO SMTPMail: Codeunit "//TODO SMTP Mail";
        HR: Record "HR Employees";
        "Selected Period": Date;
        objPayrollPeriod: Record "PR Payroll Periods";
        PayslipReportToPrint: Integer;
        prPostingGroup: Record "prEmployee Posting Group";
}
