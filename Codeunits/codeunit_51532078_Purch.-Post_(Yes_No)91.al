#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532078 "Purch.-Post (Yes/No)91"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Purch.-Post (Yes/No)"(Codeunit 91)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=12222016D;
        //      Time=020111T;
        //      Modified=Yes;
        //      Version List=NAVW19.00;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Purch.-Post (Yes/No)"(Codeunit 91);
        //    }
        //    CHANGES
        //    {
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF NOT FIND THEN
        //                                            ERROR(NothingToPostErr);
        //  
        //                                          PurchHeader.COPY(Rec);
        //                                          Code;
        //                                          Rec := PurchHeader;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #4..6
        //                                        END;
        //  
        //                           Target=OnRun }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH PurchHeader DO
        //                                            IF NOT PreviewMode THEN BEGIN
        //                                              CASE "Document Type" OF
        //                                                "Document Type"::Order:
        //                                                  BEGIN
        //                                                    Selection := STRMENU(Text000,3);
        //                                                    IF Selection = 0 THEN
        //                                                      EXIT;
        //                                                    Receive := Selection IN [1,3];
        //                                          #10..34
        //                                              PurchPost.SetPreviewMode(TRUE);
        //                                              PurchPost.RUN(PurchHeader);
        //                                            END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..5
        //                                                    PurchSetup.GET;
        //                                                    IF PurchSetup."Allow Invoice on PO" THEN  //**Coretec
        //                                                      Selection := STRMENU(Text000,3)
        //                                                    ELSE
        //                                                      Selection := STRMENU(Text003,1);  //**Coretec
        //                                          #7..37
        //                                        END;
        //  
        //                           Target=Code(PROCEDURE 1) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          GenJnlPostPreview.Start;
        //                                          PreviewMode := TRUE;
        //                                          PurchHeader.COPY(PurchaseHeader);
        //                                          IF NOT Code THEN BEGIN
        //                                            GenJnlPostPreview.Finish;
        //                                            IF GETLASTERRORTEXT <> GenJnlPostPreview.GetPreviewModeErrMessage THEN
        //                                              ERROR(GETLASTERRORTEXT);
        //                                            GenJnlPostPreview.ShowAllEntries;
        //                                            ERROR('');
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..4
        //                                            IF GETLASTERRORTEXT <> GenJnlPostPreview.GetPreviewModeErrMessage THEN
        //                                              ERROR(GETLASTERRORTEXT);
        //                                            GenJnlPostPreview.Finish;
        //                                          #8..10
        //                                        END;
        //  
        //                           Target=Preview(PROCEDURE 2) }
        //      { Deletion          ;Target=NothingToPostErr(Variable 1007);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             NothingToPostErr@1007 : TextConst 'ENU=There is nothing to post.';
        //                           }
        //                            }
        //      { Insertion         ;InsertAfter=PreviewMode(Variable 1004);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             Text003@1007 : TextConst 'ENU=&Receive';
        //                           }
        //                            }
        //      { PropertyModification;
        //                           Property=Version List;
        //                           OriginalValue=NAVW19.00.00.46621;
        //                           ModifiedValue=NAVW19.00 }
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
