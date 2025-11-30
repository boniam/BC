#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532072 tableextension70000042 extends "Bank Account Statement" 
{
    fields
    {
        field(50000;"Cash Book Balance";Decimal)
        {
            Editable = false;
        }
        field(50001;"Notes Line 1";Text[250])
        {
        }
        field(50002;"Notes Line 2";Text[250])
        {
        }
        field(50003;"Notes Line 3";Text[250])
        {
        }
        field(50004;"Notes Line 4";Text[250])
        {
        }
        field(50005;"Notes Line 5";Text[250])
        {
        }
        field(50006;"Notes Line 6";Text[250])
        {
        }
    }

    //Unsupported feature: Property Deletion (Local) on "GetCurrencyCode(PROCEDURE 1)".


    //Unsupported feature: Property Deletion (Local) on "HasBankLedgerEntries(PROCEDURE 2)".

}
