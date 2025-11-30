#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532228 "Segment/County/Dividend/Signat"
{
    ApplicationArea = All;
    PageType = List;
    SourceTable = "Segment/County/Dividend/Signat";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        ShowDetails;
                    end;
                }
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field(County; Rec.County)
                {
                    ApplicationArea = All;
                    Visible = CountyVisible;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        ShowDetails;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        ShowDetails;
    end;

    trigger OnOpenPage()
    begin
        ShowDetails;
    end;

    var
        CountyVisible: Boolean;


    procedure ShowDetails()
    begin
        if Rec.Type = Rec.Type::"Sub-County" then
            CountyVisible := true else
            CountyVisible := false;
    end;
}

