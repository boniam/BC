#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532193 "Bond Security List"
{
    AutoSplitKey = true;
    PageType = ListPart;
    SourceTable = "Bond Security";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Bond No."; Rec."Bond No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                }
                field("Security Details"; Rec."Security Details")
                {
                    ApplicationArea = All;
                }
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                }
                field(Value; Rec.Value)
                {
                    ApplicationArea = All;
                }
                field("Guarantee Value"; Rec."Guarantee Value")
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

