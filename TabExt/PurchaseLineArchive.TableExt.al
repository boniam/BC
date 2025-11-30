#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532095 tableextension70000065 extends "Purchase Line Archive" 
{
    fields
    {

        //Unsupported feature: Property Modification (Data type) on ""Description 2"(Field 12)".

        field(50000;Committed;Boolean)
        {
        }
        field(50004;"Expense Code";Code[10])
        {
            TableRelation = "Expense Code";
        }
        field(50006;"Order No.";Code[20])
        {
        }
        field(39005600;"Grant No";Code[20])
        {
        }
        field(39005601;"Job Contract Entry No.";Integer)
        {
            Caption = 'Job Contract Entry No.';
            Editable = false;

            trigger OnValidate()
            var
                JobPlanningLine: Record "Staff Advanc Surrender Details";
            begin
                /*JobPlanningLine.SETCURRENTKEY("Job Contract Entry No.");
                JobPlanningLine.SETRANGE("Job Contract Entry No.","Job Contract Entry No.");
                JobPlanningLine.FINDFIRST;
                CreateDim(
                  DimMgt.TypeToTableID3(Type),"No.",
                  DATABASE::Table167,JobPlanningLine."Job No.",
                    DATABASE::"Responsibility Center","Responsibility Center");
                */

            end;
        }
        field(39005602;"Grant Task Line No";Code[20])
        {
        }
        field(39005605;"Requisition No";Code[20])
        {
            Editable = false;

            trigger OnValidate()
            begin
                //"Manual Requisition No":="Requisition No";
            end;
        }
        field(39005606;"RFQ Remarks";Text[50])
        {
        }
        field(39005607;"Requisition Line No.";Integer)
        {
        }
        field(39005608;"Qty Ordered";Decimal)
        {
        }
        field(39005609;"Qty UnOrdered";Decimal)
        {
        }
    }
}
