#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532056 tableextension70000026 extends "General Ledger Setup" 
{
    fields
    {
        field(50018;"Post Bank Rec";Boolean)
        {
        }
        field(50019;"Vote Transfer Nos.";Code[20])
        {
            TableRelation = "No. Series";
        }
        field(39004041;"Allow Posting From [Time]";Time)
        {
            Caption = 'Allow Posting From [Time]';
        }
        field(39004042;"Allow Posting To [Time]";Time)
        {
            Caption = 'Allow Posting To [Time]';
        }
    }
}
