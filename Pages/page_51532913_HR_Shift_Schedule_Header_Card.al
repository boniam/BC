#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532913 "HR Shift Schedule Header Card"
{
    PageType = Document;
    SourceTable = "HR Shift Schedule Header";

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
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Shift Code"; Rec."Shift Code")
                {
                    ApplicationArea = All;
                }
                field("Assigned Employees"; Rec."Assigned Employees")
                {
                    ApplicationArea = All;
                }
            }
            part(Control6; "HR Shift Schedule Lines")
            {
                SubPageLink = Code = field(Code);
            }
        }
    }

    actions
    {
    }
}

