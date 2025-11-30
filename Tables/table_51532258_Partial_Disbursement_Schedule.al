#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532258 "Partial Disbursement Schedule"
{
    DrillDownPageID = "Partial Disbursement Schedule";
    LookupPageID = "Partial Disbursement Schedule";

    fields
    {
        field(1;"Loan No.";Code[20])
        {
        }
        field(2;"Scheduled Disbursement Date";Date)
        {

            trigger OnValidate()
            begin
                if "Scheduled Disbursement Date"<Today then
                  Error(DateErr);
            end;
        }
        field(3;Amount;Decimal)
        {
            MinValue = 0;
        }
        field(4;Posted;Boolean)
        {
            Editable = false;
        }
        field(5;"Entry No";Integer)
        {
            AutoIncrement = true;
            Editable = false;
        }
        field(6;"Disbursement Destination";Option)
        {
            OptionCaption = 'Front Office,Cheque,MPesa,Bank Transfer';
            OptionMembers = "Front Office",Cheque,MPesa,"Bank Transfer";
        }
        field(7;"Suggested for Disbursement";Boolean)
        {
        }
    }

    keys
    {
        key(Key1;"Loan No.","Entry No")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        if LoanApp.Get("Loan No.") then begin
          if (LoanApp.Status=LoanApp.Status::Pending) or (LoanApp.Status=LoanApp.Status::Approved) then
            Error(Text001,LoanApp.Status);
        end;
    end;

    trigger OnInsert()
    begin
        if LoanApp.Get("Loan No.") then begin
          if (LoanApp.Status=LoanApp.Status::Pending) or (LoanApp.Status=LoanApp.Status::Approved) then
            Error(Text001,LoanApp.Status);
        end;
    end;

    trigger OnModify()
    begin
         if Posted then
          Error(PostedErr);
         if LoanApp.Get("Loan No.") then begin
          if (LoanApp.Status=LoanApp.Status::Pending) or (LoanApp.Status=LoanApp.Status::Approved) then
            Error(Text001,LoanApp.Status);
         end;
    end;

    trigger OnRename()
    begin
        if LoanApp.Get("Loan No.") then begin
          if (LoanApp.Status=LoanApp.Status::Pending) or (LoanApp.Status=LoanApp.Status::Approved) then
            Error(Text001,LoanApp.Status);
        end;
    end;

    var
        DateErr: label 'Scheduled disbursement date cannot be earlier than today';
        PostedErr: label 'You cannot modify a posted disbursement';
        Text001: label 'Loan is already %1 and cannot modify';
        LoanApp: Record Loans;
}
