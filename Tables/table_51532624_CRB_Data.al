#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532624 "CRB Data"
{

    fields
    {
        field(1;Branch;Code[50])
        {
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(2));
        }
        field(2;Supersave;Decimal)
        {
        }
        field(3;"Share Capital";Decimal)
        {
        }
        field(4;Savings;Decimal)
        {
        }
        field(5;Loans;Decimal)
        {
        }
        field(6;"Loans Disbursed";Decimal)
        {
        }
        field(7;ConsumerEmail;Code[50])
        {
        }
        field(8;Currency;Code[10])
        {
        }
        field(9;DaysArrears;Integer)
        {
        }
        field(10;DisbursementDate;Date)
        {
        }
        field(11;DOB;Date)
        {
        }
        field(12;FirstName;Text[50])
        {
        }
        field(13;LastName;Text[50])
        {
        }
        field(14;Gender;Text[30])
        {
        }
        field(15;"Mobile PhoneNo";Text[30])
        {
        }
        field(16;IncomeAmount;Decimal)
        {
        }
        field(17;IndustyType;Text[30])
        {
        }
        field(18;InstallmentAmt;Decimal)
        {
        }
        field(19;InstallArrears;Integer)
        {
        }
        field(20;DateOfCompletion;Date)
        {
        }
        field(21;"Last Payment date";Date)
        {
        }
        field(22;LendersBranchCode;Text[30])
        {
        }
        field(23;LendersBranchName;Text[30])
        {
        }
        field(24;LendersRegisteredName;Text[250])
        {
        }
        field(25;Country;Text[30])
        {
        }
        field(26;Town;Text[30])
        {
        }
        field(27;"Marital Status";Text[30])
        {
        }
        field(28;Nationality;Text[30])
        {
        }
        field(29;"Original Amount";Decimal)
        {
        }
        field(30;OverdueBalance;Decimal)
        {
        }
        field(31;OverdueDate;Date)
        {
        }
        field(32;PhysicalAddress;Code[50])
        {
        }
        field(33;PostCode;Code[10])
        {
        }
        field(34;RiskClassification;Text[30])
        {
        }
        field(35;Repaymentperiod;Text[30])
        {
        }
        field(36;EntryNo;Integer)
        {
        }
        field(37;"Date Entered";DateTime)
        {
        }
        field(38;LoanNo;Code[50])
        {
        }
        field(39;"TXT ID";Code[250])
        {
        }
        field(40;REMARKS;Text[30])
        {
        }
        field(41;Api_code;Code[10])
        {
        }
        field(42;"has value";Boolean)
        {
        }
        field(43;success;Boolean)
        {
        }
    }

    keys
    {
        key(Key1;"TXT ID")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
