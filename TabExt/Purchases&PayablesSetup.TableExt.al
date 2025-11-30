#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532079 tableextension70000049 extends "Purchases & Payables Setup"
{
    fields
    {
        field(50001; "Requisition No"; Code[10])
        {
            Caption = 'Requisition No';
            TableRelation = "No. Series";
        }
        field(50002; "Quotation Request No"; Code[10])
        {
            TableRelation = "No. Series";
        }
        field(50003; "Stores Requisition No"; Code[10])
        {
            TableRelation = "No. Series";
        }
        field(50004; "Max. Purchase Requisition"; Decimal)
        {
        }
        field(50005; "Tender Request No"; Code[10])
        {
            Caption = 'Tender Request No';
            TableRelation = "No. Series";
        }
        field(50006; "Stores Issue No"; Code[10])
        {
            TableRelation = "No. Series";
        }
        field(50007; "Requisition Default Vendor"; Code[10])
        {
            TableRelation = Vendor."No.";

            trigger OnValidate()
            var
                Vendor: Record Vendor;
            begin
                Vendor.Reset;
                if Vendor.Get(xRec."Requisition Default Vendor") then begin
                    Vendor."Requisition Default Vendor" := false;
                    Vendor.Modify;
                end;

                Vendor.Reset;
                if Vendor.Get(Rec."Requisition Default Vendor") then begin
                    Vendor."Requisition Default Vendor" := true;
                    Vendor.Modify;
                end;
            end;
        }
        field(50008; "Use Procurement Limits"; Boolean)
        {
        }
        field(50009; "Start Order from Requisition"; Boolean)
        {
        }
        field(50010; "Item Reorder Notific Email"; Text[250])
        {
        }
        field(50011; "Allow Invoice on PO"; Boolean)
        {
        }
    }
}
