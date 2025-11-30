#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532090 "HR OSInvestigation Card"
{
    DeleteAllowed = false;
    PageType = Card;
    SourceTable = "HR OSInvestigation";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Investigation No"; Rec."Investigation No")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Incident No"; Rec."Incident No")
                {
                    ApplicationArea = All;
                }
                field("Incident Description"; Rec."Incident Description")
                {
                    ApplicationArea = All;
                }
                field("Date of Incident"; Rec."Date of Incident")
                {
                    ApplicationArea = All;
                }
                field("Location Name"; Rec."Location Name")
                {
                    ApplicationArea = All;
                }
                field("Person Investigating"; Rec."Person Investigating")
                {
                    ApplicationArea = All;
                }
                field("Date of Assigning"; Rec."Date of Assigning")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Cause; Rec.Cause)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                }
                field("Resolution/Recommendation"; Rec."Resolution/Recommendation")
                {
                    ApplicationArea = All;
                    MultiLine = true;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Send For Inspection")
            {
                ApplicationArea = All;
                Caption = 'Send For Inspection';

                trigger OnAction()
                begin
                    Rec.TestField(Rec."Person Investigating");
                    if Confirm('Are you sure you want to Send for Inspection?', true, false) then begin
                        Rec.Status := Rec.Status::"Assigned Investigation";
                        Rec.Modify;
                    end;
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        /*
        Status:=Status::"Reported Investigation";
        MODIFY;
        */

    end;
}

