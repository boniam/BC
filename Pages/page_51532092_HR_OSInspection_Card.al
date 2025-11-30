#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532092 "HR OSInspection Card"
{
    PageType = Card;
    SourceTable = "HR OSInvestigation";

    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = false;
                field("Investigation No"; Rec."Investigation No")
                {
                    ApplicationArea = All;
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
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            part(Control9; "HR OSSafety Checklist List")
            {
                SubPageLink = "Incident No" = field("Incident No");
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Return for Investigation")
            {
                ApplicationArea = All;
                Caption = 'Return for Investigation';

                trigger OnAction()
                begin
                    if Confirm('Are you sure you want to Retrun for Investigation?', true, false) then begin
                        Rec.Status := Rec.Status::"Reported Investigation";
                        Rec.Modify;
                    end;
                end;
            }
            action("Generate Training Need")
            {
                ApplicationArea = All;
                Caption = 'Generate Training Need';

                trigger OnAction()
                begin
                    if Confirm('Are you sure you want to Generate Training Need for this Measures?', true, false) then begin
                        Message('Training Need Has been created Successfully');
                    end;
                end;
            }
        }
    }
}

