#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532251 pageextension70000123 extends "OCR Data Correction" 
{
    layout
    {

        //Unsupported feature: Property Deletion (ShowMandatory) on ""Vendor Name"(Control 3)".

        modify("Vendor Phone No.")
        {
            Visible = false;
        }
        modify("TempOriginalIncomingDocument.""Vendor Phone No.""")
        {
            Visible = false;
        }
    }
}
