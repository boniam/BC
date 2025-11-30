#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532274 pageextension70000146 extends "Opportunity List"
{
    var
        Cont: Record Contact;
        SalesPurchPerson: Record "Salesperson/Purchaser";
        Campaign: Record Campaign;
        SegHeader: Record "Segment Header";


    //Unsupported feature: Code Modification on "Caption(PROCEDURE 1)".

    //procedure Caption();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    CASE TRUE OF
      BuildCaptionContact(CaptionStr,GETFILTER("Contact Company No.")),
      BuildCaptionContact(CaptionStr,GETFILTER("Contact No.")),
      BuildCaptionSalespersonPurchaser(CaptionStr,GETFILTER("Salesperson Code")),
      BuildCaptionCampaign(CaptionStr,GETFILTER("Campaign No.")),
      BuildCaptionSegmentHeader(CaptionStr,GETFILTER("Segment No.")):
        EXIT(CaptionStr)
    END;

    EXIT(Text001);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    IF Cont.GET(GETFILTER("Contact Company No.")) THEN
      CaptionStr := COPYSTR(Cont."No." + ' ' + Cont.Name,1,MAXSTRLEN(CaptionStr));
    IF Cont.GET(GETFILTER("Contact No.")) THEN
      CaptionStr := COPYSTR(CaptionStr + ' ' + Cont."No." + ' ' + Cont.Name,1,MAXSTRLEN(CaptionStr));
    IF SalesPurchPerson.GET(GETFILTER("Salesperson Code")) THEN
      CaptionStr := COPYSTR(CaptionStr + ' ' + SalesPurchPerson.Code + ' ' + SalesPurchPerson.Name,1,MAXSTRLEN(CaptionStr));
    IF Campaign.GET(GETFILTER("Campaign No.")) THEN
      CaptionStr := COPYSTR(CaptionStr + ' ' + Campaign."No." + ' ' + Campaign.Description,1,MAXSTRLEN(CaptionStr));
    IF SegHeader.GET(GETFILTER("Segment No.")) THEN
      CaptionStr := COPYSTR(CaptionStr + ' ' + SegHeader."No." + ' ' + SegHeader.Description,1,MAXSTRLEN(CaptionStr));
    IF CaptionStr = '' THEN
      CaptionStr := Text001;

    EXIT(CaptionStr);
    */
    //end;
}
