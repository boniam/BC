#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532770 "HR Succession Training Needs"
{
    PageType = ListPart;
    SourceTable = "HR Succession Training Needs";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Need Code"; Rec."Need Code")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Acquired Qualification Type"; Rec."Acquired Qualification Type")
                {
                    ApplicationArea = All;
                    Caption = 'Qualification Type to be acquired';
                    Editable = false;
                }
                field("Acquired Qualification Code"; Rec."Acquired Qualification Code")
                {
                    ApplicationArea = All;
                    Caption = 'Qualification Code to be acquired';
                    Editable = false;
                }
                field("Qualification Description"; Rec."Qualification Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }
}

