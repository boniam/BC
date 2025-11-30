#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532052 tableextension70000022 extends "Vendor Posting Group" 
{
    fields
    {

        //Unsupported feature: Code Modification on ""Payables Account"(Field 2).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            CheckGLAcc("Payables Account",FALSE,FALSE);
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            CheckGLAcc("Payables Account",FALSE,FALSE);

            //Prevent deletion once entries exist
             TestNoEntriesExist(FIELDCAPTION(Code));
            */
        //end;
    }


    //Unsupported feature: Code Insertion on "OnDelete".

    //trigger OnDelete()
    //begin
        /*

        //Prevent deletion once entries exist
        TestNoEntriesExist(FIELDCAPTION(Code));
        */
    //end;

    local procedure "**coretec**"()
    begin
    end;

    procedure TestNoEntriesExist(CurrentFieldName: Text[100])
    var
        LedgEntry: Record "Vendor Ledger Entry";
        Text001: label 'You cannot delete the contents of the %1 field because this %2 has one or more  ledger entries posted with this code.';
    begin
         //To prevent change of field
          LedgEntry.SetCurrentkey(LedgEntry."Vendor Posting Group");
        LedgEntry.SetRange("Vendor Posting Group",Rec.Code);
        if LedgEntry.Find('-') then
          Error(
              Text001,
            CurrentFieldName);
    end;
}
