#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532841 "HR BSC List Targets"
{
    ApplicationArea = All;
    CardPageID = "HR BSC Appraisal Header-App";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "HR Individual Targets Header";
    SourceTableView = where(Status = filter(Open));
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Appraisal No"; Rec."Appraisal No")
                {
                    ApplicationArea = All;
                }
                field("Appraisal Date"; Rec."Appraisal Date")
                {
                    ApplicationArea = All;
                }
                field("Employee No"; Rec."Employee No")
                {
                    ApplicationArea = All;
                }
                field("Appraisal Year"; Rec."Appraisal Year")
                {
                    ApplicationArea = All;
                }
                field("Finance Rating"; Rec."Finance Rating")
                {
                    ApplicationArea = All;
                }
                field("Customer Rating"; Rec."Customer Rating")
                {
                    ApplicationArea = All;
                }
                field("Training Rating"; Rec."Training Rating")
                {
                    ApplicationArea = All;
                }
                field("Service Rating"; Rec."Service Rating")
                {
                    ApplicationArea = All;
                }
                field("Overall Rating"; Rec."Overall Rating")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        if Rec."User ID" <> UserId then
            CurrPage.Close
    end;

    trigger OnOpenPage()
    begin
        Rec.SetFilter(Rec."User ID", UserId);
    end;
}

