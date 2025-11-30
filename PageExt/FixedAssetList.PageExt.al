#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532286 pageextension70000158 extends "Fixed Asset List"
{
    layout
    {

        //Unsupported feature: Property Insertion (Visible) on ""Vendor No."(Control 23)".


        //Unsupported feature: Property Modification (Visible) on ""Maintenance Vendor No."(Control 6)".


        //Unsupported feature: Property Modification (Visible) on ""Responsible Employee"(Control 35)".


        //Unsupported feature: Property Deletion (Visible) on ""FA Class Code"(Control 25)".


        //Unsupported feature: Property Deletion (Visible) on ""FA Subclass Code"(Control 27)".

        addafter(Description)
        {
            field("Asset Type"; rec."Asset Type")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}
