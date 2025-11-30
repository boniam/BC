#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532184 pageextension70000065 extends "General Journal Batches"
{
    layout
    {
        addafter("Bank Statement Import Format")
        {
     field("User Id"; rec."User Id")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {

        //Unsupported feature: Property Modification (Name) on "TestReport(Action 16)".

        modify(MarkedOnOff)
        {
            Visible = false;
        }
    }
}
