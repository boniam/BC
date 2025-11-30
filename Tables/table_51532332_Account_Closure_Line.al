#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532332 "Account Closure Line"
{

    fields
    {
        field(1;"No.";Code[20])
        {
        }
        field(2;"Account No.";Code[20])
        {
            TableRelation = "Savings Accounts";
        }
        field(3;Name;Text[50])
        {
        }
        field(4;"Product Type";Code[20])
        {
        }
        field(5;Balance;Decimal)
        {
        }
        field(6;Close;Boolean)
        {
        }
        field(7;"Member No.";Code[20])
        {
        }
        field(8;Blocked;Option)
        {
            OptionCaption = ' ,Credit,Debit,All';
            OptionMembers = " ",Credit,Debit,All;
        }
    }

    keys
    {
        key(Key1;"No.","Account No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        Membershipclosure.Reset;
        Membershipclosure.SetRange(Membershipclosure."No.","No.");
        Membershipclosure.SetFilter(Membershipclosure.Status,'<>%1',Membershipclosure.Status::Open);
        if Membershipclosure.Find('-') then begin
          Error(Txt00000);
          end;
    end;

    var
        Membershipclosure: Record "Membership closure";
        Txt00000: label 'You cannot delete enteries when status is not open';
}
