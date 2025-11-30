#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532827 "HR Employee Transfer Line"
{
    PageType = ListPart;
    SourceTable = "HR Employee Transfer Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Request No"; Rec."Request No")
                {
                    ApplicationArea = All;
                }
                field("Employee No"; Rec."Employee No")
                {
                    ApplicationArea = All;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field("Shortcut Dimension 3 Code"; Rec."Shortcut Dimension 3 Code")
                {
                    ApplicationArea = All;
                }
                field("New Global Dimension 1 Code"; Rec."New Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("New Global Dimension 2 Code"; Rec."New Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                    Caption = 'Requested New Region Code';
                }
                field("New Shortcut Dimension 3 Code"; Rec."New Shortcut Dimension 3 Code")
                {
                    ApplicationArea = All;
                }
                field("Dimension 1 Description"; Rec."Dimension 1 Description")
                {
                    ApplicationArea = All;
                }
                field("New Dimension 1 Description"; Rec."New Dimension 1 Description")
                {
                    ApplicationArea = All;
                }
                field("Dimension 2 Description"; Rec."Dimension 2 Description")
                {
                    ApplicationArea = All;
                }
                field("New Dimension 2 Description"; Rec."New Dimension 2 Description")
                {
                    ApplicationArea = All;
                }
                field("Dimension 3 Description"; Rec."Dimension 3 Description")
                {
                    ApplicationArea = All;
                }
                field("New Dimension 3 Description"; Rec."New Dimension 3 Description")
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

