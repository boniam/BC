#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532068 AccSchedManagement8
{

    trigger OnRun()
    begin

        //  OBJECT Modification AccSchedManagement(Codeunit 8)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=06162016D;
        //      Time=123730T;
        //      Modified=Yes;
        //      Version List=NAVW19.00;
        //    }
        //    PROPERTIES
        //    {
        //      Target=AccSchedManagement(Codeunit 8);
        //    }
        //    CHANGES
        //    {
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          ColValue := 0;
        //                                          UseDimFilter := FALSE;
        //                                          IF AccSchedName.Name <> AccSchedLine."Schedule Name" THEN
        //                                          #4..273
        //                                                      END;
        //                                                      Balance := Amount;
        //                                                    END;
        //                                                  IF CalcAddCurr THEN
        //                                                    ColValue := CalcLCYToACY(ColValue);
        //                                                END;
        //                                            END;
        //                                            IF TestBalance THEN BEGIN
        //                                          #282..287
        //                                            END;
        //                                          END;
        //                                          EXIT(ColValue);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..276
        //                                                  IF CalcAddCurr THEN BEGIN
        //                                                    IF NOT GLSetupRead THEN BEGIN
        //                                                      GLSetup.GET;
        //                                                      GLSetupRead := TRUE;
        //                                                      IF GLSetup."Additional Reporting Currency" <> '' THEN
        //                                                        AddRepCurrency.GET(GLSetup."Additional Reporting Currency");
        //                                                    END;
        //                                                    IF GLSetup."Additional Reporting Currency" <> '' THEN
        //                                                      ColValue := ROUND(ExchangeAmtAddCurrToLCY(ColValue),AddRepCurrency."Amount Rounding Precision")
        //                                                    ELSE
        //                                                      ColValue := 0;
        //                                                  END;
        //                                          #279..290
        //                                        END;
        //  
        //                           Target=CalcGLAcc(PROCEDURE 7) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH ColumnLayout2 DO BEGIN
        //                                            CalcColumnDates("Comparison Date Formula","Comparison Period Formula",FromDate,ToDate,FiscalStartDate2);
        //                                            CASE "Column Type" OF
        //                                              "Column Type"::"Net Change":
        //                                                CASE AccSchedLine2."Row Type" OF
        //                                          #6..53
        //                                                END;
        //                                            END;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          WITH ColumnLayout2 DO BEGIN
        //                                            IF (FORMAT("Comparison Date Formula") <> '0') AND (FORMAT("Comparison Date Formula") <> '') THEN BEGIN
        //                                              FromDate := CALCDATE("Comparison Date Formula",StartDate);
        //                                              IF (StartDate = CALCDATE('<-CM>',StartDate)) AND
        //                                                 (FromDate = CALCDATE('<-CM>',FromDate)) AND
        //                                                 (EndDate = CALCDATE('<CM>',EndDate))
        //                                              THEN
        //                                                ToDate := CALCDATE('<CM>',EndDate)
        //                                              ELSE
        //                                                ToDate := CALCDATE("Comparison Date Formula",EndDate);
        //                                              FiscalStartDate2 := FindFiscalYear(ToDate);
        //                                            END ELSE
        //                                              IF "Comparison Period Formula" <> '' THEN BEGIN
        //                                                AccPeriodStartEnd("Comparison Period Formula",StartDate,FromDate,ToDate);
        //                                                FiscalStartDate2 := FindFiscalYear(ToDate);
        //                                              END ELSE BEGIN
        //                                                FromDate := StartDate;
        //                                                ToDate := EndDate;
        //                                                FiscalStartDate2 := FiscalStartDate;
        //                                              END;
        //                                          #3..56
        //                                        END;
        //  
        //                           Target=SetCFAccColumnFilter(PROCEDURE 38) }
        //      { PropertyModification;
        //                           Target=EvaluateExpression(PROCEDURE 9).LeftOperand(Variable 1008);
        //                           Property=Length;
        //                           OriginalValue=250;
        //                           ModifiedValue=80 }
        //      { PropertyModification;
        //                           Target=EvaluateExpression(PROCEDURE 9).RightOperand(Variable 1009);
        //                           Property=Length;
        //                           OriginalValue=250;
        //                           ModifiedValue=80 }
        //      { PropertyDeletion  ;Target=EvaluateExpression(PROCEDURE 9);
        //                           Property=Local;
        //                           OriginalValue=Yes }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          ColValue := 0;
        //                                          IF AccSchedName.Name <> AccSchedLine."Schedule Name" THEN
        //                                            AccSchedName.GET(AccSchedLine."Schedule Name");
        //                                          #4..113
        //                                                    ColValue := CostBudgEntry.Amount;
        //                                              END;
        //                                              Balance := CostBudgEntry.Amount;
        //                                              IF CalcAddCurr THEN
        //                                                ColValue := CalcLCYToACY(ColValue);
        //                                            END;
        //  
        //                                            IF TestBalance THEN BEGIN
        //                                          #122..127
        //                                            END;
        //                                          END;
        //                                          EXIT(ColValue);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..116
        //                                          #119..130
        //                                        END;
        //  
        //                           Target=CalcCostType(PROCEDURE 25) }
        //      { Deletion          ;Target=CalcLCYToACY(PROCEDURE 46);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE CalcLCYToACY@46(ColValue@1000 : Decimal) : Decimal;
        //                             BEGIN
        //                               IF NOT GLSetupRead THEN BEGIN
        //                                 GLSetup.GET;
        //                                 GLSetupRead := TRUE;
        //                                 IF GLSetup."Additional Reporting Currency" <> '' THEN
        //                                   AddRepCurrency.GET(GLSetup."Additional Reporting Currency");
        //                               END;
        //                               IF GLSetup."Additional Reporting Currency" <> '' THEN
        //                                 EXIT(ROUND(ExchangeAmtAddCurrToLCY(ColValue),AddRepCurrency."Amount Rounding Precision"));
        //                               EXIT(0);
        //                             END;
        //  
        //                           }
        //                            }
        //      { PropertyModification;
        //                           Property=Version List;
        //                           OriginalValue=NAVW19.00.00.47042;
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
