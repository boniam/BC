#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532270 pageextension70000142 extends "Deferral Schedule" 
{
    actions
    {

        //Unsupported feature: Property Modification (Name) on "CalculateSchedule(Action 10)".

    }

    //Unsupported feature: Code Modification on "OnQueryClosePage".

    //trigger OnQueryClosePage(CloseAction: Action): Boolean
    //>>>> ORIGINAL CODE:
    //begin
        /*
        // Prevent closing of the window if the sum of the periods does not equal the Amount to Defer
        IF DeferralHeader.GET("Deferral Doc. Type",
             "Gen. Jnl. Template Name",
        #4..15
        DeferralLine.SETRANGE("Document Type","Document Type");
        DeferralLine.SETRANGE("Document No.","Document No.");
        DeferralLine.SETRANGE("Line No.","Line No.");

        RecCount := DeferralLine.COUNT;
        ExpectedCount := DeferralUtilities.CalcDeferralNoOfPeriods("Calc. Method","No. of Periods","Start Date");
        IF ExpectedCount <> RecCount THEN
          FIELDERROR("No. of Periods");

        DeferralLine.SETFILTER("Posting Date",'>%1',0D);
        IF DeferralLine.FINDFIRST THEN BEGIN
          EarliestPostingDate := DeferralLine."Posting Date";
          IF EarliestPostingDate <> DeferralHeader."Start Date" THEN
            ERROR(PostingDateErr);
        END;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..18
        #25..30
        */
    //end;
}
