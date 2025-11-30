#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532023 "Update Loan StartDate"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Update Loan StartDate.rdlc';

    dataset
    {
        dataitem(Loans;Loans)
        {
            DataItemTableView = where("Expected Date of Completion"=filter(''));
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                begin
                  //compute expected end date based on application date
                  if ProdFac.Get(Loans."Loan Product Type") then begin
                   if Format(ProdFac."Grace Period - Principle") <>'' then begin
                    Loans."Repayment Start Date":=CalcDate(ProdFac."Grace Period - Principle",Loans."Application Date");
                    Loans."Repayment Start Date":=CalcDate('CM',Loans."Repayment Start Date");
                    IntstallMentPeriodText:=Format(Loans.Installments)+'M';
                    Evaluate(InstalmentPeriods,IntstallMentPeriodText);
                    Loans."Expected Date of Completion":=CalcDate(InstalmentPeriods,Loans."Repayment Start Date");
                   end else begin
                    Loans."Repayment Start Date":=CalcDate('CM',Loans."Application Date");
                    IntstallMentPeriodText:=Format(Loans.Installments)+'M';
                    Evaluate(InstalmentPeriods,IntstallMentPeriodText);
                    Loans."Expected Date of Completion":=CalcDate(InstalmentPeriods,Loans."Repayment Start Date");
                   end;
                  end;
                end;
                Loans.Modify;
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
        ProdFac: Record "Product Factory";
        IntstallMentPeriodText: Text;
        InstalmentPeriods: DateFormula;
}
