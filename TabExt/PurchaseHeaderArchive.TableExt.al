#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532094 tableextension70000064 extends "Purchase Header Archive" 
{
    fields
    {

        //Unsupported feature: Deletion on ""Archived By"(Field 5046).OnLookup".


        //Unsupported feature: Property Deletion (TableRelation) on ""Archived By"(Field 5046)".


        //Unsupported feature: Property Deletion (TestTableRelation) on ""Archived By"(Field 5046)".


        //Unsupported feature: Property Deletion (Editable) on ""Archived By"(Field 5046)".

        field(50000;Copied;Boolean)
        {
        }
        field(50001;"Debit Note";Boolean)
        {
        }
        field(39005531;"Order Posting Status";Option)
        {
            Editable = false;
            OptionMembers = " ",Frozen,UnFrozen;
        }
        field(39005532;"Frozen By";Code[20])
        {
            Editable = false;
        }
        field(39005533;"UnFrozen By";Code[20])
        {
            Editable = false;
        }
        field(39005536;Cancelled;Boolean)
        {
            Editable = false;
        }
        field(39005537;"Cancelled By";Code[20])
        {
        }
        field(39005538;"Cancelled Date";Date)
        {
        }
        field(39005539;DocApprovalType;Option)
        {
            OptionMembers = Purchase,Requisition,Quote;
        }
        field(39005540;"Procurement Category Code";Code[20])
        {
        }
        field(39005541;"Invoice Basis";Option)
        {
            Editable = false;
            OptionMembers = "PO Based","Direct Invoice";
        }
    }
}
