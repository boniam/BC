#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532306 pageextension70000178 extends "BOM Cost Shares" 
{

    //Unsupported feature: Code Modification on "RefreshPage(PROCEDURE 2)".

    //procedure RefreshPage();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        Item.SETFILTER("No.",ItemFilter);
        CalcBOMTree.SetItemFilter(Item);

        CASE ShowBy OF
          ShowBy::Item:
            BEGIN
              Item.FINDSET;
              REPEAT
                HasBOM := Item.HasBOM OR (Item."Routing No." <> '')
              UNTIL HasBOM OR (Item.NEXT = 0);

              IF NOT HasBOM THEN
                ERROR(Text000);
              CalcBOMTree.GenerateTreeForItems(Item,Rec,2);
            END;
        #16..19
        END;

        CurrPage.UPDATE(FALSE);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..6
              Item.FINDFIRST;
              IF (NOT Item.HasBOM) AND (Item."Routing No." = '') THEN
        #13..22
        */
    //end;

    //Unsupported feature: Deletion (VariableCollection) on "RefreshPage(PROCEDURE 2).HasBOM(Variable 1001)".

}
