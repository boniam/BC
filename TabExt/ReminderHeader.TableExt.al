#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532077 tableextension70000047 extends "Reminder Header" 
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
        ReminderIssue.DeleteHeader(Rec,IssuedReminderHeader);

        ReminderLine.SETRANGE("Reminder No.","No.");
        #4..13
               IssuedReminderHeader."No.")
          THEN BEGIN
            IssuedReminderHeader.SETRECFILTER;
            IssuedReminderHeader.PrintRecords(TRUE,FALSE,FALSE)
          END;
        END;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..16
            IssuedReminderHeader.PrintRecords(TRUE,FALSE)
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
        CurrencyForReminderLevel.INIT;
        ReminderLevel.SETRANGE("Reminder Terms Code","Reminder Terms Code");
        ReminderLevel.SETRANGE("No.",1,"Reminder Level");
        #4..31
            CustPostingGr.GET("Customer Posting Group");
            CustPostingGr.TESTFIELD("Additional Fee Account");
            ReminderLine.VALIDATE("No.",CustPostingGr."Additional Fee Account");
            ReminderLine.Description :=
              COPYSTR(
                CaptionManagement.GetTranslatedFieldCaption(
                  "Language Code",DATABASE::"Currency for Reminder Level",
                  CurrencyForReminderLevel.FIELDNO("Additional Fee")),1,100);
            ReminderLine.VALIDATE(Amount,AdditionalFee);
            ReminderLine."Line Type" := ReminderLine."Line Type"::"Additional Fee";
            ReminderLine.INSERT;
        #43..48
        InsertBeginTexts(Rec);
        InsertEndTexts(Rec);
        MODIFY;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..34
            ReminderLine.Description := CurrencyForReminderLevel.FIELDCAPTION("Additional Fee");
        #40..51
        */
    //end;

    //Unsupported feature: Deletion (VariableCollection) on "InsertLines(PROCEDURE 3).CaptionManagement(Variable 1003)".

}
