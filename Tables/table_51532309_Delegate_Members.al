#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532309 "Delegate Members"
{
    DrillDownPageID = "Delegate Members";
    LookupPageID = "Delegate Members";

    fields
    {
        field(1;"Code";Code[50])
        {
            Description = 'Lookup to Delegate groups';
            Editable = false;
            TableRelation = "Delegate Groups".Code;
        }
        field(2;"Delegate MNO.";Code[50])
        {
            Description = 'Lookup to Member table';
            TableRelation = Members."No.";

            trigger OnValidate()
            begin
                GeneralSetUp.Get();
                Validate (Position);
                if Members.Get("Delegate MNO.") then
                  begin
                    if (CalcDate(GeneralSetUp."Min.Delegate Membership Period",Members."Registration Date"))>Today then
                      Error(ErrMemb,GeneralSetUp."Min.Delegate Membership Period");
                    "Delegate Name":=Members.Name;
                    end;
            end;
        }
        field(3;"Delegate Name";Text[100])
        {
            Editable = false;
        }
        field(4;Position;Code[50])
        {
            Description = 'Lookup 39004358 filter type tittle';
            TableRelation = "Salutation Tittles".Code where (Type=const(Position));

            trigger OnValidate()
            begin
                DelegateMembers.Reset;
                DelegateMembers.SetRange(Code,Code);
                DelegateMembers.SetRange(Position,Position);
                if DelegateMembers.Find('-') then
                  begin
                    if Position<>'' then
                    Error(ErrPosition,Position);
                  end;
            end;
        }
        field(5;"Job Tittle";Code[50])
        {
            Description = '39004358';
            TableRelation = "Salutation Tittles".Code where (Type=const(Tittle));
        }
        field(6;Status;Option)
        {
            Editable = false;
            OptionCaption = 'Open,Pending,Approved';
            OptionMembers = Open,Pending,Approved;
        }
    }

    keys
    {
        key(Key1;"Code","Delegate MNO.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        Members: Record Members;
        DelegateMembers: Record "Delegate Members";
        ErrPosition: label 'You cannot have the same position of %1 within the same group';
        GeneralSetUp: Record "General Set-Up";
        ErrMemb: label 'This member has not met minimum membership period of %1';
}
