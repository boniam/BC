#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532654 "Delegate Memberss"
{
    PageType = ListPart;
    SourceTable = "Delegate Memberss";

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
                field("Appointment Date"; Rec."Appointment Date")
                {
                    ApplicationArea = All;
                }
                field("Expiry Date"; Rec."Expiry Date")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 1 Name"; Rec."Global Dimension 1 Name")
                {
                    ApplicationArea = All;
                }
                field(Retired; Rec.Retired)
                {
                    ApplicationArea = All;
                }
                field("Retire Date"; Rec."Retire Date")
                {
                    ApplicationArea = All;
                }
                field("Reason for retirement"; Rec."Reason for retirement")
                {
                    ApplicationArea = All;
                }
                field("Service Period"; Rec."Service Period")
                {
                    ApplicationArea = All;
                }
                field("Retired By"; Rec."Retired By")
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

