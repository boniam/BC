#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532087 "Bank Acc. Recon. Post+Print372"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Bank Acc. Recon. Post+Print"(Codeunit 372)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=04192016D;
        //      Time=123753T;
        //      Modified=Yes;
        //      Version List=NAVW13.00BankRecCoreTEC;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Bank Acc. Recon. Post+Print"(Codeunit 372);
        //    }
        //    CHANGES
        //    {
        //      { Insertion         ;Target=OnRun;
        //                           ChangedElements=VariableCollection
        //                           {
        //                             UserSetup@1000 : Record "User Setup";
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          BankAccRecon.COPY(Rec);
        //  
        //                                          IF NOT CONFIRM(Text000,FALSE) THEN
        //                                          #4..8
        //  
        //                                          IF BankAccStmt.GET("Bank Account No.","Statement No.") THEN
        //                                            DocPrint.PrintBankAccStmt(BankAccStmt);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          //Test if user setup
        //                                          IF UserSetup.GET(USERID) THEN BEGIN
        //                                              UserSetup.TESTFIELD("Post Bank Rec");
        //                                          END;
        //                                          // End addition
        //  
        //                                          #1..11
        //                                        END;
        //  
        //                           Target=OnRun }
        //      { PropertyModification;
        //                           Property=Version List;
        //                           OriginalValue=NAVW13.00;
        //                           ModifiedValue=NAVW13.00BankRecCoreTEC }
        //    }
        //    CODE
        //    {
        //  
        //      BEGIN
        //      END.
        //    }
        //  }
        //  
        //  

    end;
}
