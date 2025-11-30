#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532494 "Delegate Members Applicationss"
{
    DrillDownPageID = "Delegate Members";
    LookupPageID = "Delegate Members";

    fields
    {
        field(1;"Code";Code[50])
        {
            Description = 'Lookup to Delegate groups';
            Editable = false;
        }
        field(2;"Delegate MNO.";Code[50])
        {
            Description = 'Lookup to Member table';
            TableRelation = Members."No.";

            trigger OnValidate()
            begin
                GeneralSetUp.Get();
                DelegateMemberss.Reset;
                DelegateMemberss.SetRange(DelegateMemberss."Delegate MNO.","Delegate MNO.");
                DelegateMemberss.SetRange(Retired,false);
                if DelegateMemberss.Find('-') then
                  begin
                    Error('This member is already a member of %1', DelegateMemberss.Code);
                    end;
                Validate (Position);
                if Members.Get("Delegate MNO.") then
                  begin
                    if (CalcDate(GeneralSetUp."Min.Delegate Membership Period",Members."Registration Date"))>Today then
                      Error(ErrMemb,GeneralSetUp."Min.Delegate Membership Period");
                    DelegateGroupsApplicationss.Reset;
                    DelegateGroupsApplicationss.SetRange(DelegateGroupsApplicationss.Code,Code);
                    if DelegateGroupsApplicationss.Find('-') then
                      begin
                       // IF DelegateGroupsApplicationss."Global Dimension 2 Code"<>Members."Global Dimension 2 Code" THEN
                        //  ERROR('Member No.: %1 belong to Branch: %2 and therefore cannot represent  Branch: %3',Members."No.",Members."Global Dimension 2 Code",DelegateGroupsApplicationss."Global Dimension 2 Code");
                        end;
                        "Global Dimension 2 Code":=Members."Global Dimension 2 Code";
                        Validate("Global Dimension 2 Code");
                    "Delegate Name":=Members.Name;
                    "ID No.":=Members."ID No.";
                    "Appointment Date":=Today;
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
        field(7;Address;Text[100])
        {
        }
        field(8;"Appointment Date";Date)
        {
        }
        field(9;"Expiry Date";Date)
        {
        }
        field(10;"Global Dimension 2 Code";Code[20])
        {
            Caption = 'Branch Code.';
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(2));

            trigger OnValidate()
            begin
                DimensionValue.Reset;
                DimensionValue.SetRange(Code,"Global Dimension 2 Code");
                if DimensionValue.Find('-') then
                  begin
                  "Global Dimension 2 Name":=DimensionValue.Name;
                end;
            end;
        }
        field(11;"Global Dimension 2 Name";Code[20])
        {
            Caption = 'Branch Name';
            Editable = false;
        }
        field(12;"ID No.";Code[20])
        {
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
        DelegateMembers: Record "Delegate Members Applicationss";
        ErrPosition: label 'You cannot have the same position of %1 within the same group';
        GeneralSetUp: Record "General Set-Up";
        ErrMemb: label 'This member has not met minimum membership period of %1';
        DelegateMemberss: Record "Delegate Memberss";
        DelegateGroupsApplicationss: Record "Delegate Groups Applicationss";
        DimensionValue: Record "Dimension Value";
}
