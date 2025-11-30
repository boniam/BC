#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532935 "HR Emp Transfers"
{
    PageType = List;
    SourceTable = "HR Employee Transfer Header";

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
                field("Date Requested"; Rec."Date Requested")
                {
                    ApplicationArea = All;
                }
                field("Date Approved"; Rec."Date Approved")
                {
                    ApplicationArea = All;
                }
                field("Transfer details Updated"; Rec."Transfer details Updated")
                {
                    ApplicationArea = All;
                }
                field(Details; Rec.Details)
                {
                    ApplicationArea = All;
                }
                field("Reason for Transfer"; Rec."Reason for Transfer")
                {
                    ApplicationArea = All;
                }
                field("Job ID"; Rec."Job ID")
                {
                    ApplicationArea = All;
                }
                field("Job Description"; Rec."Job Description")
                {
                    ApplicationArea = All;
                }
                field("Dimension 1 Code"; Rec."Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("Dimension 1 Description"; Rec."Dimension 1 Description")
                {
                    ApplicationArea = All;
                }
                field("Dimension 2 Code"; Rec."Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field("Dimension 2 Description"; Rec."Dimension 2 Description")
                {
                    ApplicationArea = All;
                }
                field("Dimension 3 Code"; Rec."Dimension 3 Code")
                {
                    ApplicationArea = All;
                }
                field("Dimension 3 Description"; Rec."Dimension 3 Description")
                {
                    ApplicationArea = All;
                }
                field("New Job ID"; Rec."New Job ID")
                {
                    ApplicationArea = All;
                }
                field("New Job Description"; Rec."New Job Description")
                {
                    ApplicationArea = All;
                }
                field("New Dimension 1 Code"; Rec."New Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("New Dimension 1 Description"; Rec."New Dimension 1 Description")
                {
                    ApplicationArea = All;
                }
                field("New Dimension 2 Code"; Rec."New Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field("New Dimension 2 Description"; Rec."New Dimension 2 Description")
                {
                    ApplicationArea = All;
                }
                field("New Dimension 3 Code"; Rec."New Dimension 3 Code")
                {
                    ApplicationArea = All;
                }
                field("New Dimension 3 Description"; Rec."New Dimension 3 Description")
                {
                    ApplicationArea = All;
                }
                field("New Dimension 4 Code"; Rec."New Dimension 4 Code")
                {
                    ApplicationArea = All;
                }
                field("New Dimension 4 Description"; Rec."New Dimension 4 Description")
                {
                    ApplicationArea = All;
                }
                field("Salary Grade"; Rec."Salary Grade")
                {
                    ApplicationArea = All;
                }
                field("Salary Notch"; Rec."Salary Notch")
                {
                    ApplicationArea = All;
                }
                field("New Salary Grade"; Rec."New Salary Grade")
                {
                    ApplicationArea = All;
                }
                field("New Salary Notch"; Rec."New Salary Notch")
                {
                    ApplicationArea = All;
                }
                field("Effective From"; Rec."Effective From")
                {
                    ApplicationArea = All;
                }
                field(Duration; Rec.Duration)
                {
                    ApplicationArea = All;
                }
                field("Effective To"; Rec."Effective To")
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

