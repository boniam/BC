#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532078 tableextension70000048 extends "Finance Charge Memo Header" 
{
    fields
    {

        //Unsupported feature: Property Modification (Data type) on "County(Field 9)".

    }

    //Unsupported feature: Code Modification on "OnDelete".

    //trigger OnDelete()
    //>>>> ORIGINAL CODE:
    //begin
        /*
        FinChrgMemoIssue.DeleteHeader(Rec,IssuedFinChrgMemoHdr);

        FinChrgMemoLine.SETRANGE("Finance Charge Memo No.","No.");
        #4..13
               IssuedFinChrgMemoHdr."No.")
          THEN BEGIN
            IssuedFinChrgMemoHdr.SETRECFILTER;
            IssuedFinChrgMemoHdr.PrintRecords(TRUE,FALSE,FALSE)
          END;
        END;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..16
            IssuedFinChrgMemoHdr.PrintRecords(TRUE,FALSE)
          END;
        END;
        */
    //end;


    //Unsupported feature: Code Modification on "InsertLines(PROCEDURE 3)".

    //procedure InsertLines();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        TESTFIELD("Fin. Charge Terms Code");
        FinChrgTerms.GET("Fin. Charge Terms Code");
        FinChrgMemoLine.RESET;
        #4..21
          CustPostingGr.GET("Customer Posting Group");
          CustPostingGr.TESTFIELD("Additional Fee Account");
          FinChrgMemoLine.VALIDATE("No.",CustPostingGr."Additional Fee Account");
          FinChrgMemoLine.Description :=
            COPYSTR(
              CaptionManagement.GetTranslatedFieldCaption(
                "Language Code",DATABASE::"Currency for Fin. Charge Terms",
                CurrForFinChrgTerms.FIELDNO("Additional Fee")),1,100);
          IF "Currency Code" = '' THEN
            FinChrgMemoLine.VALIDATE(Amount,FinChrgTerms."Additional Fee (LCY)")
          ELSE BEGIN
        #33..46
        InsertBeginTexts(Rec);
        InsertEndTexts(Rec);
        MODIFY;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..24
          FinChrgMemoLine.Description := CurrForFinChrgTerms.FIELDCAPTION("Additional Fee");
        #30..49
        */
    //end;

    //Unsupported feature: Deletion (VariableCollection) on "InsertLines(PROCEDURE 3).CaptionManagement(Variable 1000)".

}
