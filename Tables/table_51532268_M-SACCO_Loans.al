#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532268 "M-SACCO Loans"
{

    fields
    {
        field(1;"Entry no";Integer)
        {
            AutoIncrement = true;
            Editable = false;
        }
        field(2;"Account No";Text[30])
        {
            Editable = false;
        }
        field(3;Date;DateTime)
        {
        }
        field(4;"Requested Amount";Decimal)
        {
            Editable = false;
        }
        field(5;Posted;Boolean)
        {
            Editable = true;
        }
        field(6;Status;Option)
        {
            OptionCaption = 'Pending,Successful,Failed,Appraisal';
            OptionMembers = Pending,Successful,Failed,Appraisal;
        }
        field(7;"Date Posted";DateTime)
        {
        }
        field(8;Remarks;Text[200])
        {
            Editable = false;
        }
        field(9;DocumentNo;Text[30])
        {
            Editable = false;
        }
        field(10;"Latest Salary Amount";Decimal)
        {
            Editable = false;
        }
        field(11;"STO Amount";Decimal)
        {
        }
        field(12;"Net Salary";Decimal)
        {
        }
        field(13;"Total loans";Decimal)
        {
        }
        field(14;"Approved Amount";Decimal)
        {
        }
        field(15;"Commision Amount";Decimal)
        {
        }
        field(16;"Loan Product Type";Option)
        {
            OptionMembers = "Salary Advance","Instant Loan","Other Loans";
        }
        field(17;Amount;Decimal)
        {
        }
        field(18;"Loan Code";Code[10])
        {
        }
    }

    keys
    {
        key(Key1;"Entry no")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
           Error('Deletion not allowed');
    end;
}
