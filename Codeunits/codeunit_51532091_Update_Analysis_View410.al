#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532091 "Update Analysis View410"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Update Analysis View"(Codeunit 410)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=01192016D;
        //      Time=142103T;
        //      Modified=Yes;
        //      Version List=NAVW18.00 FundsV1.1;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Update Analysis View"(Codeunit 410);
        //    }
        //    CHANGES
        //    {
        //      { Insertion         ;InsertAfter=DimSetIDInFilter(PROCEDURE 2);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE "***CoreTEC***"@19();
        //                             BEGIN
        //                             END;
        //  
        //                             PROCEDURE UpdateAnalysisView_Budget@1102755000(Rec@1102755000 : Record "Analysis View");
        //                             VAR
        //                               MaxNumber@1000 : Integer;
        //                             BEGIN
        //                               //Will Update Analysis View from Budgetary Control
        //                               MaxNumber := 2147483647;
        //                               IF Rec.Code <> '' THEN BEGIN
        //                                 IF CONFIRM(Text000,TRUE,Rec.TABLECAPTION,Rec.Code) THEN BEGIN
        //                                   Rec.MODIFY;
        //                                   UpdateOne(Rec,2,TRUE);
        //                               END;
        //                               END;
        //                             END;
        //  
        //                           }
        //                            }
        //      { Insertion         ;InsertAfter=LastEntryNoIsInitialized(Variable 1015);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             Text000@1000 : TextConst 'ENU=Do you want to update %1 %2?';
        //                           }
        //                            }
        //      { PropertyModification;
        //                           Property=Permissions;
        //                           OriginalValue=TableData "G/L Entry"=r,
        //                                         TableData "G/L Budget Entry"=r,
        //                                         TableData "Analysis View"=rm,
        //                                         TableData "Analysis View Filter"=r,
        //                                         TableData "Analysis View Entry"=rimd,
        //                                         TableData "Analysis View Budget Entry"=rimd;
        //                           ModifiedValue=TableData "Analysis View"=rm,
        //                                         TableData "Analysis View Filter"=r,
        //                                         TableData "Analysis View Entry"=rimd,
        //                                         TableData "Analysis View Budget Entry"=rimd }
        //      { PropertyModification;
        //                           Property=Version List;
        //                           OriginalValue=NAVW19.00.00.45834;
        //                           ModifiedValue=NAVW18.00 FundsV1.1 }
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
