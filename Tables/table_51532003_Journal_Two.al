#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532003 "Journal Two"
{

    fields
    {
        field(1;"No.";Integer)
        {
        }
        field(2;"Account No";Code[30])
        {
            TableRelation = if ("Accout Type"=filter("G/L Account")) "G/L Account"
                            else if ("Accout Type"=filter("Fixed Asset")) "Fixed Asset"
                            else if ("Accout Type"=filter(Savings)) "Savings Accounts"
                            else if ("Accout Type"=filter(Credit)) "Credit Accounts"
                            else if ("Accout Type"=filter("Bank Account")) "Bank Account"
                            else if ("Accout Type"=filter(Customer)) Customer
                            else if ("Accout Type"=filter(Vendor)) Vendor;
        }
        field(3;Description;Code[50])
        {
        }
        field(4;"Accout Type";Option)
        {
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset,IC Partner,Savings,Credit,Member';
            OptionMembers = "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit,Member;
        }
        field(8;"Posting Date";Date)
        {
        }
        field(9;Amount;Decimal)
        {
        }
        field(10;"Dim 1";Code[20])
        {
            CaptionClass = '1,2,1';
            Caption = 'Shortcut Dimension 1 Code';
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(1));
        }
        field(12;"Document No";Code[30])
        {
        }
        field(13;"External Doc";Code[30])
        {
        }
        field(14;Posted;Boolean)
        {
        }
        field(15;"Depreciation Book";Code[50])
        {
        }
        field(16;"Batch Name";Code[50])
        {
        }
        field(17;Userid;Code[20])
        {
        }
        field(18;"System created";Boolean)
        {
        }
        field(19;"G/L ACC No.";Code[20])
        {
        }
        field(69021;"Bal Accout Type";Option)
        {
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset,IC Partner,Member,None,Staff';
            OptionMembers = "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Member,"None",Staff;
        }
        field(69022;"bal Account No";Code[30])
        {
        }
        field(69023;"TransaCTION tYPE";Option)
        {
            OptionCaption = ' ,Loan,Repayment,Interest Due,Interest Paid,Bills,Appraisal';
            OptionMembers = " ",Loan,Repayment,"Interest Due","Interest Paid",Bills,Appraisal;
        }
        field(69024;"Loan No";Code[20])
        {
        }
        field(69025;Duplicate;Integer)
        {
        }
        field(69026;"Dim 2";Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(2));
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
