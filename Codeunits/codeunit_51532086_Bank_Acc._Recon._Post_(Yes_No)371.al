#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532086 "Bank Ac. Recon. Post (Yes/No)"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Bank Acc. Recon. Post (Yes/No)"(Codeunit 371)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=03102023D;
        //      Time=160843T;
        //      Modified=Yes;
        //      Version List=BREC2;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Bank Acc. Recon. Post (Yes/No)"(Codeunit 371);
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
        //                                            EXIT;
        //  
        //                                          ReconPost.RUN(BankAccRecon);
        //                                          Rec := BankAccRecon;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          {
        //                                          //Test if user setup
        //                                          IF UserSetup.GET(USERID) THEN BEGIN
        //                                              UserSetup.TESTFIELD("Post Bank Rec");
        //                                          END;
        //                                           //End addition
        //                                          }
        //                                          #1..7
        //                                        END;
        //  
        //                           Target=OnRun }
        //      { PropertyModification;
        //                           Property=Version List;
        //                           OriginalValue=NAVW13.00;
        //                           ModifiedValue=BREC2 }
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
