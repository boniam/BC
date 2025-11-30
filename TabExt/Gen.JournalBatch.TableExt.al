#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532066 tableextension70000036 extends "Gen. Journal Batch" 
{
    fields
    {
        field(50004;"FingerPrint Verified";Boolean)
        {
            Editable = false;
        }
        field(50005;SystemGeneratedGuid;Guid)
        {
        }
        field(50050;"Batch Amount";Decimal)
        {
            CalcFormula = sum("Gen. Journal Line"."Debit Amount (LCY)" where ("Journal Template Name"=field("Journal Template Name"),
                                                                              "Journal Batch Name"=field(Name)));
            FieldClass = FlowField;
        }
        field(50051;"User Id";Code[50])
        {
            TableRelation = "User Setup";
        }
    }

    procedure ClearDataExchEntries()
    var
        GenJnlLine: Record "Gen. Journal Line";
    begin
        GenJnlLine.SetRange("Journal Template Name",Rec."Journal Template Name");
        GenJnlLine.SetRange("Journal Batch Name",Rec.Name);
        if GenJnlLine.FindSet then
          repeat
            GenJnlLine.ClearDataExchangeEntries(true);
          until GenJnlLine.Next = 0;
    end;
}
