#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532223 pageextension70000095 extends "Inventory Setup"
{
    layout
    {
        addafter("Internal Movement Nos.")
        {
            field("Item Jnl Template"; rec."Item Jnl Template")
            {
                ApplicationArea = All;
            }
            field("Item Jnl Batch"; rec."Item Jnl Batch")
            {
                ApplicationArea = All;
            }
        }
    }
}
