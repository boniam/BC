#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532195 "Bond Beneficiary Companies"
{
    PageType = List;
    SourceTable = "Bond Company";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Company Code"; Rec."Company Code")
                {
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field(Address; Rec.Address)
                {
                    ApplicationArea = All;
                }
                field("Post Code"; Rec."Post Code")
                {
                    ApplicationArea = All;
                }
                field(City; Rec.City)
                {
                    ApplicationArea = All;
                }
                field("Cash Cover Required"; Rec."Cash Cover Required")
                {
                    ApplicationArea = All;
                }
                field("Max. Perf. Bond without Securi"; Rec."Max. Perf. Bond without Securi")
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

