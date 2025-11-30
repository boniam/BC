#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532778 "HR Asset Transfer Lines"
{
    DeleteAllowed = false;
    PageType = ListPart;
    SourceTable = "HR Asset Transfer Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field("Asset No."; Rec."Asset No.")
                {
                    ApplicationArea = All;
                }
                field("Asset Bar Code"; Rec."Asset Bar Code")
                {
                    ApplicationArea = All;
                }
                field("Asset Description"; Rec."Asset Description")
                {
                    ApplicationArea = All;
                }
                field("FA Location"; Rec."FA Location")
                {
                    ApplicationArea = All;
                }
                field("Asset Serial No"; Rec."Asset Serial No")
                {
                    ApplicationArea = All;
                }
                field("Responsible Employee Code"; Rec."Responsible Employee Code")
                {
                    ApplicationArea = All;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ApplicationArea = All;
                }
                field("New Responsible Employee Code"; Rec."New Responsible Employee Code")
                {
                    ApplicationArea = All;
                }
                field("New Employee Name"; Rec."New Employee Name")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("Dimension 1 Name"; Rec."Dimension 1 Name")
                {
                    ApplicationArea = All;
                }
                field("New Global Dimension 1 Code"; Rec."New Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("New  Dimension 1 Name"; Rec."New  Dimension 1 Name")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field("Dimension 2 Name"; Rec."Dimension 2 Name")
                {
                    ApplicationArea = All;
                }
                field("New Global Dimension 2 Code"; Rec."New Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field("New  Dimension 2 Name"; Rec."New  Dimension 2 Name")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 3 Code"; Rec."Global Dimension 3 Code")
                {
                    ApplicationArea = All;
                }
                field("Dimension 3 Name"; Rec."Dimension 3 Name")
                {
                    ApplicationArea = All;
                }
                field("New Global Dimension 3 Code"; Rec."New Global Dimension 3 Code")
                {
                    ApplicationArea = All;
                }
                field("New  Dimension 3 Name"; Rec."New  Dimension 3 Name")
                {
                    ApplicationArea = All;
                }
                field("Is Asset Expected Back?"; Rec."Is Asset Expected Back?")
                {
                    ApplicationArea = All;
                }
                field("New Asset Location"; Rec."New Asset Location")
                {
                    ApplicationArea = All;
                }
                field("Reason for Transfer"; Rec."Reason for Transfer")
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

