#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532280 "Loan Appraisal Score"
{
    PageType = List;
    SourceTable = "Loan Application Credit Score";
    SourceTableView = sorting(Priority);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Product Code"; Rec."Product Code")
                {
                    ApplicationArea = All;
                }
                field("Parameter Code"; Rec."Parameter Code")
                {
                    ApplicationArea = All;
                }
                field(Score; Rec.Score)
                {
                    ApplicationArea = All;
                }
                field("Calculated Success"; Rec."Calculated Success")
                {
                    ApplicationArea = All;
                }
                field("Calculated Failure"; Rec."Calculated Failure")
                {
                    ApplicationArea = All;
                }
                field("Requested Amount"; Rec."Requested Amount")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Qualifying Amount"; Rec."Qualifying Amount")
                {
                    ApplicationArea = All;
                }
                field(RequestTime; Rec.RequestTime)
                {
                    ApplicationArea = All;
                }
                field("General Output"; Rec."General Output")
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

