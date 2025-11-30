#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532555 "Application Documents"
{
    LinksAllowed = false;
    PageType = List;
    ApplicationArea = All;
    SourceTable = "Application Documents";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                }
                field("Single Party/Multiple"; Rec."Single Party/Multiple")
                {
                    ApplicationArea = All;
                    //FieldPropertyName = FieldPropertyValue;
                }

                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Editable = true;
                    Enabled = false;
                }
                field(Provided; Rec.Provided)
                {
                    ApplicationArea = All;
                }
                field("Last Modified By"; Rec."Last Modified By")
                {
                    ApplicationArea = All;
                    Enabled = false;
                    Editable = true;
                }
                field("Last Date Modified"; Rec."Last Date Modified")
                {
                    ApplicationArea = All;
                    Enabled = false;
                    Editable = true;
                }
                field("Document Link"; Rec."Document Link")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Entry No."; Rec."Entry No.")
                {
                    Visible = false;
                }
                field("Reference No."; Rec."Reference No.")
                {
                    Visible = false;
                }
                field("Document Link ID"; Rec."Document Link ID")
                {
                    Visible = false;
                }
                field("Product ID"; Rec."Product ID")
                {
                    Visible = false;
                }
                field(RecID; Rec.RecID)
                {
                    Visible = false;
                }
            }
        }
        area(factboxes)
        {
            part("Attached Documents"; "Document Attachment Factbox")
            {
                ApplicationArea = All;
                Caption = 'Attachments';
                SubPageLink = "Table ID" = CONST(51532233),
                              "Line No." = FIELD("Entry No.");
            }
        }
    }
}

