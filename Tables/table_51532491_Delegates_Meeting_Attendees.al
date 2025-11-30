#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532491 "Delegates Meeting Attendees"
{

    fields
    {
        field(1;"Code";Code[20])
        {
        }
        field(2;"Delegate No.";Code[10])
        {
            TableRelation = "Delegate Memberss"."Delegate MNO." where (Retired=const(false),
                                                                       Code=field("Delegate Group"));

            trigger OnValidate()
            begin
                DelegateMemberss.Reset;
                DelegateMemberss.SetRange("Delegate MNO.","Delegate No.");
                if DelegateMemberss.Find('-') then
                  begin
                    "Delegate Name":=DelegateMemberss."Delegate Name";
                    "Delegate Position":=DelegateMemberss.Position;
                  end;
            end;
        }
        field(3;"Delegate Name";Text[100])
        {
        }
        field(4;"Delegate Email";Text[100])
        {
        }
        field(5;"Delegate Phone";Text[100])
        {
        }
        field(6;"Delegate Position";Text[100])
        {
        }
        field(7;"Delegate Group";Code[50])
        {
            TableRelation = "Delegate Groupss".Code;
        }
    }

    keys
    {
        key(Key1;"Code","Delegate No.","Delegate Group")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(Options;"Delegate No.","Delegate Name","Delegate Position")
        {
        }
    }

    var
        DelegateMemberss: Record "Delegate Memberss";
}
