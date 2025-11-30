#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532304 "Update Recovery Modes"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Update Recovery Modes.rdlc';

    dataset
    {
        dataitem(Loans;Loans)
        {
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                LoanRecoveryModes.Reset;
                LoanRecoveryModes.SetRange("Loan No.",Loans."Loan No.");
                if not LoanRecoveryModes.Find('-') then
                  begin
                LoanRecoveryModes.Init;
                if (Loans."Loan Product Type"='L07') or (Loans."Loan Product Type"='L11') then
                  begin
                LoanRecoveryModes.Code:='SALARY';
                LoanRecoveryModes.Validate(Code);
                end else
                if (Loans."Loan Product Type"='L01') or (Loans."Loan Product Type"='L02') or (Loans."Loan Product Type"='L03') or (Loans."Loan Product Type"='L04') or
                  (Loans."Loan Product Type"='L05') or (Loans."Loan Product Type"='L06') or (Loans."Loan Product Type"='L08') or (Loans."Loan Product Type"='L09')
                or (Loans."Loan Product Type"='L10')then
                begin
                LoanRecoveryModes.Code:='PAYOUT';
                LoanRecoveryModes.Validate(Code);
                end else
                begin
                LoanRecoveryModes.Code:='CASH';
                LoanRecoveryModes.Validate(Code);
                end;
                LoanRecoveryModes."Product ID":=Loans."Loan Product Type";
                LoanRecoveryModes."Loan No.":=Loans."Loan No.";
                LoanRecoveryModes.Insert;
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
        LoanRecoveryModes: Record "Loan Recovery Modes";
}
