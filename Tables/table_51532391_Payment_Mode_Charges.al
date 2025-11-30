#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532391 "Payment Mode Charges"
{

    fields
    {
        field(1;"Payment Mode Type";Option)
        {
            OptionMembers = " ",Cash,Cheque,EFT,"Custom 2","Custom 3","Custom 4","Custom 5";
        }
        field(2;"Amount Min.";Decimal)
        {
        }
        field(3;"Amount Max.";Decimal)
        {
        }
        field(4;Charges;Decimal)
        {
        }
        field(5;"Posting Account";Code[20])
        {
            TableRelation = "G/L Account";
        }
    }

    keys
    {
        key(Key1;"Payment Mode Type")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    [BusinessEvent(false)]

    procedure UpdatePaymentVoucherCharges(PaymentVoucher: Record "Payments Header")
    begin
    end;
}
