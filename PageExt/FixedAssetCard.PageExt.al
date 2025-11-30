#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532285 pageextension70000157 extends "Fixed Asset Card"
{
    layout
    {

        //Unsupported feature: Property Insertion (Visible) on ""Main Asset/Component"(Control 22)".


        //Unsupported feature: Property Insertion (Visible) on ""Component of Main Asset"(Control 20)".


        //Unsupported feature: Property Insertion (Visible) on ""Last Date Modified"(Control 32)".

        addafter(Description)
        {
            field("Asset Type"; rec."Asset Type")
            {
                ApplicationArea = All;
            }
        }
        addafter("Serial No.")
        {
            field("Asset Tag"; rec."Asset Tag")
            {
                ApplicationArea = All;
            }
        }
        addafter("Responsible Employee")
        {
            field("Brand Name"; rec."Brand Name")
            {
                ApplicationArea = All;
            }
            field("REG No."; rec."REG No.")
            {
                ApplicationArea = All;
            }
            field("Chasis No"; rec."Chasis No")
            {
                ApplicationArea = All;
            }
            field("Engine No"; rec."Engine No")
            {
                ApplicationArea = All;
            }
        }
        addafter("Last Date Modified")
        {
            field("Unit Of Measure"; rec."Unit Of Measure")
            {
                ApplicationArea = All;
            }
            field("LPO No."; rec."LPO No.")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("Vendor Name"; rec."Vendor Name")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addfirst("Depreciation Book")
        {
            field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
            {
                ApplicationArea = All;
            }
            field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
            {
                ApplicationArea = All;
            }//TODO
        }
    }
}
