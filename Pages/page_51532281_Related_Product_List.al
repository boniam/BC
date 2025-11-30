#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532281 "Related Product List"
{
    PageType = List;
    SourceTable = "Related Product";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Related Product Code"; Rec."Related Product Code")
                {
                    ApplicationArea = All;
                }
                field("Related Product Desc"; Rec."Related Product Desc")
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
            action("Related to All")
            {
                ApplicationArea = All;
                Image = Relatives;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    RelatedProduct.Reset;
                    RelatedProduct.SetRange(RelatedProduct."Product Code", Rec."Product Code");
                    if RelatedProduct.Find('-') then begin
                        repeat
                            RelatedProduct.Delete;
                        until RelatedProduct.Next = 0;
                    end;

                    ProductFactory.Reset;
                    ProductFactory.SetRange(ProductFactory."Product Class Type", ProductFactory."product class type"::Loan);
                    if ProductFactory.Find('-') then begin
                        repeat
                            RelatedProduct.Init;
                            RelatedProduct."Product Code" := Rec."Product Code";
                            RelatedProduct."Related Product Code" := ProductFactory."Product ID";
                            RelatedProduct.Validate("Related Product Code");
                            RelatedProduct.Insert;
                        until ProductFactory.Next = 0;
                    end;
                end;
            }
        }
    }

    var
        ProductFactory: Record "Product Factory";
        RelatedProduct: Record "Related Product";
}

