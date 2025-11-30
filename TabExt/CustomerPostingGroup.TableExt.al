#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532051 tableextension70000021 extends "Customer Posting Group" 
{
    fields
    {

        //Unsupported feature: Code Modification on ""Receivables Account"(Field 2).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            CheckGLAcc("Receivables Account",FALSE,FALSE);
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            CheckGLAcc("Receivables Account",FALSE,FALSE);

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

    local procedure "**Coretec**"()
    begin
    end;

    procedure TestNoEntriesExist(CurrentFieldName: Text[100])
    var
        LedgEntry: Record "Cust. Ledger Entry";
        Text001: label 'You cannot delete the contents of the %1 field because this %2 has one or more  ledger entries posted with this code.';
    begin
        //To prevent change of field
         LedgEntry.SetCurrentkey(LedgEntry."Customer Posting Group");
        LedgEntry.SetRange("Customer Posting Group",Rec.Code);
        if LedgEntry.Find('-') then
          Error(
              Text001,
            CurrentFieldName);
    end;
}
