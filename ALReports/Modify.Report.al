#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532009 Modify
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Modify.rdlc';

    dataset
    {
        dataitem("For Savings Account";"For Savings Account")
        {
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                if AccountApplication.Get("For Savings Account".Name) then begin
                ProductFactory.Get('SAVINGS');
                SavingsAcc."No.":= ProductFactory."Account No. Prefix"+AccountApplication."No."+/*+'-'+*/ProductFactory."Account No. Suffix";
                if SavingsAccounts.Get(SavingsAcc."No.") then begin
                  /*SavingsAcc."Product Type" := ProductFactory."Product ID";
                  SavingsAcc."Product Name":=ProductFactory."Product Description";
                  SavingsAcc."Member No." := AccountApplication."No.";
                  SavingsAcc.VALIDATE(SavingsAcc.Name,AccountApplication.Name);
                  SavingsAcc."ID No.":=AccountApplication."ID No.";
                  SavingsAcc."Passport No.":=AccountApplication."Passport No.";
                  SavingsAcc."Customer Posting Group":=ProductFactory."Product Posting Group";
                  SavingsAcc.County:=AccountApplication.City;
                  //SavingsAcc."Pledge Amount":=AccountApplication."Pledge Amount";
                  SavingsAcc."Phone No.":=AccountApplication."Phone No.";
                  SavingsAcc."Mobile Phone No":=AccountApplication."Mobile Phone No";
                  SavingsAcc."Current Address":=AccountApplication."Current Address";
                  SavingsAcc."Post Code" :=AccountApplication."Post Code";
                  SavingsAcc.City:=AccountApplication.City;
                  SavingsAcc."Member Category":=AccountApplication."Member Category";
                  SavingsAcc.Status:=SavingsAcc.Status::Dormant;
                  //SavingsAcc."Parent Account No.":=AccountApplication."Parent Account No.";
                  //SavingsAcc."Country/Region Code" :=AccountApplication.re;
                  SavingsAcc."Home Address":=AccountApplication."Home Address";
                  SavingsAcc."Registration Date":=TODAY;
                  SavingsAcc."Date of Birth":=AccountApplication."Date of Birth";
                  SavingsAcc."Birth Certificate No.":=AccountApplication."Birth Certificate No.";
                  SavingsAcc."Payroll/Staff No./Farm No." :=AccountApplication."Payroll/Staff No./Farm No.";
                  SavingsAcc."Recruited By":=AccountApplication."Recruited By";
                  SavingsAcc.Gender:=AccountApplication.Gender;
                  SavingsAcc."Recruited by Type":=AccountApplication."Recruited by Type";
                  SavingsAcc."Relationship Manager":=AccountApplication."Relationship Manager";
                  SavingsAcc."Marital Status":=AccountApplication."Marital Status";
                  SavingsAcc."Responsibility Center":=AccountApplication."Responsibility Center";
                  SavingsAcc."Company Registration No.":=AccountApplication."Company Registration No.";
                  SavingsAcc."Employer Code":=AccountApplication."Employer Code";
                  SavingsAcc."Old Member No.":=AccountApplication."Old Member No.";
                  SavingsAcc."Associated Member No.":= AccountApplication."Associated Member No.";
                  SavingsAcc."Global Dimension 1 Code":=AccountApplication."Global Dimension 1 Code";
                  SavingsAcc."Global Dimension 2 Code":=AccountApplication."Global Dimension 2 Code";
                  SavingsAcc."Group Account No":= AccountApplication."Group Account No.";
                  SavingsAcc."Created By":=AccountApplication."Created By";
                  //SavingsAcc."Savings Account No." := AccountApplication."Savings Account No.";
                  //SavingsAcc."Fixed Deposit Type" := AccountApplication."Fixed Deposit Type";
                  SavingsAcc."Product Category":=ProductFactory."Product Category";
                  SavingsAcc."Loan Disbursement Account":=ProductFactory."Loan Disbursement Account";
                  SavingsAcc."Can Guarantee Loan":=ProductFactory."Can Guarantee Loan";
                
                  SavingsAcc.INSERT;
                  */
                
                
                 lineNo+=10000;
                 Journal.Init;
                 Journal."Journal Template Name":='CASHRCPT';
                 Journal."Journal Batch Name":='LEONARD';
                 Journal."Line No.":=lineNo;
                 Journal."Account Type":=Journal."account type"::Savings;
                 Journal."Account No.":="For Savings Account".OldSavAcc;
                 Journal.Validate(Journal."Account No.");
                 Journal."Posting Date":=Today;
                   Journal."Document No.":='Transfer21/02/2020';
                 Journal.Amount:="For Savings Account".Amount;
                 Journal.Validate(Journal.Amount);
                 Journal.Description:='Transfer to New Savings';
                 Journal."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
                 Journal."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
                 Journal.Validate(Journal."Shortcut Dimension 1 Code");
                 Journal.Validate(Journal."Shortcut Dimension 2 Code");
                 if Journal.Amount<>0 then
                 Journal.Insert;
                
                 lineNo+=10000;
                 Journal.Init;
                 Journal."Journal Template Name":='CASHRCPT';
                 Journal."Journal Batch Name":='LEONARD';
                 Journal."Line No.":=lineNo;
                 Journal."Account Type":=Journal."account type"::Savings;
                 Journal."Account No.":=SavingsAccounts."No.";
                 Journal.Validate(Journal."Account No.");
                 Journal."Posting Date":=Today;
                   Journal."Document No.":='Transfer21/02/2020';
                 Journal.Amount:="For Savings Account".Amount*-1;
                 Journal.Validate(Journal.Amount);
                 Journal.Description:='Transfer from Old Savings';
                 Journal."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
                 Journal."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
                 Journal.Validate(Journal."Shortcut Dimension 1 Code");
                 Journal.Validate(Journal."Shortcut Dimension 2 Code");
                 if Journal.Amount<>0 then
                 Journal.Insert;
                 //Post
                 /*Journal.RESET;
                 Journal.SETRANGE("Journal Template Name",'CASHRCPT');
                 Journal.SETRANGE("Journal Batch Name",'LEONARD');
                 IF Journal.FIND('-') THEN BEGIN
                 CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post New",Journal);
                 Posted:=TRUE;
                 COMMIT;
                 MODIFY
                 END;
                 */
                 //END;
                 //END;
                 /*END ELSE BEGIN
                 CurrReport.SKIP;
                 END;
                 */
                
                 //IF "Journal Two".Amount>0 THEN
                 //"Journal Two".DELETEALL;
                  end;
                  end;

            end;

            trigger OnPreDataItem()
            begin
                  Journal.Reset;
                 Journal.SetRange("Journal Template Name",'CASHRCPT');
                 Journal.SetRange("Journal Batch Name",'LEONARD');
                 Journal.DeleteAll;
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
        AccountApplication: Record Members;
        ProductFactory: Record "Product Factory";
        SavingsAcc: Record "Savings Accounts";
        SavingsAccounts: Record "Savings Accounts";
        Journal: Record "Gen. Journal Line";
        Mem: Record Members;
        LOANSAPP: Record Loans;
        loantype: Record "Product Factory";
        lineNo: Integer;
}
