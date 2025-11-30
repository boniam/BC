#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532553 "Application Doc. Setup Card"
{
    PageType = Card;
    SourceTable = "Application Document Setup";

    layout
    {
        area(content)
        {
            group(Group)
            {
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control7; Notes)
            {
            }
            systempart(Control8; MyNotes)
            {
            }
            systempart(Control9; Links)
            {
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        SOControl;
    end;

    var
        SinglePartyMultiple: Boolean;


    procedure SOControl()
    begin
        case Rec."Document Type" of
            Rec."document type"::Member, Rec."document type"::Account:
                begin
                    SinglePartyMultiple := true;
                end;

            Rec."document type"::" ", Rec."document type"::Loan:
                begin
                    SinglePartyMultiple := false;
                end;
        end;
    end;
}

