#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532061 "Modify Payroll Branch"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Modify Payroll Branch.rdlc';
    Permissions = TableData "G/L Entry" = rimd;

    dataset
    {
        dataitem("G/L Entry"; "G/L Entry")
        {
            //TODO  DataItemTableView = where("G/L Account No."=filter('500-100-608'|'700-000-209'|'700-000-207'|'700-000-204'|'700-000-201'|'500-100-610'|'500-100-607'|'500-100-604'),"Posting Date"=filter(>08;
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin

                newstrr := '';
                newstrr := DelChr("G/L Entry".Description, '<>', 'H.L-');
                newstrr := Format(newstrr, 15);
                HREmployees.Reset;
                HREmployees.SetRange("No.", newstrr);
                if HREmployees.Find('-') then begin
                    "G/L Entry"."Global Dimension 1 Code" := HREmployees."Global Dimension 1 Code";//} "G/L Entry"."Global Dimension 1 Code":='HQ';
                    "G/L Entry".Modify;
                end;
                newstrr := '';
                newstrr := DelChr("G/L Entry".Description, '<>', 'Pension-');
                newstrr := Format(newstrr, 15);
                HREmployees.Reset;
                HREmployees.SetRange("No.", newstrr);
                if HREmployees.Find('-') then begin
                    "G/L Entry"."Global Dimension 1 Code" := HREmployees."Global Dimension 1 Code";// }"G/L Entry"."Global Dimension 1 Code":='HQ';

                    "G/L Entry".Modify;
                end;

                //Gratuity-72MM
                newstrr := '';
                newstrr := DelChr("G/L Entry".Description, '<>', 'Gratuity-');
                newstrr := Format(newstrr, 15);
                HREmployees.Reset;
                HREmployees.SetRange("No.", newstrr);
                if HREmployees.Find('-') then begin
                    "G/L Entry"."Global Dimension 1 Code" := HREmployees."Global Dimension 1 Code";// ELSE} "G/L Entry"."Global Dimension 1 Code":='HQ';

                    "G/L Entry".Modify;
                end;
                //Pension-23MM
                newstrr := '';
                newstrr := DelChr("G/L Entry".Description, '<>', 'N.S.S.F-');
                newstrr := Format(newstrr, 15);
                HREmployees.Reset;
                HREmployees.SetRange("No.", newstrr);
                if HREmployees.Find('-') then begin
                    "G/L Entry"."Global Dimension 1 Code" := HREmployees."Global Dimension 1 Code";// ELSE} "G/L Entry"."Global Dimension 1 Code":='HQ';

                    "G/L Entry".Modify;
                end;
                //N.S.S.F-71MM
                newstrr := '';
                newstrr := DelChr("G/L Entry".Description, '<>', 'Basic Pay-');
                newstrr := Format(newstrr, 15);
                HREmployees.Reset;
                HREmployees.SetRange("No.", newstrr);
                if HREmployees.Find('-') then begin
                    "G/L Entry"."Global Dimension 1 Code" := HREmployees."Global Dimension 1 Code";// ELSE} "G/L Entry"."Global Dimension 1 Code":='HQ';

                    "G/L Entry".Modify;
                end;
                newstrr := '';
                newstrr := DelChr("G/L Entry".Description, '<>', 'House Allowance-');
                newstrr := Format(newstrr, 15);
                HREmployees.Reset;
                HREmployees.SetRange("No.", newstrr);
                if HREmployees.Find('-') then begin
                    "G/L Entry"."Global Dimension 1 Code" := HREmployees."Global Dimension 1 Code";
                    "G/L Entry".Modify;
                end;


                newstrr := DelChr("G/L Entry".Description, '<>', 'Medical Allowance-');
                newstrr := Format(newstrr, 15);
                HREmployees.Reset;
                HREmployees.SetRange("No.", newstrr);
                if HREmployees.Find('-') then begin
                    "G/L Entry"."Global Dimension 1 Code" := HREmployees."Global Dimension 1 Code";// ELSE} "G/L Entry"."Global Dimension 1 Code":='HQ';

                    "G/L Entry".Modify;
                end;
                newstrr := '';
                newstrr := DelChr("G/L Entry".Description, '<>', 'Responsibility Allowance-');
                newstrr := Format(newstrr, 15);
                HREmployees.Reset;
                HREmployees.SetRange("No.", newstrr);
                if HREmployees.Find('-') then begin
                    "G/L Entry"."Global Dimension 1 Code" := HREmployees."Global Dimension 1 Code";// ELSE }"G/L Entry"."Global Dimension 1 Code":='HQ';

                    "G/L Entry".Modify;
                end;
                newstrr := '';
                newstrr := DelChr("G/L Entry".Description, '<>', 'Risk Allowance-');
                newstrr := Format(newstrr, 15);
                HREmployees.Reset;
                HREmployees.SetRange("No.", newstrr);
                if HREmployees.Find('-') then begin
                    "G/L Entry"."Global Dimension 1 Code" := HREmployees."Global Dimension 1 Code";// ELSE} "G/L Entry"."Global Dimension 1 Code":='HQ';

                    "G/L Entry".Modify;
                end;
                //700-000-201
                newstrr := '';
                newstrr := DelChr("G/L Entry".Description, '<>', 'H.L-');
                newstrr := Format(newstrr, 15);
                HREmployees.Reset;
                HREmployees.SetRange("No.", newstrr);
                if HREmployees.Find('-') then begin
                    "G/L Entry"."Global Dimension 1 Code" := HREmployees."Global Dimension 1 Code";//ELSE} "G/L Entry"."Global Dimension 1 Code":='HQ';

                    "G/L Entry".Modify;
                end;
                //magesta
                //NHIF
                newstrr := '';
                newstrr := DelChr("G/L Entry".Description, '<>', 'N.H.I.F-');
                newstrr := Format(newstrr, 15);
                HREmployees.Reset;
                HREmployees.SetRange("No.", newstrr);
                if HREmployees.Find('-') then begin
                    "G/L Entry"."Global Dimension 1 Code" := HREmployees."Global Dimension 1 Code";//ELSE} "G/L Entry"."Global Dimension 1 Code":='HQ';

                    "G/L Entry".Modify;
                end;
                //NHIF
                //HELB
                newstrr := '';
                newstrr := DelChr("G/L Entry".Description, '<>', 'Helb-');
                newstrr := Format(newstrr, 15);
                HREmployees.Reset;
                HREmployees.SetRange("No.", newstrr);
                if HREmployees.Find('-') then begin
                    "G/L Entry"."Global Dimension 1 Code" := HREmployees."Global Dimension 1 Code";//ELSE} "G/L Entry"."Global Dimension 1 Code":='HQ';

                    "G/L Entry".Modify;
                end;
                //HELB
                //PAYE
                newstrr := '';
                newstrr := DelChr("G/L Entry".Description, '<>', 'P.A.Y.E-');
                newstrr := Format(newstrr, 15);
                HREmployees.Reset;
                HREmployees.SetRange("No.", newstrr);
                if HREmployees.Find('-') then begin
                    "G/L Entry"."Global Dimension 1 Code" := HREmployees."Global Dimension 1 Code";//ELSE} "G/L Entry"."Global Dimension 1 Code":='HQ';

                    "G/L Entry".Modify;
                end;
                //PAYE
                if "G/L Entry"."G/L Account No." = '500-100-608' then begin
                    //MESSAGE('DONE%1',newstrr);
                    "G/L Entry"."Global Dimension 1 Code" := 'HQ';//HREmployees."Global Dimension 1 Code";
                    "G/L Entry".Modify;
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
        HREmployees: Record "HR Employees";
        newstrr: Text[100];
}

