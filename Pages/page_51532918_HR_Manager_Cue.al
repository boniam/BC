#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532918 "HR  Manager Cue"
{
    PageType = CardPart;
    SourceTable = "HR Officer Cue";

    layout
    {
        area(content)
        {
            cuegroup("Hr Officer Cue")
            {
                Caption = 'Hr Officer Cue';
                field("Pending Approvals"; Rec."Pending Approvals")
                {
                    ApplicationArea = All;
                }
                field("Approved Leave"; Rec."Approved Leave")
                {
                    ApplicationArea = All;
                }
                field("Approved  Trainings"; Rec."Approved  Trainings")
                {
                    ApplicationArea = All;
                }
                field("Approved Transport Requisition"; Rec."Approved Transport Requisition")
                {
                    ApplicationArea = All;
                }
                field(Active; REC.Active)
                {
                    ApplicationArea = All;
                    Caption = 'All Active Employees';
                }
                field(Female; REC.Female)
                {
                    ApplicationArea = All;
                    Caption = 'Female Employees';
                }
                field(Male; REC.Male)
                {
                    ApplicationArea = All;
                    Caption = 'Male Employees';
                }
            }
        }
    }

}

