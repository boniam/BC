#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532271 "M-SACCO SMS Messages"
{

    fields
    {
        field(1;"Entry No";Integer)
        {
            AutoIncrement = false;
            NotBlank = true;
        }
        field(2;Source;Option)
        {
            OptionCaption = 'New Member,New Account,Loan Account Approval,Deposit Confirmation,Cash Withdrawal Confirm,Loan Application,Loan Appraisal,Loan Guarantors,Loan Rejected,Loan Posted,Loan defaulted,Salary Processing,Teller Cash Deposit, Teller Cash Withdrawal,Teller Cheque Deposit,Fixed Deposit Maturity,InterAccount Transfer,Account Status,Status Order,EFT Effected, ATM Application Failed,ATM Collection,MSACCO,Member Changes,Cashier Below Limit,Cashier Above Limit,Chq Book,Bulk';
            OptionMembers = "New Member","New Account","Loan Account Approval","Deposit Confirmation","Cash Withdrawal Confirm","Loan Application","Loan Appraisal","Loan Guarantors","Loan Rejected","Loan Posted","Loan defaulted","Salary Processing","Teller Cash Deposit"," Teller Cash Withdrawal","Teller Cheque Deposit","Fixed Deposit Maturity","InterAccount Transfer","Account Status","Status Order","EFT Effected"," ATM Application Failed","ATM Collection",MSACCO,"Member Changes","Cashier Below Limit","Cashier Above Limit","Chq Book",Bulk;
        }
        field(3;"Telephone No";Code[20])
        {
        }
        field(4;"Date Entered";Date)
        {
        }
        field(5;"Time Entered";Time)
        {
        }
        field(6;"Entered By";Code[150])
        {
        }
        field(7;"SMS Message";Text[250])
        {
        }
        field(8;"Sent To Server";Option)
        {
            OptionCaption = 'No,Yes,Failed';
            OptionMembers = No,Yes,Failed;
        }
        field(9;"Date Sent to Server";Date)
        {
        }
        field(13;"Account No";Code[30])
        {
        }
        field(15;"Document No";Code[30])
        {
        }
        field(16;"System Created Entry";Boolean)
        {
        }
        field(17;"Bulk SMS Balance";Decimal)
        {
        }
        field(21;IsChargeable;Boolean)
        {
        }
        field(22;Posted;Boolean)
        {
        }
        field(23;Source2;Code[20])
        {
        }
        field(24;"Entry No.";Integer)
        {
            AutoIncrement = true;
        }
        field(25;Status;Option)
        {
            OptionCaption = 'Normal,Failed';
            OptionMembers = Normal,Failed;
        }
    }

    keys
    {
        key(Key1;"Entry No","Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        NoSetup: Record "General Ledger Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
}
