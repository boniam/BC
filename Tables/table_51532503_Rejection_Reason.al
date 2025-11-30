#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532503 "Rejection Reason"
{
    DrillDownPageID = "Rejection Reasons";
    LookupPageID = "Rejection Reasons";

    fields
    {
        field(1;"Code";Code[50])
        {
        }
        field(2;"Rejection Reason";Text[250])
        {
        }
        field(3;"Creation Date";Date)
        {
            Editable = false;
        }
        field(4;"Created By";Code[50])
        {
            Editable = false;
        }
    }

    keys
    {
        key(Key1;"Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown;"Code","Rejection Reason")
        {
        }
    }

    trigger OnInsert()
    begin
        "Created By":=UserId;
        "Creation Date":=Today;
    end;
}
