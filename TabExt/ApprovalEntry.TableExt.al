#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532087 tableextension70000057 extends "Approval Entry" 
{
    fields
    {
        modify("Document Type")
        {
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order,Leave App';

            //Unsupported feature: Property Modification (OptionString) on ""Document Type"(Field 2)".

        }
        modify("Limit Type")
        {
            OptionCaption = 'Approval Limits,Credit Limits,Request Limits,No Limits,Loan Interest Rate';

            //Unsupported feature: Property Modification (OptionString) on ""Limit Type"(Field 19)".

        }
    }
    keys
    {

        //Unsupported feature: Deletion (KeyCollection) on ""Table ID","Record ID to Approve",Status,"Workflow Step Instance ID","Sequence No."(Key)".

    }
}
