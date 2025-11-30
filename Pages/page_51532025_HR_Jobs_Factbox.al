#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532025 "HR Jobs Factbox"
{
    PageType = CardPart;
    SourceTable = "HR Jobs";

    layout
    {
        area(content)
        {
            field("Job ID"; Rec."Job ID")
            {
                ApplicationArea = All;
            }
            field("Job Description"; Rec."Job Description")
            {
                ApplicationArea = All;
            }
            field("No of Posts"; Rec."No of Posts")
            {
                ApplicationArea = All;
            }
            field("Position Reporting to"; Rec."Position Reporting to")
            {
                ApplicationArea = All;
            }
            field("Occupied Positions"; Rec."Occupied Positions")
            {
                ApplicationArea = All;
            }
            field("Vacant Positions"; Rec."Vacant Positions")
            {
                ApplicationArea = All;
            }
            field(Category; Rec.Category)
            {
                ApplicationArea = All;
            }
            field(Grade; Rec.Grade)
            {
                ApplicationArea = All;
            }
            field("Employee Requisitions"; Rec."Employee Requisitions")
            {
                ApplicationArea = All;
            }
            field("Supervisor Name"; Rec."Supervisor Name")
            {
                ApplicationArea = All;
            }
            field(Status; Rec.Status)
            {
                ApplicationArea = All;
            }
            field("Responsibility Center"; Rec."Responsibility Center")
            {
                ApplicationArea = All;
            }
            field("Date Created"; Rec."Date Created")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        Rec.Validate(Rec."Vacant Positions");
    end;
}

