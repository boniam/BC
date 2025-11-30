#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532196 "General Set-Up"
{

    fields
    {
        field(1;"No.";Code[20])
        {
        }
        field(3;"Max. Member Age";DateFormula)
        {
        }
        field(4;"Registration Fee";Decimal)
        {
        }
        field(5;"Min. Member Age";DateFormula)
        {
        }
        field(6;"Rejoining Fees Account";Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(7;"Days for Checkoff";DateFormula)
        {
        }
        field(8;"Guarantors Multiplier";Decimal)
        {
        }
        field(9;"Excise Duty G/L";Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(10;"Rejoining Fee";Decimal)
        {
        }
        field(11;"Excise Duty (%)";Decimal)
        {
        }
        field(12;"Max Loans To Guarantee";Integer)
        {
        }
        field(13;"Bill Account";Code[20])
        {
            TableRelation = "G/L Account"."No." where ("Direct Posting"=const(true));
        }
        field(14;"Funeral Expense Account";Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(15;"Funeral Amount";Decimal)
        {
        }
        field(16;"Unloged Claims Account";Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(17;"Insurance Name";Text[30])
        {
        }
        field(18;"Withdrawal Notice period";DateFormula)
        {
        }
        field(19;Reference;Text[30])
        {
            Description = 'Use to define Client Code for Electronic Find transfer';
        }
        field(20;"Withdrawal Fee";Decimal)
        {
        }
        field(21;"Boosting Maturity";DateFormula)
        {
        }
        field(22;"Boosting Shares %";Decimal)
        {
        }
        field(23;"Share Boost GL";Code[20])
        {
            TableRelation = "G/L Account"."No.";
        }
        field(24;"Charge Type";Code[10])
        {
        }
        field(29;"Transaction Type [Statement]";Code[20])
        {
            TableRelation = "Transaction Types" where (Type=filter(Statement));
        }
        field(30;"External STO Account No.";Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(31;"Withdrawal Fee Account";Code[20])
        {
            TableRelation = "G/L Account"."No.";
        }
        field(32;"Self Guarantee %";Decimal)
        {
        }
        field(33;"Maximum Discounting %";Decimal)
        {
        }
        field(34;"Special Charge on Loans GL";Code[20])
        {
            TableRelation = "G/L Account"."No.";
        }
        field(35;"BBF Claim %";Decimal)
        {
        }
        field(37;"Enforce Picture & Signature";Option)
        {
            Description = 'Enforce Picture & Signature';
            OptionCaption = ' ,Picture,Signature,Both';
            OptionMembers = " ",Picture,Signature,Both;
        }
        field(38;"Allowed Loan Categories";Option)
        {
            OptionCaption = 'Perfoming,Watch,Substandard,Doubtful,Loss';
            OptionMembers = Perfoming,Watch,Substandard,Doubtful,Loss;
        }
        field(39;"Benevolent Claim Account";Code[20])
        {
            TableRelation = "G/L Account"."No.";
        }
        field(40;"Maximum Valuation Period";DateFormula)
        {
        }
        field(41;"Maximum ATM Limit";Decimal)
        {
        }
        field(42;"Dividend Payable Account";Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(43;"Withholding Tax Account";Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(44;"Min. Delegates deposit";Decimal)
        {
        }
        field(45;"Min.Delegate Membership Period";DateFormula)
        {
        }
        field(46;"Min. Delegates Share Capital";Decimal)
        {
        }
        field(47;"ATM Card No Characters";Integer)
        {
        }
        field(48;"Self Deposits(As Guarantor)";Boolean)
        {
        }
        field(49;"Max. Member Age - Disabled";DateFormula)
        {
        }
        field(50;"BDE Loan Comission";Decimal)
        {
        }
        field(51;"BDE Loan Above Target";Decimal)
        {
        }
        field(52;"BDE ATM Comission";Decimal)
        {
        }
        field(53;"BDE New Member Comission";Decimal)
        {
        }
        field(54;"BDE Salary Account Commision";Decimal)
        {
        }
        field(55;"Block Account for Ext.  Loan";Boolean)
        {
        }
        field(56;"Society No.";Code[20])
        {
        }
        field(57;"Minimum Share Capital";Decimal)
        {
        }
        field(58;"BaseMember Nos. on MemberClass";Boolean)
        {
        }
        field(59;"Agency Posting Batch";Text[30])
        {
            TableRelation = "Gen. Journal Batch".Name where ("Journal Template Name"=field("Agency Posting Template"));
        }
        field(60;"Agency Posting Template";Text[30])
        {
            TableRelation = "Gen. Journal Template".Name where (Type=const(General));
        }
        field(61;"Agency Nos";Code[10])
        {
            TableRelation = "No. Series".Code;
        }
        field(62;"Agency Template Name";Text[30])
        {
        }
        field(63;"Agency Batch Name";Text[30])
        {
        }
        field(64;"Agency Savings Product Id";Code[10])
        {
        }
        field(65;"Sacco Comm G/L";Code[20])
        {
            TableRelation = "G/L Account"."No.";
        }
        field(66;"Agency G/L";Code[20])
        {
            TableRelation = "G/L Account"."No.";
        }
        field(67;"Vendor Commission Account";Code[10])
        {
            TableRelation = Vendor where ("Vendor Type"=const("Implementing Partner"));
        }
        field(68;"Agency Balance Minimum Amt";Decimal)
        {
        }
        field(69;"Agency Control Account";Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(70;"Agency Expense Account";Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(71;"Atm Sacco Comm. Account";Code[30])
        {
            TableRelation = "G/L Account" where ("Direct Posting"=const(true));
        }
        field(72;"Atm Bank Comm. Account";Code[30])
        {
            TableRelation = "Bank Account";
        }
        field(73;"Pos Sacco Comm. Account";Code[30])
        {
            TableRelation = "G/L Account" where ("Direct Posting"=const(true));
        }
        field(74;"Pos Bank Comm. Account";Code[30])
        {
            TableRelation = "Bank Account";
        }
        field(75;"Atm Settlement Account";Code[30])
        {
            TableRelation = "Bank Account";
        }
        field(76;"Pos Settlement Account";Code[30])
        {
            TableRelation = "Bank Account";
        }
        field(77;"IPRS Charge";Decimal)
        {
        }
        field(78;"IPRS Charge Account";Code[20])
        {
            TableRelation = "G/L Account";
        }
        field(79;"IPRS Vendor Account";Code[20])
        {
            TableRelation = Vendor;
        }
        field(80;"Maintenance Fee G/L";Code[40])
        {
            TableRelation = "G/L Account"."No.";
        }
        field(81;"Maintenance Fee Amt";Decimal)
        {
        }
        field(82;"Minimum Deposit Amount";Decimal)
        {
        }
        field(83;"Sms Charge Amount";Decimal)
        {
        }
        field(84;"Sms Charge Account";Code[20])
        {
            TableRelation = "G/L Account"."No.";
        }
        field(85;"Loan Collateral Charge %";Decimal)
        {
        }
        field(86;"Excise Duty (%) on mobile";Decimal)
        {
        }
        field(87;"excise duty vendor No 15%";Code[30])
        {
            TableRelation = Vendor;
        }
        field(88;"excise duty vendor No 20%";Code[30])
        {
            TableRelation = Vendor;
        }
        field(50090;"Staff Welfare Account";Code[20])
        {
            TableRelation = "Savings Accounts";
        }
        field(50091;"MBAO KWA SIKU Account";Code[20])
        {
            TableRelation = "Savings Accounts";
        }
        field(50092;"Statement charge";Decimal)
        {
        }
        field(50093;"Statement Charge G/L";Code[40])
        {
            TableRelation = "G/L Account"."No.";
        }
        field(50094;"AGM Date";Date)
        {
        }
    }

    keys
    {
        key(Key1;"No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
