#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532218 pageextension70000090 extends "Issued Reminder" 
{
    Editable = false;
    layout
    {

        //Unsupported feature: Property Insertion (Visible) on "Control1905767507(Control 1905767507)".


        //Unsupported feature: Property Deletion (Editable) on "General(Control 1)".


        //Unsupported feature: Property Deletion (Editable) on "ReminderLines(Control 29)".


        //Unsupported feature: Property Deletion (Editable) on "Posting(Control 1904784501)".

    }
    actions
    {

        //Unsupported feature: Code Modification on ""&Print"(Action 15).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            CurrPage.SETSELECTIONFILTER(IssuedReminderHeader);
            IssuedReminderHeader.PrintRecords(TRUE,FALSE,FALSE);
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            CurrPage.SETSELECTIONFILTER(IssuedReminderHeader);
            IssuedReminderHeader.PrintRecords(TRUE,FALSE);
            */
        //end;


        //Unsupported feature: Code Modification on ""&Email"(Action 5).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            IssuedReminderHeader := Rec;
            CurrPage.SETSELECTIONFILTER(IssuedReminderHeader);
            IssuedReminderHeader.PrintRecords(FALSE,TRUE,FALSE);
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            IssuedReminderHeader := Rec;
            CurrPage.SETSELECTIONFILTER(IssuedReminderHeader);
            IssuedReminderHeader.PrintRecords(FALSE,TRUE);
            */
        //end;
    }
}
