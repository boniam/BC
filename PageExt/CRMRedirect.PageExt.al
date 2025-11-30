#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532279 pageextension70000151 extends "CRM Redirect" 
{

    //Unsupported feature: Property Modification (TextConstString) on "FilterRegexTok(Variable 1000)".

    //var
        //>>>> ORIGINAL VALUE:
        //FilterRegexTok : @@@={Locked};ENU=\A%1: @\*(.*)\*\z;
        //Variable type has not been exported.
        //>>>> MODIFIED VALUE:
        //FilterRegexTok : @@@={Locked};ENU=\AFilter: @\*(.*)\*\z;
        //Variable type has not been exported.


    //Unsupported feature: Code Modification on "ExtractCRMInfoFromFilters(PROCEDURE 8)".

    //procedure ExtractCRMInfoFromFilters();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        FilterText := GETFILTERS;
        RegexHelper := RegexHelper.Regex(STRSUBSTNO(FilterRegexTok,FIELDCAPTION(Filter)));
        MatchHelper := RegexHelper.Match(FilterText);
        IF NOT MatchHelper.Success THEN
          ERROR(InvalidFilterErr);
        GroupCollectionHelper := MatchHelper.Groups;
        GroupHelper := GroupCollectionHelper.Item(1);
        CRMInfo := GroupHelper.Value;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        FilterText := GETFILTERS;
        RegexHelper := RegexHelper.Regex(FilterRegexTok);
        #3..8
        */
    //end;
}
