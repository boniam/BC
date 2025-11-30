#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532197 "Product Factory"
{

    fields
    {
        field(1;"Product ID";Code[10])
        {
        }
        field(2;"Product Description";Text[100])
        {
        }
        field(3;"Product Class Type";Option)
        {
            Description = 'Whether Loan Accounts or Operational accounts';
            OptionCaption = ' ,Loan,Savings';
            OptionMembers = " ",Loan,Savings;
        }
        field(4;"Interest Rate (Min.)";Decimal)
        {
        }
        field(5;"Interest Rate (Max.)";Decimal)
        {
        }
        field(6;"Installment Repayment Interval";DateFormula)
        {
        }
        field(7;Status;Option)
        {
            OptionCaption = 'Open,Active,Blocked';
            OptionMembers = Open,Active,Blocked;

            trigger OnValidate()
            begin
                case Status of
                 Status::Active :
                   begin
                
                    case "Product Class Type" of
                      "product class type"::Savings :
                        begin
                          TestField("Product ID"); TestField("Product Description");/* TESTFIELD("Interest Rate (Min.)"); */TestField("Account No. Prefix");
                          TestField("Product Posting Group");
                          end;
                
                       "product class type"::Loan :
                        begin
                          TestField("Product ID"); TestField("Product Description"); TestField("Interest Rate (Min.)"); TestField("Account No. Prefix");
                
                          TestField("Loan  Account [G/L]"); TestField("Loan Interest Account [G/L]"); TestField("Loan Receivable Account[G/L]");
                          TestField("Bill Account Due"); TestField("Product Posting Group");
                
                          /*TESTFIELD(); TESTFIELD(); TESTFIELD(); TESTFIELD(); TESTFIELD(); TESTFIELD();*/
                          end;
                    end;
                
                
                     end;
                end;

            end;
        }
        field(8;Currency;Code[10])
        {
            TableRelation = Currency.Code;
        }
        field(9;"Fixed Loan Term";Boolean)
        {
        }
        field(10;"Withdrawal Interval";DateFormula)
        {
            Description = 'Daily,Weekly,Monthly,Quoterly,Yearly';
        }
        field(11;"Maximum No. of Withdrawal";Integer)
        {
        }
        field(12;"Product Ownership";Option)
        {
            OptionCaption = 'Individual,Joint,Group/Business,Corporate';
            OptionMembers = Individual,Joint,"Group/Business",Corporate;
        }
        field(13;"Min. Customer Age";DateFormula)
        {
        }
        field(14;"Max.Customer Age";DateFormula)
        {
        }
        field(15;"Credit Limit(Overdraft)";Decimal)
        {
        }
        field(16;"Minimum Balance";Decimal)
        {
            Description = 'Operational deposit and withdrawable accounts- formely FOSA';

            trigger OnValidate()
            begin
                if "Minimum Balance"<0 then
                  Error('Minimum balance cannot be less than zero');
            end;
        }
        field(17;"Automatic Overdraft";Boolean)
        {
            Description = 'Current & Savings account';
        }
        field(18;"Customer Segment";Code[30])
        {
            Description = 'Lookup to the Customer Segmentation';
        }
        field(19;"Minimum Contribution";Decimal)
        {
            Description = 'FDR Account';
        }
        field(20;"Product Insured";Boolean)
        {
        }
        field(21;"Account Minimum Balance[%]";Decimal)
        {
        }
        field(22;"Loan  Account [G/L]";Code[15])
        {
            TableRelation = "G/L Account"."No.";
        }
        field(23;"Loan Interest Account [G/L]";Code[15])
        {
            TableRelation = "G/L Account"."No.";
        }
        field(24;"Loan Receivable Account[G/L]";Code[15])
        {
            TableRelation = "G/L Account"."No.";
        }
        field(25;"Use Cycle";Boolean)
        {
        }
        field(26;"Grace Period - Interest";DateFormula)
        {
        }
        field(27;"Product Posting Group";Code[10])
        {
            Description = 'LookUp to Customer Posting Group';
            TableRelation = "Customer Posting Group";
        }
        field(28;"Closure Fee";Code[10])
        {
            Description = 'Savings products';
            TableRelation = "Transaction Types".Code where (Type=const("Member Withdrawal"));
        }
        field(29;"Dormancy Period";DateFormula)
        {
            Description = 'Account no transactions';
        }
        field(30;"Account No. Prefix";Code[4])
        {
        }
        field(31;"Maximum Guarantors";Integer)
        {
        }
        field(32;"Minimum Guarantors";Integer)
        {
        }
        field(33;"Min. Re-application Period";DateFormula)
        {
        }
        field(34;"Minimum Loan Amount";Decimal)
        {
        }
        field(35;"Maximum Loan Amount";Decimal)
        {
        }
        field(36;"Product Category";Option)
        {
            Description = 'Option to help identify type of savings accounts';
            OptionCaption = ' ,Share Capital,Deposit Contribution,Fixed Deposit,Junior Savings,Registration Fee,Benevolent,Unallocated Fund,Micro Credit Deposits';
            OptionMembers = " ","Share Capital","Deposit Contribution","Fixed Deposit","Junior Savings","Registration Fee",Benevolent,"Unallocated Fund","Micro Credit Deposits";
        }
        field(37;"Interest Calculation Method";Option)
        {
            OptionCaption = 'Amortised,Reducing Balance,Straight Line,Reducing Flat';
            OptionMembers = Amortised,"Reducing Balance","Straight Line","Reducing Flat";
        }
        field(38;"Prefferential Default installm";Integer)
        {
        }
        field(39;"Ordinary Default Intallments";Integer)
        {
        }
        field(40;"Can Guarantee Loan";Boolean)
        {
        }
        field(41;"Loan Disbursement Account";Boolean)
        {
        }
        field(42;"Charge Closure Before Maturity";Decimal)
        {
        }
        field(43;"Earns Interest";Boolean)
        {
        }
        field(44;"Interest Expense Account";Code[15])
        {
            TableRelation = "G/L Account";
        }
        field(45;"Interest Payable Account";Code[15])
        {
            TableRelation = "G/L Account";
        }
        field(46;"External EFT Charges";Decimal)
        {
        }
        field(47;"Interest Calc Min Balance";Decimal)
        {
        }
        field(48;"Penalty Calculation Days";DateFormula)
        {
        }
        field(49;"Penalty Percentage";Decimal)
        {
        }
        field(50;"Penalty Calculation Method";Option)
        {
            OptionMembers = "No Penalty","Principal in Arrears","Principal in Arrears+Interest in Arrears","Principal in Arrears+Interest in Arrears+Penalty in Arrears";
        }
        field(51;"Penalty Paid Account";Code[15])
        {
            TableRelation = "G/L Account"."No.";
        }
        field(52;"Ordinary Deposits Multiplier";Integer)
        {
        }
        field(53;"Preferential Dep. Multiplier";Integer)
        {
        }
        field(54;"Allow Multiple Running Loans";Boolean)
        {
        }
        field(55;"Loan Security Inclination";Option)
        {
            OptionCaption = ' ,Short Loan Security,Long Term Loan Security';
            OptionMembers = " ","Short Term Loan Security","Long Term Loan Security";
        }
        field(56;"Loan Span";Option)
        {
            OptionCaption = ' ,Short Term,Long Term';
            OptionMembers = " ","Short Term","Long Term";
        }
        field(57;"Recovery Priority";Integer)
        {

            trigger OnValidate()
            begin
                SavingsAccounts.Reset;
                SavingsAccounts.SetRange(SavingsAccounts."Product Type","Product ID");
                if SavingsAccounts.Find('-') then begin
                  repeat
                    SavingsAccounts."Recovery Priority":="Recovery Priority";
                    SavingsAccounts.Modify;
                    until SavingsAccounts.Next=0;
                  end;

                Loans.Reset;
                Loans.SetRange(Loans."Loan Product Type","Product ID");
                if Loans.Find('-') then begin
                  repeat
                    Loans."Recovery Priority":="Recovery Priority";
                    Loans.Modify;
                    until Loans.Next=0;
                  end;
            end;
        }
        field(58;"Membership Type";Option)
        {
            OptionCaption = ',Ordinary,Preferential';
            OptionMembers = ,Ordinary,Preferential;
        }
        field(59;"Repay Mode";Option)
        {
            OptionCaption = ' ,Checkoff,Salary,Dividend,Fixed Deposit,Internal STO, External STO,Tea,Coffee,Milk,Rice,Others';
            OptionMembers = " ",Checkoff,Salary,Dividend,"Fixed Deposit","Internal STO"," External STO",Tea,Coffee,Milk,Rice,Others;
        }
        field(60;"Compute Interest Due on Postin";Option)
        {
            OptionCaption = ' ,Full Interest Month,Pro-rata,Full Period Interest';
            OptionMembers = " ","Full Interest","Pro-rata","Full Period Interest";
        }
        field(61;"Withholding Tax Account";Code[15])
        {
            TableRelation = "G/L Account";
        }
        field(62;"WithHolding Tax";Decimal)
        {
        }
        field(63;"Bill Account Due";Code[20])
        {
            TableRelation = "G/L Account"."No." where ("Direct Posting"=const(false));
        }
        field(64;"Bill Account Paid";Code[20])
        {
            TableRelation = "G/L Account"."No." where ("Direct Posting"=const(true));
        }
        field(65;"Auto Open Account";Boolean)
        {
        }
        field(66;"Dividend Calc. Method";Option)
        {
            OptionCaption = ' ,Flat Rate,Prorated';
            OptionMembers = " ","Flat Rate",Prorated;
        }
        field(67;"Allow Over Draft";Boolean)
        {
        }
        field(68;"Over Draft Interest %";Decimal)
        {
        }
        field(69;"Over Draft Interest Account";Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(70;"Allow Multiple Over Draft";Boolean)
        {
        }
        field(71;"Search Code";Code[20])
        {
        }
        field(72;"Allow Multiple Accounts";Boolean)
        {
        }
        field(73;"Maximum Deposit Contribution";Decimal)
        {
        }
        field(74;"Minimum Deposit Balance";Decimal)
        {
        }
        field(75;"Type of Discounting";Option)
        {
            OptionCaption = ' ,Loan Discounting,Invoice Discounting,Cheque Discounting';
            OptionMembers = " ","Loan Discounting","Invoice Discounting","Cheque Discounting";
        }
        field(76;"Suspend Interest Account [G/L]";Code[15])
        {
            TableRelation = "G/L Account"."No." where ("Direct Posting"=filter(true));
        }
        field(77;"Repayment Frequency";Option)
        {
            OptionCaption = 'Daily,Weekly,Monthly,Quarterly,Bi-Annual,Yearly';
            OptionMembers = Daily,Weekly,Monthly,Quarterly,"Bi-Annual",Yearly;
        }
        field(78;"Grace Period - Principle";DateFormula)
        {
        }
        field(79;"Nature of Loan Type";Option)
        {
            OptionCaption = ' ,Normal,Defaulter,Mobile';
            OptionMembers = " ",Normal,Defaulter,Mobile;
        }
        field(80;"Account No. Suffix";Code[4])
        {
        }
        field(81;"No. Of Months for Appr. Saving";Integer)
        {
        }
        field(82;"Loan Appraisal Income Acc.";Code[20])
        {
            TableRelation = "G/L Account"."No." where ("Direct Posting"=filter(true));
        }
        field(83;"Minimum Deposit Contribution";Decimal)
        {
        }
        field(84;"Savings Duration";DateFormula)
        {
        }
        field(85;"Savings Withdrawal penalty";Decimal)
        {
        }
        field(86;"Savings Penalty Account";Code[20])
        {
            TableRelation = "G/L Account";

            trigger OnValidate()
            begin
                //TestNoEntriesExist(FIELDCAPTION("Savings Penalty Account"),"Savings Penalty Account")
            end;
        }
        field(89;"Member Category";Code[10])
        {
            TableRelation = "Member Category";
        }
        field(50005;"Statement E-Mail Freq.";DateFormula)
        {
        }
        field(50006;"Discounting %";Decimal)
        {
        }
        field(50007;"Computation %";Decimal)
        {
        }
        field(50008;"Statement Charge";Code[10])
        {
            TableRelation = "Transaction Types".Code where (Type=const(Statement));
        }
        field(39004241;Notice;DateFormula)
        {
        }
        field(39004242;"Allow Mobile Applications";Boolean)
        {
        }
        field(39004243;"Allow Self Guarantee";Boolean)
        {
        }
        field(39004244;"No. of Salary Times";Integer)
        {
        }
        field(39004245;"Salary Period";DateFormula)
        {
        }
        field(39004248;"Minimum Dep. Contribution %";Decimal)
        {
            MaxValue = 100;
            MinValue = 0;
        }
        field(39004249;"Source of Funds";Option)
        {
            OptionMembers = "Internal Fund","External Fund";
        }
        field(39004250;"Source Of Funds No.";Code[20])
        {
            TableRelation = Vendor."No." where ("Vendor Type"=const("Source of Funds"));
        }
        field(39004251;"Max. Member Age";DateFormula)
        {
        }
        field(39004252;"Net Salary Multiplier %";Decimal)
        {
            MaxValue = 100;
            MinValue = 1;
        }
        field(39004253;"Appraisal Parameter Type";Option)
        {
            OptionMembers = "Long Term",Advance,"Corporate or Business";
        }
        field(39004254;"Minimum Guarantors on Max Amt";Integer)
        {
        }
        field(39004255;"Max Amt on Guarantors";Decimal)
        {
        }
        field(39004256;"View Online";Boolean)
        {
        }
        field(39004257;"Requires Salary Processing";Boolean)
        {
        }
        field(39004258;"Mobile Loan";Boolean)
        {
        }
        field(39004259;"Does not Require Batching";Boolean)
        {
        }
        field(39004260;"Minimum Deposit Tiered";Boolean)
        {
        }
        field(39004261;"Minimum Deposit Tiered Code";Code[20])
        {
            TableRelation = "Tiered Charges Header".Code;

            trigger OnValidate()
            begin
                if "Minimum Deposit Tiered"=false then
                  Error('Code must not be specified')
            end;
        }
        field(39004262;Target;Decimal)
        {
        }
        field(39004263;"Accrual Fee Acc. (Income)";Code[20])
        {
            Description = '//Debit account and credit this GL with monthly accrual';
            TableRelation = "G/L Account"."No." where ("Direct Posting"=filter(true),
                                                       "Income/Balance"=const("Income Statement"));
        }
        field(39004264;"Accrue Monthly";Boolean)
        {
            Description = '//Does it charge on monthly basis';
        }
        field(39004265;"Monthly Charges";Decimal)
        {
            Description = '//Amount to be charged on account every month';
        }
        field(39004266;"Loan Group";Option)
        {
            OptionCaption = ' ,BOSA,FOSA,MFI';
            OptionMembers = " ",BOSA,FOSA,MFI;
        }
        field(39004267;"Loan Classification";Option)
        {
            OptionCaption = 'Normal-SASRA,Production-SASRA';
            OptionMembers = "Normal-SASRA","Production-SASRA";
        }
        field(39004268;"% Recovery from Bonus";Decimal)
        {

            trigger OnValidate()
            begin
                if "% Recovery from Bonus">100 then
                  Error('Maximum allowed is 100 %');
            end;
        }
        field(39004269;"Loan Category";Code[10])
        {
            TableRelation = "Credit Product Categories".Code;
        }
        field(39004270;Gurantorship;Option)
        {
            OptionCaption = 'Normal Guarantorship,Co-Guarantorship';
            OptionMembers = "Normal Guarantorship","Co-Guarantorship";
        }
        field(39004271;"Autorecovery From Account";Boolean)
        {
            Description = '//Does it autorecover from account peiodically';
        }
        field(39004272;"Share Capital Loan";Boolean)
        {
            Description = '//At the point of loan disbursement does it recover share capital';
        }
        field(39004273;"Minimum Guarantor Deposits";Decimal)
        {
        }
        field(39004274;"Allow WEB";Boolean)
        {
        }
        field(39004275;AvailableOnMobile;Boolean)
        {
        }
        field(39004276;"Allowed Transaction";Option)
        {
            OptionCaption = 'Withdraw Only,Deposit Only,Withdraw & Deposit,No Transactions';
            OptionMembers = "Withdraw Only","Deposit Only","Withdraw & Deposit","No Transactions";
        }
        field(39004277;"Compute Bills on Posting";Option)
        {
            OptionCaption = ' No Bill,Full Amount,One Installment';
            OptionMembers = " No Bill","Full Amount","One Installment";
        }
        field(39004278;"Annual Loan";Boolean)
        {
        }
        field(39004279;"Special Recovery Cut off";Boolean)
        {
        }
        field(39004280;"Recover Share Capital";Boolean)
        {
        }
        field(39004281;"Excempt Lumpsum Fee";Boolean)
        {
        }
    }

    keys
    {
        key(Key1;"Product ID")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown;"Product ID","Product Description")
        {
        }
    }

    trigger OnDelete()
    begin
        if (Status = Status::Active) or  (Status = Status::Blocked) then
          Error(StatusError);
    end;

    trigger OnModify()
    begin
        /*IF Status = Status::Active THEN
          ERROR(StatusError);*/

    end;

    var
        StatusError: label 'You can not make adjustments to product whose status is not open.';
        SavingsAccounts: Record "Savings Accounts";
        Loans: Record Loans;


    procedure GetReceivablesAccount(ProductCode: Code[20];TransactionType: Option " ",Loan,Repayment,"Interest Due","Interest Paid",Bills,Appraisal): Code[20]
    var
        LoanProductCharges: Record "Loan Product Charges";
    begin
        Get(ProductCode);
        if (TransactionType=Transactiontype::Loan) or (TransactionType=Transactiontype::Repayment) then begin
          exit("Loan  Account [G/L]");
        end
        else if TransactionType=Transactiontype::"Interest Due"then begin
          exit("Loan Receivable Account[G/L]");
        end
        else if TransactionType=Transactiontype::"Interest Paid" then begin
          exit("Loan Interest Account [G/L]");
          //EXIT("Loan Receivable Account[G/L]");
        end
        else if TransactionType=Transactiontype::Bills then begin
          exit("Bill Account Due");
        end
        else if TransactionType=Transactiontype::Appraisal then begin
          LoanProductCharges.Reset;
          LoanProductCharges.SetRange(LoanProductCharges."Product Code","Product ID");
          LoanProductCharges.SetRange(LoanProductCharges.Prorate,LoanProductCharges.Prorate::Appraisal);
          if LoanProductCharges.Find('-') then begin
            exit(LoanProductCharges."Charges G_L Account");
            end;
        end;
    end;
}
