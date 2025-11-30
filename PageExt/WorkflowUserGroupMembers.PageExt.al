#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532268 pageextension70000140 extends "Workflow User Group Members"
{
    layout
    {
        addafter("Sequence No.")
        {
            field("Minimum Amount"; rec."Minimum Amount")
            {
                ApplicationArea = All;//TODO
            }
        }
    }
}
