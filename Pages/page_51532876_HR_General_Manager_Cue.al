#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
page 51532876 "HR General Manager Cue"
{
    Caption = 'HR General Manager Cue';
    PageType = CardPart;
    SourceTable = "HR Manager Cue";

    layout
    {
        area(content)
        {
            cuegroup("Employee Cues")
            {
                Caption = 'Employee Cues';
                field("Pending Approvals"; Rec."Pending Approvals")
                {
                    ApplicationArea = All;
                }
                field("Approved Job Posistions"; Rec."Approved Job Posistions")
                {
                    ApplicationArea = All;
                }
                field("Requisitions Pending Approval"; Rec."Requisitions Pending Approval")
                {
                    ApplicationArea = All;
                }
                field(Active; REC.Active)
                {
                    ApplicationArea = All;
                    Caption = 'All Active Employees';
                    Image = Stack;
                }
            }
            cuegroup(Control17)
            {
                field(Female; REC.Female)
                {
                    ApplicationArea = All;
                    Caption = 'Female Employees';
                    Image = Stack;
                }
                field(Male; REC.Male)
                {
                    ApplicationArea = All;
                    Caption = 'Male Employees';
                    Image = Stack;
                }
                field("Contracts Due"; Rec."Contracts Due")
                {
                    ApplicationArea = All;
                }
                field("Probation Due"; Rec."Probation Due")
                {
                    ApplicationArea = All;
                }
            }
            cuegroup(Control18)
            {
                field("Upcoming Birthdays"; Rec."Upcoming Birthdays")
                {
                    ApplicationArea = All;
                }
                field("Leave Resume Due"; Rec."Leave Resume Due")
                {
                    ApplicationArea = All;
                }
                field("Upcoming Leave"; Rec."Upcoming Leave")
                {
                    ApplicationArea = All;
                }
                field("Upcoming Company Activities"; Rec."Upcoming Company Activities")
                {
                    ApplicationArea = All;
                }
            }
            cuegroup(Control19)
            {
                field("Upcoming Staff Separation"; Rec."Upcoming Staff Separation")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    //     actions
    //     {
    // Page ""HR ;
    //     ""
}


