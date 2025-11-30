#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532797 "HR Medical Schemes List"
{
    ApplicationArea = All;
    CardPageID = "HR Medical Claims Card";
    DeleteAllowed = false;
    PageType = List;
    SourceTable = "HR Medical Schemes";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Scheme No"; Rec."Scheme No")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Medical Insurer"; Rec."Medical Insurer")
                {
                    ApplicationArea = All;
                }
                field("Scheme Name"; Rec."Scheme Name")
                {
                    ApplicationArea = All;
                }
                field("In-patient limit"; Rec."In-patient limit")
                {
                    ApplicationArea = All;
                }
                field("Out-patient limit"; Rec."Out-patient limit")
                {
                    ApplicationArea = All;
                }
                field("Area Covered"; Rec."Area Covered")
                {
                    ApplicationArea = All;
                }
                field("Dependants Included"; Rec."Dependants Included")
                {
                    ApplicationArea = All;
                }
                field(Comments; Rec.Comments)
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

