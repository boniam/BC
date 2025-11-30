#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532792 "HR Training Bonding Cond. List"
{
    Caption = 'HR Training Bonding Conditions List';
    PageType = List;
    SourceTable = "HR Training Bonding Conditions";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Condition Type"; Rec."Condition Type")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        HRTrainingNeeds.Reset;
                        if HRTrainingNeeds.Get(Rec."Training Bonding Code") then begin
                            HRTrainingNeeds.TestField(HRTrainingNeeds."Allow Early Exit if Bonded?", true);
                        end;
                    end;
                }
                field("Condition Description"; Rec."Condition Description")
                {
                    ApplicationArea = All;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control8; Outlook)
            {
            }
            systempart(Control9; Notes)
            {
            }
        }
    }

    actions
    {
    }

    var
        HRTrainingNeeds: Record "HR Training Needs";
}

