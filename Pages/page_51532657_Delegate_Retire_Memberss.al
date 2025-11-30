#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532657 "Delegate Retire Memberss"
{
    PageType = ListPart;
    SourceTable = "Delegate Members Retirementss";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field("Job Tittle"; Rec."Job Tittle")
                {
                    ApplicationArea = All;
                }
                field("Delegate MNO."; Rec."Delegate MNO.")
                {
                    ApplicationArea = All;
                }
                field("Delegate Name"; Rec."Delegate Name")
                {
                    ApplicationArea = All;
                }
                field(Position; Rec.Position)
                {
                    ApplicationArea = All;
                }
                field(Retire; Rec.Retired)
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
            action("Retire all Members")
            {
                ApplicationArea = All;
                Image = ReturnCustomerBill;
                Promoted = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to retire all delegates?') then
                        exit;
                    Rec.Retired := true;
                    Rec.ModifyAll(Rec.Retired, true);
                end;
            }
        }
    }
}

