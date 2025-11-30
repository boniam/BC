#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532220 pageextension70000092 extends "Issued Finance Charge Memo" 
{
    actions
    {

        //Unsupported feature: Code Modification on ""&Print"(Action 15).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            CurrPage.SETSELECTIONFILTER(IssuedFinChrgMemoHeader);
            IssuedFinChrgMemoHeader.PrintRecords(TRUE,FALSE,FALSE);
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            CurrPage.SETSELECTIONFILTER(IssuedFinChrgMemoHeader);
            IssuedFinChrgMemoHeader.PrintRecords(TRUE,FALSE);
            */
        //end;


        //Unsupported feature: Code Modification on ""&Email"(Action 3).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            IssuedFinChrgMemoHeader := Rec;
            CurrPage.SETSELECTIONFILTER(IssuedFinChrgMemoHeader);
            IssuedFinChrgMemoHeader.PrintRecords(FALSE,TRUE,FALSE);
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            IssuedFinChrgMemoHeader := Rec;
            CurrPage.SETSELECTIONFILTER(IssuedFinChrgMemoHeader);
            IssuedFinChrgMemoHeader.PrintRecords(FALSE,TRUE);
            */
        //end;
    }
}
