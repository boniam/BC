#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532591 "Agent Sent Sms Messages"
{
    ApplicationArea = All;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Agent Sent Sms";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No"; Rec."Entry No")
                {
                    ApplicationArea = All;
                }
                field("Agent Code"; Rec."Agent Code")
                {
                    ApplicationArea = All;
                }
                field("Agent Name"; AgentApplications."Name of the Proposed Agent")
                {
                    ApplicationArea = All;
                }
                field("Document No"; Rec."Document No")
                {
                    ApplicationArea = All;
                }
                field("Phone Number"; Rec."ID Number")
                {
                    ApplicationArea = All;
                }
                field(DateTime; Rec.DateTime)
                {
                    ApplicationArea = All;
                }
                field("Text Message"; Rec."Text Message")
                {
                    ApplicationArea = All;
                }
                field("Source Transaction"; Rec."Source Transaction")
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
        if AgentApplications.Get(Rec."Agent Code") then;
    end;

    var
        AgentApplications: Record "Agent Applications Two";
}

