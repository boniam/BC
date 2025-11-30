#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532219 "Dividend Instructions - Member"
{

    fields
    {
        field(1;"Entry No.";Integer)
        {
            Enabled = false;
        }
        field(2;"Member No.";Code[10])
        {
        }
        field(3;"Account Type";Option)
        {
            Caption = 'Account Type';
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset,IC Partner,Savings,Credit';
            OptionMembers = "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        }
        field(4;"Account No.";Code[20])
        {
            Caption = 'Account No.';
            TableRelation = if ("Account Type"=const("G/L Account")) "G/L Account" where ("Account Type"=const(Posting),
                                                                                          Blocked=const(false))
                                                                                          else if ("Account Type"=const(Customer)) Customer
                                                                                          else if ("Account Type"=const(Vendor)) Vendor
                                                                                          else if ("Account Type"=const("Bank Account")) "Bank Account"
                                                                                          else if ("Account Type"=const("Fixed Asset")) "Fixed Asset"
                                                                                          else if ("Account Type"=const("IC Partner")) "IC Partner"
                                                                                          else if ("Account Type"=const(Savings)) "Savings Accounts" where ("Member No."=field("Member No."),
                                                                                                                                                            Blocked=filter(" "),
                                                                                                                                                            "Product Category"=filter(<>"Fixed Deposit"))
                                                                                                                                                            else if ("Account Type"=const(Credit)) "Credit Accounts" where ("Member No."=field("Member No."),
                                                                                                                                                                                                                            Blocked=filter(" "));

            trigger OnValidate()
            begin
                case "Account Type" of
                 "account type"::Savings : begin
                  if SavingsAccounts.Get("Account No.") then
                   "Product Type":=SavingsAccounts."Product Type";
                 end;

                 "account type"::Credit : begin
                  if CreditAccounts.Get("Account No.") then
                   "Product Type":=CreditAccounts."Product Type"
                 end;
                end;
            end;
        }
        field(5;"Loan No.";Code[10])
        {
            TableRelation = Loans where ("Member No."=field("Member No."),
                                         "Loan Account"=field("Account No."));
        }
        field(6;"Recovery Type";Option)
        {
            OptionCaption = ' ,Based on Amount,Based on (%)';
            OptionMembers = " ","Based on Amount","Based on (%)";
        }
        field(7;Amount;Decimal)
        {
        }
        field(8;"Product Type";Code[10])
        {
        }
        field(9;"Sent Online";Boolean)
        {
        }
        field(10;Priority;Integer)
        {
        }
        field(11;"Recurrent Over Years";Boolean)
        {
        }
        field(12;"Last Modified Date";Date)
        {
        }
    }

    keys
    {
        key(Key1;"Member No.","Account No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnModify()
    begin
        "Last Modified Date":=Today;

        DividendInstructionsMember.Reset;
        DividendInstructionsMember.SetRange("Recovery Type",DividendInstructionsMember."recovery type"::"Based on (%)");
        DividendInstructionsMember.SetRange("Member No.",DividendInstructionsMember."Member No.");
        if DividendInstructionsMember.Find('-') then begin
          DividendInstructionsMember.CalcSums(Amount);
          if Amount>100 then
            Error(Err001);
          end;
    end;

    var
        CreditAccounts: Record "Credit Accounts";
        SavingsAccounts: Record "Savings Accounts";
        DividendInstructionsMember: Record "Dividend Instructions - Member";
        Err001: label 'Percentage cannot be more than 100';
}
