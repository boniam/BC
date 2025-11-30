#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532091 tableextension70000061 extends "Workflow User Group Member" 
{
    fields
    {
        field(50001;"Minimum Amount";Decimal)
        {

            trigger OnValidate()
            begin
                if Rec."Minimum Amount" <> 0 then
                  EnsureOtherMemberHasZeroMinimum(Rec."Sequence No.");
            end;
        }
    }

    local procedure EnsureOtherMemberHasZeroMinimum(SeqNo: Integer)
    var
        WorkflowUserGroupMember: Record "Workflow User Group Member";
    begin
        WorkflowUserGroupMember.Reset;
        WorkflowUserGroupMember.SetRange("Workflow User Group Code",Rec."Workflow User Group Code");
        WorkflowUserGroupMember.SetFilter("Sequence No.",'<%1',SeqNo);
        WorkflowUserGroupMember.SetRange("Minimum Amount",0);
        if not WorkflowUserGroupMember.FindSet then
          Error('Specify at least one member with a 0 minimum amount for the Workflow User Group')
    end;
}
