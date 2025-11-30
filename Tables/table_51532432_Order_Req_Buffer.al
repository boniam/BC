#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532432 "Order/Req Buffer"
{

    fields
    {
        field(1;RequisitionNo;Code[20])
        {
        }
        field(2;TotalsOnOrder;Decimal)
        {
            CalcFormula = sum("Purchase Line"."Line Amount" where ("Requisition No"=field(RequisitionNo),
                                                                   "Line No."=field("Requisition Line No.")));
            FieldClass = FlowField;
        }
        field(3;TotalonReq;Decimal)
        {
            CalcFormula = sum("Purchase Line"."Line Amount" where ("Document No."=field(RequisitionNo),
                                                                   "Line No."=field("Requisition Line No.")));
            FieldClass = FlowField;
        }
        field(4;UserID;Code[20])
        {
        }
        field(5;OrderNo;Code[20])
        {
        }
        field(6;TotalsOnArchiveOrder;Decimal)
        {
            CalcFormula = sum("Purchase Line Archive"."Line Amount" where ("Requisition No"=field(RequisitionNo),
                                                                           "Line No."=field("Requisition Line No.")));
            FieldClass = FlowField;
        }
        field(7;"Requisition Line No.";Integer)
        {
        }
    }

    keys
    {
        key(Key1;RequisitionNo)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
