#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532912 "HR Shift Schedule Lines"
{
    PageType = ListPart;
    SourceTable = "HR Shift Schedule Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Employee No."; Rec."Employee No.")
                {
                    ApplicationArea = All;
                }
                field("Full Name"; Rec."Full Name")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field("Clock In Time"; Rec."Clock In Time")
                {
                    ApplicationArea = All;
                }
                field("Clock Out Time"; Rec."Clock Out Time")
                {
                    ApplicationArea = All;
                }
                field(Duration; Rec.Duration)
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
            group("&Line")
            {
                Caption = '&Line';
                Image = Line;
                action("Suggest Participants")
                {
                    ApplicationArea = All;
                    Caption = 'Suggest Participants';

                    trigger OnAction()
                    begin
                        HRShiftScheduleHeader.Reset;
                        HRShiftScheduleHeader.SetRange(HRShiftScheduleHeader.Code, Rec.Code);
                        if HRShiftScheduleHeader.Find('-') then begin
                            //HRShiftScheduleHeader.TESTFIELD(HRShiftScheduleHeader.Status,HRShiftScheduleHeader.Status::Approved);
                        end;



                        Rec.Reset;
                        Rec.SetFilter(Rec.Code, Rec.Code);
                        Report.Run(Report::"HR Suggest Participants OLD", true, true, Rec);
                    end;
                }
            }
        }
    }

    var
        HRShiftScheduleHeader: Record "HR Shift Schedule Header";
        HRShiftScheduleLines: Record "HR Shift Schedule Lines";
}

