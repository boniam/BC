#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532204 "Virtual Registration Fact Box"
{
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = CardPart;
    SourceTable = "Agency Virtual Registrations";

    layout
    {
        area(content)
        {
            field("Full Names"; Rec."Full Names")
            {
                ApplicationArea = All;
            }
            field(MyPicture; Rec.MyPicture)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }

    var
        Members: Record Members;
}

