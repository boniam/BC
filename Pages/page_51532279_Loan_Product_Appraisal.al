#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532279 "Loan Product Appraisal"
{
    PageType = List;
    SourceTable = "Loan Product Parameters";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Loan Product Code"; Rec."Loan Product Code")
                {
                    ApplicationArea = All;
                }
                field("Parameter Base"; Rec."Parameter Base")
                {
                    ApplicationArea = All;
                }
                field("Computation Method"; Rec."Computation Method")
                {
                    ApplicationArea = All;
                }
                field(Factor; Rec.Factor)
                {
                    ApplicationArea = All;
                }
                field("Application Priority"; Rec."Application Priority")
                {
                    ApplicationArea = All;
                }
                field(Formula; Rec.Formula)
                {
                    ApplicationArea = All;
                }
                field("Parameter Base Unit"; Rec."Parameter Base Unit")
                {
                    ApplicationArea = All;
                }
                field("Success Default Value"; Rec."Success Default Value")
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

