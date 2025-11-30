#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532068 tableextension70000038 extends "Bank Account Ledger Entry" 
{
    fields
    {
        field(50001;"Statement Difference";Decimal)
        {
        }
        field(50050;Remarks;Text[50])
        {
        }
        field(39004241;"Bank Type";Option)
        {
            OptionCaption = 'Normal,Cash,Fixed Deposit,SMPA,Chq Collection,Cashier,Treasury';
            OptionMembers = Normal,Cash,"Fixed Deposit",SMPA,"Chq Collection",Cashier,Treasury;
        }
    }


    //Unsupported feature: Code Insertion on "OnDelete".

    //trigger OnDelete()
    //begin
        /*
        ERROR('You are not allowed to Delete ledger entries!');
        */
    //end;


    //Unsupported feature: Code Insertion on "OnModify".

    //trigger OnModify()
    //begin
        /*
        ERROR('You are not allowed to modify ledger entries!');
        */
    //end;
}
