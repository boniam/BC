#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532303 "Cashier Transaction Lines"
{
    DrillDownPageID = "Cashier Transaction Lines";
    LookupPageID = "Cashier Transaction Lines";

    fields
    {
        field(1;"Transaction No";Code[20])
        {
        }
        field(2;"Member No";Code[20])
        {
        }
        field(3;"Transaction Type";Option)
        {
            OptionCaption = ' ,Loan,Repayment,Interest Due,Interest Paid,Bills';
            OptionMembers = " ",Loan,Repayment,"Interest Due","Interest Paid",Bills;

            trigger OnValidate()
            var
                ErrorOnInvalidTransType: label 'Transaction type -%1- is disabled on this document. Please contact your system administrator.';
            begin
                case "Transaction Type" of
                  "transaction type"::Loan:
                    begin
                      Error(ErrorOnInvalidTransType,"Transaction Type");
                      end;
                  end;
            end;
        }
        field(4;"Loan No";Code[20])
        {
            TableRelation = Loans where ("Member No."=field("Member No"),
                                         Posted=const(true));
        }
        field(5;Amount;Decimal)
        {

            trigger OnValidate()
            begin
                if Amount<0 then
                  Error('Amount cannot be less than zero');


                DiffReg:=0;

                if savingsacc.Get("Account No") then
                  savingsacc.CalcFields(Balance);

                case savingsacc."Product Category" of
                  savingsacc."product category"::"Registration Fee":
                    begin

                if ProductF.Get("Product Type") then begin
                  ProductF.TestField("Minimum Balance");
                  DiffReg:=(ProductF."Minimum Balance"-savingsacc.Balance);
                   //MESSAGE('The difference is %1',DiffReg);
                  if DiffReg >=0 then begin

                  if Amount >= DiffReg then
                  Amount:=DiffReg else
                  Amount:=Amount;

                  end else begin
                  Amount:=0;
                  end;

                  end;
                  end;
                  end;


                case "Transaction Type" of
                  "transaction type"::Repayment:
                    begin

                    TestField("Loan No");
                    if Loans.Get("Loan No") then begin
                    Loans.CalcFields("Outstanding Balance");

                    if Amount >= Loans."Outstanding Balance" then
                    Amount:=Loans."Outstanding Balance" else
                    Amount:=Amount;

                  end;
                  end;
                  end;


                DiffShare:=0;

                ///Control Share capital
                savingsacc.Reset;
                savingsacc.SetRange("No.","Account No");
                savingsacc.SetRange(savingsacc."Product Category",savingsacc."product category"::"Share Capital");
                //MESSAGE('I got here 1');
                if savingsacc.Find('-') then begin
                  savingsacc.CalcFields(savingsacc.Balance);
                  if members.Get(savingsacc."Member No.") then begin
                  //  MESSAGE('The member is %1',members.Name);
                    members.TestField(members."Member Category");
                     if memberCat.Get(members."Member Category") then begin
                    //   MESSAGE('I got here');

                          DiffShare:=memberCat."Share Capital"-savingsacc.Balance;
                          if DiffShare>0 then begin
                              if Amount >= DiffShare then
                              Amount:=DiffShare else
                              Amount:=Amount;
                              end else begin
                              Amount:=0;
                              end;

                        end;
                    end;
                  end;
                ///Control Share capital
            end;
        }
        field(6;"Transaction Date";Date)
        {
        }
        field(7;"Account No";Code[20])
        {
            TableRelation = if (Type=const(Credit)) "Credit Accounts" where ("Member No."=field("Member No"))
                            else if (Type=const(Savings)) "Savings Accounts" where ("Member No."=field("Member No"));

            trigger OnValidate()
            begin
                if creditacc.Get("Account No") then
                "Member No":=creditacc."Member No."
                else if savingsacc.Get("Account No") then

                  "Member No":=savingsacc."Member No.";
                "Product Type":=savingsacc."Product Type";
            end;
        }
        field(8;Type;Option)
        {
            OptionCaption = 'Savings,Credit';
            OptionMembers = Savings,Credit;

            trigger OnValidate()
            begin
                if CashierTransactions.Get("Transaction No") then begin
                  "Member No":=CashierTransactions."Member No.";
                  end;
            end;
        }
        field(9;"Product Type";Code[80])
        {
            Editable = false;
            TableRelation = "Product Factory"."Product ID";
        }
    }

    keys
    {
        key(Key1;"Transaction No","Account No",Amount,"Transaction Type","Loan No")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        Error('You can not Delete transactions');
    end;

    trigger OnInsert()
    begin
        if CashierTransactions.Get("Transaction No") then begin
          "Member No":=CashierTransactions."Member No.";
          end;
    end;

    trigger OnModify()
    begin
         Error('You can not Modify transactions');
    end;

    var
        creditacc: Record "Credit Accounts";
        savingsacc: Record "Savings Accounts";
        ProductF: Record "Product Factory";
        DiffReg: Decimal;
        Loans: Record Loans;
        members: Record Members;
        memberCat: Record "Member Category";
        DiffShare: Decimal;
        CashierTransactions: Record "Cashier Transactions";
}
