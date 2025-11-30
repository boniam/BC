#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532596 "Change Agent Password"
{
    DeleteAllowed = true;
    Editable = true;
    InsertAllowed = true;
    PageType = Card;
    SourceTable = "Agent Applications Two";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Agent Code"; Rec."Agent Code")
                {
                    ApplicationArea = All;
                }
                field(Name; REC.Name)
                {
                    ApplicationArea = All;
                }
                field("Mobile No"; Rec."Mobile No")
                {
                    ApplicationArea = All;
                }
                field("Date Entered"; Rec."Date Entered")
                {
                    ApplicationArea = All;
                }
                field("Time Entered"; Rec."Time Entered")
                {
                    ApplicationArea = All;
                }
                field("Entered By"; Rec."Entered By")
                {
                    ApplicationArea = All;
                }
                field("Document Serial No"; Rec."Document Serial No")
                {
                    ApplicationArea = All;
                }
                field("Customer ID No"; Rec."Customer ID No")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Agent)
            {
                Caption = 'Agent';
                action("Reset Password")
                {
                    ApplicationArea = All;
                    Caption = 'Reset Password';
                    Image = Approval;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                    begin
                        Rec.TestField("Agent Code");
                        Rec.TestField("Document Serial No");
                        Rec.TestField("Mobile No");

                        if Confirm('Are you sure you would like to reset this agents password?') = true then begin
                            REC."Date Approved" := Today;
                            REC."Time Approved" := Time;
                            REC.Status := REC.Status::Approved;
                            Rec.Modify;
                            if (Agent.Get(REC."Agent Code")) then begin
                                Agent."Sent To Server" := Agent."sent to server"::No;
                                Agent.Modify;
                            end;
                            Message('Pin has been reset, The agent will receive a message with the new pin.')
                        end;
                    end;
                }
            }
        }
    }

    var
        Agent: Record "Agent Applications Two";
}

