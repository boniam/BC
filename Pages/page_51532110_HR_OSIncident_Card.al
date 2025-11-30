#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532110 "HR OSIncident Card"
{
    DeleteAllowed = false;
    PageType = Card;
    SourceTable = "HR OSIncident";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Incident No"; Rec."Incident No")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Incident Description"; Rec."Incident Description")
                {
                    ApplicationArea = All;
                }
                field("Type of Incident"; Rec."Type of Incident")
                {
                    ApplicationArea = All;
                }
                field("Location Name"; Rec."Location Name")
                {
                    ApplicationArea = All;
                }
                field("Date of Incident"; Rec."Date of Incident")
                {
                    ApplicationArea = All;
                }
                field(Time; Rec.Time)
                {
                    ApplicationArea = All;
                }
                field("Date Notification Received"; Rec."Date Notification Received")
                {
                    ApplicationArea = All;
                }
                field("First Witness Name"; Rec."First Witness Name")
                {
                    ApplicationArea = All;
                }
                field("First Witness Address"; Rec."First Witness Address")
                {
                    ApplicationArea = All;
                }
                field("Second Witness Name"; Rec."Second Witness Name")
                {
                    ApplicationArea = All;
                }
                field("Second Witness Address"; Rec."Second Witness Address")
                {
                    ApplicationArea = All;
                }
                field("First Aid Given"; Rec."First Aid Given")
                {
                    ApplicationArea = All;
                }
                field("Taken Home"; Rec."Taken Home")
                {
                    ApplicationArea = All;
                }
                field("Return to Work on same day"; Rec."Return to Work on same day")
                {
                    ApplicationArea = All;
                }
                field("Went Absent"; Rec."Went Absent")
                {
                    ApplicationArea = All;
                }
                field("Taken to Hospital"; Rec."Taken to Hospital")
                {
                    ApplicationArea = All;
                }
                field(Admitted; Rec.Admitted)
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            part(Control7; "HR OSInjured Person List")
            {
                SubPageLink = "Incident No" = field("Incident No");
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Approval)
            {
                ApplicationArea = All;
                Caption = 'Approval';
            }
            action("Send Approval")
            {
                ApplicationArea = All;
                Caption = 'Send Approval';
            }
            action("Cancel Approval")
            {
                ApplicationArea = All;
                Caption = 'Cancel Approval';
            }
            action("Send for Investigation")
            {
                ApplicationArea = All;
                Caption = 'Send for Investigation';
                Visible = false;

                trigger OnAction()
                begin
                    if Confirm('Are you sure you want to Send Incident for Investigation?', true, false) then begin
                        Rec.Status := Rec.Status::Investigation;
                        Rec.Modify;
                    end;
                end;
            }
        }
    }
}

