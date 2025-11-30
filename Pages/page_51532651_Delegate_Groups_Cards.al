#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532651 "Delegate Groups Cards"
{
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    SourceTable = "Delegate Groupss";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field("Delegate Group Description"; Rec."Delegate Group Description")
                {
                    ApplicationArea = All;
                }
                field("Electoral Zone"; Rec."Electoral Zone")
                {
                    ApplicationArea = All;
                }
                field("Electoral Zone Name"; Rec."Electoral Zone Name")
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
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 2 Name"; Rec."Global Dimension 2 Name")
                {
                    ApplicationArea = All;
                }
                field("Province Code"; Rec."Province Code")
                {
                    ApplicationArea = All;
                }
                field("Province Name"; Rec."Province Name")
                {
                    ApplicationArea = All;
                }
                field(County; Rec.County)
                {
                    ApplicationArea = All;
                }
                field("County Name"; Rec."County Name")
                {
                    ApplicationArea = All;
                }
                field("Sub-County"; Rec."Sub-County")
                {
                    ApplicationArea = All;
                }
                field("Sub-County Name"; Rec."Sub-County Name")
                {
                    ApplicationArea = All;
                }
                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = All;
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                }
            }
            part(Control11; "Delegate Memberss")
            {
                Editable = false;
                SubPageLink = Code = field(Code);
            }
        }
    }

    actions
    {
        area(creation)
        {
            action(Delegates)
            {
                ApplicationArea = All;
                Image = BOMLedger;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    DelegateGroupss.Reset;
                    DelegateGroupss.SetRange(Code, Rec.Code);
                    if DelegateGroupss.Find('-') then
                        Report.Run(52018550, true, true, DelegateGroupss)
                end;
            }
        }
    }

    var
        DelegateGroupss: Record "Delegate Groupss";
}

