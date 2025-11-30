#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532589 "HR File Movement Tracker"
{
    DrillDownPageID = "Fixed Deposit Type";
    LookupPageID = "Fixed Deposit Type";

    fields
    {
        field(1;"File Number";Code[20])
        {
            TableRelation = Customer."No.";
        }
        field(2;"File Type";Option)
        {
            OptionCaption = ' ,Loans,Refunds,Withdrawals - Resignation,Dividends,Examination';
            OptionMembers = " ",Loans,Refunds,"Withdrawals - Resignation",Dividends,Examination;
        }
        field(3;"File Name";Code[50])
        {
        }
        field(4;Remarks;Text[50])
        {
        }
        field(5;Status;Option)
        {
            OptionCaption = 'Being Processed,Approved,Dispatched';
            OptionMembers = "Being Processed",Approved,Dispatched;
        }
        field(6;"Current Location";Boolean)
        {
        }
        field(7;"Date/Time In";DateTime)
        {
        }
        field(8;"Date/Time Out";DateTime)
        {
        }
        field(9;"Sent By";Code[20])
        {
        }
        field(10;"Entry No.";Integer)
        {
            AutoIncrement = true;
        }
        field(11;Description;Text[50])
        {
        }
        field(12;Station;Code[50])
        {
        }
        field(13;"Received By";Code[30])
        {
        }
    }

    keys
    {
        key(Key1;"Entry No.")
        {
        }
        key(Key2;"File Number","File Type","Entry No.","File Name")
        {
            Clustered = true;
        }
        key(Key3;"File Number","Current Location")
        {
        }
    }

    fieldgroups
    {
    }
}
