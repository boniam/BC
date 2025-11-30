#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532132 pageextension70000039 extends "General Ledger Setup"
{
    layout
    {
        addafter("Allow Posting To")
        {
            field("Allow Posting From [Time]"; rec."Allow Posting From [Time]")
            {
                ApplicationArea = All;
            }
            field("Allow Posting To [Time]"; rec."Allow Posting To [Time]")
            {
                ApplicationArea = All;
            }
        }
        addafter("Bank Account Nos.")
        {
            field("Vote Transfer Nos."; rec."Vote Transfer Nos.")
            {
                ApplicationArea = All;
            }
        }
    }
}
