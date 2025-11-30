#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532147 pageextension70000046 extends "Posted Sales Credit Memo" 
{
    actions
    {

        //Unsupported feature: Property Modification (Name) on "Print(Action 50)".


        //Unsupported feature: Code Modification on "Print(Action 50).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            SalesCrMemoHeader := Rec;
            CurrPage.SETSELECTIONFILTER(SalesCrMemoHeader);
            SalesCrMemoHeader.PrintRecords(TRUE);
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            CurrPage.SETSELECTIONFILTER(SalesCrMemoHeader);
            SalesCrMemoHeader.PrintRecords(TRUE);
            */
        //end;
    }
}
