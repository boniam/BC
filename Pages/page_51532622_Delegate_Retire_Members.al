#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532622 "Delegate Retire Members"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "Delegate Members Retirement";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Job Tittle"; Rec."Job Tittle")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Delegate MNO."; Rec."Delegate MNO.")
                {
                    ApplicationArea = All;
                }
                field("Delegate Name"; Rec."Delegate Name")
                {
                    ApplicationArea = All;
                }
                field(Position; Rec.Position)
                {
                    ApplicationArea = All;
                }
                field(Retire; Rec.Retired)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }
}

