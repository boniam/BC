#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532471 "Agent Sent Sms"
{

    fields
    {
        field(1;"Entry No";Integer)
        {
            AutoIncrement = true;
            Editable = false;
            InitValue = 0;
        }
        field(2;"Agent Code";Code[20])
        {
            Editable = false;
        }
        field(3;"Document No";Code[20])
        {
            Editable = false;
        }
        field(4;"ID Number";Text[20])
        {
            Editable = false;
        }
        field(5;DateTime;DateTime)
        {
            Editable = false;
        }
        field(6;"Text Message";Text[250])
        {
            Editable = false;
        }
        field(7;"Source Transaction";Option)
        {
            Editable = false;
            OptionCaption = ' ,LoanApplication,Withdrawal,Deposit,LoanRepayment,Transfer,ShareDeposit,BioRegistration,Balance,MiniStatement,Paybill,MemberActivation,MemberRegistration,Micro-Group,Account-Opening';
            OptionMembers = " ",LoanApplication,Withdrawal,Deposit,LoanRepayment,Transfer,ShareDeposit,BioRegistration,Balance,MiniStatement,Paybill,MemberActivation,MemberRegistration,"Micro-Group","Account-Opening";
        }
    }

    keys
    {
        key(Key1;"Entry No")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
