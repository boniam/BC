#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532284 "M-SACCO Bulk SMS Lines Part"
{
    PageType = ListPart;
    SourceTable = "M-SACCO Bulk SMS Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Caption = 'Telephone No';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        /*
                     BulkSMSHeader.RESET;
                     BulkSMSHeader.SETRANGE(BulkSMSHeader.No,No);
                     IF BulkSMSHeader.FIND('-') THEN BEGIN
                     //DIMENSION
                     IF BulkSMSHeader."SMS Type"=BulkSMSHeader."SMS Type"::Dimension THEN BEGIN
                     DimensionValue.RESET;
                     DimensionValue.SETRANGE(DimensionValue."Global Dimension No.",2);
                     IF PAGE.RUNMODAL(560,DimensionValue) = ACTION::LookupOK THEN BEGIN
                     Code:=DimensionValue.Code;
                     Description:=DimensionValue.Name;
                     END;

                     END;

                     END;
                        */

                    end;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = '<0>';
                }
            }
        }
    }

    actions
    {
    }

    var
        BulkSMSHeader: Record "prEmployee Trans IMP BAL";
        DimensionValue: Record "Dimension Value";
}

