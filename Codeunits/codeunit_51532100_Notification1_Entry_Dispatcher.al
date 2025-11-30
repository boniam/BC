#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532100 "Notification1 Entry Dispatcher"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Notification Entry Dispatcher"(Codeunit 1509)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=05122016D;
        //      Time=113022T;
        //      Modified=Yes;
        //      Version List=NAVW19.00 FundsV1.1;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Notification Entry Dispatcher"(Codeunit 1509);
        //    }
        //    CHANGES
        //    {
        //      { Insertion         ;Target=SendEmail(PROCEDURE 4);
        //                           InsertAfter=OutStream(Variable 1005);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             CompanyInfo@1006 : Record "Company Information";
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          EmailItem.Init;
        //                                          EmailItem."From Name" := COMPANYNAME;
        //                                          EmailItem.Subject := NotificationMailSubjectTxt;
        //                                          EmailItem."Send to" := UserSetup."E-Mail";
        //                                          EmailItem.Body.CREATEOUTSTREAM(OutStream);
        //                                          #6..12
        //                                            END;
        //                                          END ELSE
        //                                            ERROR(smtpSetupErr);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          EmailItem.Init;
        //                                          EmailItem."From Name" := COMPANYNAME;
        //                                          CompanyInfo.GET;
        //                                          EmailItem."From Address" := CompanyInfo."E-Mail"; // **changes
        //                                          #3..15
        //                                        END;
        //  
        //                           Target=SendEmail(PROCEDURE 4) }
        //      { PropertyModification;
        //                           Property=Version List;
        //                           OriginalValue=NAVW19.00;
        //                           ModifiedValue=NAVW19.00 FundsV1.1 }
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
