#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532465 "Tariff Header"
{

    fields
    {
        field(1;"Code";Code[20])
        {
        }
        field(2;Description;Text[30])
        {
        }
        field(3;"Transaction Type";Option)
        {
            OptionCaption = ' ,LoanApplication,Withdrawal,Deposit,LoanRepayment,Transfer,ShareDeposit,BioRegistration,Balance,MiniStatement,Paybill,MemberActivation,MemberRegistration,Micro-Group,Account-Opening';
            OptionMembers = " ",LoanApplication,Withdrawal,Deposit,LoanRepayment,Transfer,ShareDeposit,BioRegistration,Balance,MiniStatement,Paybill,MemberActivation,MemberRegistration,"Micro-Group","Account-Opening";
        }
        field(4;"Trans Type Agents";Option)
        {
            OptionCaption = ' ,LoanApplication,Withdrawal,Deposit,LoanRepayment,Transfer,ShareDeposit,BioRegistration,Balance,MiniStatement,Paybill,MemberActivation,MemberRegistration,Micro-Group,Account-Opening';
            OptionMembers = " ",LoanApplication,Withdrawal,Deposit,LoanRepayment,Transfer,ShareDeposit,BioRegistration,Balance,MiniStatement,Paybill,MemberActivation,MemberRegistration,"Micro-Group","Account-Opening";
        }
        field(5;"Vendor Commission Account";Text[30])
        {
            TableRelation = Vendor;
        }
        field(6;"Sacco Commission Account";Text[30])
        {
            TableRelation = "G/L Account" where ("Direct Posting"=const(true));
        }
        field(7;"Charge Excise Duty";Boolean)
        {
        }
    }

    keys
    {
        key(Key1;"Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
