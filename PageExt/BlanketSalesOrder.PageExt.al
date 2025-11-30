#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532226 pageextension70000098 extends "Blanket Sales Order" 
{
    layout
    {
        modify("External Document No.")
        {
            Visible = false;
        }
    }
    actions
    {

        //Unsupported feature: Property Insertion (RunObject) on "Comment(Action 3)".


        //Unsupported feature: Property Insertion (RunPageLink) on "Comment(Action 3)".

        modify(Comment)
        {
            Visible = false;
        }
    }
}
