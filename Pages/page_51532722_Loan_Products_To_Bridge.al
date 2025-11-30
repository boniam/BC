#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532722 "Loan Products To Bridge"
{
    PageType = List;
    SourceTable = "Loan Products to Bridge";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Product To Bridge"; Rec."Product To Bridge")
                {
                    ApplicationArea = All;
                }
                field("Product Name"; Rec."Product Name")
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

