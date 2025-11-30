#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532082 tableextension70000052 extends "VAT Posting Setup" 
{
    fields
    {
        field(50001;"Post To Expense Account";Boolean)
        {

            trigger OnValidate()
            begin
                Rec.TestField(Rec."VAT Calculation Type",Rec."vat calculation type"::"Normal VAT");
            end;
        }
    }
}
