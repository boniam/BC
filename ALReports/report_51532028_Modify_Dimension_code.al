#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532028 "Modify Dimension code"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Modify Dimension code.rdlc';
    Permissions = TableData "G/L Entry"=rimd;

    dataset
    {
        dataitem("G/L Entry";"G/L Entry")
        {
            DataItemTableView = where("G/L Account No."=filter('500-100-504'));
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                 //IF GLEntry1."Source No."='BIMP0013' THEN BEGIN GLEntry1."Global Dimension 1 Code":='HQ';  END;
                 //000-100-901|700-000-509|000-100-902|000-100-901|000-100-900
                // IF "G/L Entry"."G/L Account No."='700-000-509|000-100-902|000-100-901|000-100-900' THEN BEGIN
                 if "G/L Entry"."Global Dimension 2 Code"='CIAGIINI' then begin
                // // 000-100-900|000-100-901|000-100-902|000-100-905
                 "G/L Entry"."Global Dimension 1 Code":='HQ';//CIAGIINI';
                 "G/L Entry".Modify;
                // // END;//500-100-519|500-100-502|500-100-520|500-100-530|400-000-710|300-000-106
                 end;//700-000-509|000-100-902|000-100-901|000-100-900
                // // // sorce no WHERE(Source No.=FILTER(L0639114603))//600-000-418|700-000-109
                // // // // IF "G/L Entry"."G/L Account No."='500-100-519|500-100-502|500-100-520|400-000-710|500-100-530' THEN BEGIN
                // IF "G/L Entry"."Global Dimension 1 Code"='CIAGIINI'THEN BEGIN//HQ' THEN BEGIN
                // // //
                // "G/L Entry"."Global Dimension 1 Code":='HQ';//CIAGIINI';
                // "G/L Entry".MODIFY;
                // END;
                // END;//WHERE(G/L Account No.=FILTER(000-100-900|000-100-901|000-100-902|000-100-905))
                // //WHERE(G/L Account No.=FILTER(400-000-401))
                // CashierTransactions.RESET;
                // CashierTransactions.SETRANGE(No,"G/L Entry"."Document No.");
                // IF CashierTransactions.FIND('-') THEN BEGIN
                //  "G/L Entry"."Global Dimension 1 Code":=CashierTransactions."Global Dimension 1 Code";
                //
                //  END ELSE "G/L Entry"."Global Dimension 1 Code":='HQ';
                //   "G/L Entry".MODIFY;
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
        CashierTransactions: Record "Cashier Transactions";
}
