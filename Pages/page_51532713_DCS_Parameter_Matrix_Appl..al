#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532713 "DCS Parameter Matrix Appl."
{
    PageType = List;
    SourceTable = "DCS Parameter Matrix Appl.";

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
                field("Parameter Code"; Rec."Parameter Code")
                {
                    ApplicationArea = All;
                }
                field("Parameter Desc"; Rec."Parameter Desc")
                {
                    ApplicationArea = All;
                }
                field("Parameter Base"; Rec."Parameter Base")
                {
                    ApplicationArea = All;
                }
                field("Parameter Base Unit"; Rec."Parameter Base Unit")
                {
                    ApplicationArea = All;
                }
                field("Computation Method"; Rec."Computation Method")
                {
                    ApplicationArea = All;
                }
                field(Formula; Rec.Formula)
                {
                    ApplicationArea = All;
                }
                field("Date Formula"; Rec."Date Formula")
                {
                    ApplicationArea = All;
                }
                field(Factor; Rec.Factor)
                {
                    ApplicationArea = All;
                }
                field("Contributes To Score As"; Rec."Contributes To Score As")
                {
                    ApplicationArea = All;
                }
                field("Application Priority"; Rec."Application Priority")
                {
                    ApplicationArea = All;
                }
                field("Success Default Value"; Rec."Success Default Value")
                {
                    ApplicationArea = All;
                }
                field("Parameter Scope"; Rec."Parameter Scope")
                {
                    ApplicationArea = All;
                }
                field("Failure Response"; Rec."Failure Response")
                {
                    ApplicationArea = All;
                }
                field("Fall Back Parameter"; Rec."Fall Back Parameter")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            group(ActionGroup23)
            {
                action("Product Charges")
                {
                    ApplicationArea = All;
                    Image = SetupPayment;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Loan Product Charge Appl.";
                }
                action("Appraisal Parameters")
                {
                    ApplicationArea = All;
                    Image = Evaluate;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "DCS Product Parameter Matrix";
                }
                action("Related Product")
                {
                    ApplicationArea = All;
                    Image = Relatives;
                    Promoted = true;
                    RunObject = Page "Related Product Appl. List";
                }
            }
        }
        area(navigation)
        {
            action("Product Application Document")
            {
                ApplicationArea = All;
                Image = Documents;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "Product Application Document";
            }
        }
    }
}

