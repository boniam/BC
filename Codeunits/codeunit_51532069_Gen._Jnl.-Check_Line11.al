#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532069 "Gen. Jnl.-Check Line11"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Gen. Jnl.-Check Line"(Codeunit 11)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=01132017D;
        //      Time=113528T;
        //      Modified=Yes;
        //      Version List=NAVW19.00;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Gen. Jnl.-Check Line"(Codeunit 11);
        //    }
        //    CHANGES
        //    {
        //      { Insertion         ;Target=RunCheck(PROCEDURE 4);
        //                           InsertAfter=No(Variable 1003);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             Savings@1001 : Record "Savings Accounts";
        //                             Credit@1009 : Record "Credit Accounts";
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH GenJnlLine DO BEGIN
        //                                            IF EmptyLine THEN
        //                                              EXIT;
        //                                          #4..19
        //                                            IF DateNotAllowed("Posting Date") THEN
        //                                              FIELDERROR("Posting Date",Text001);
        //  
        //                                            IF "Document Date" <> 0D THEN
        //                                              IF ("Document Date" <> NORMALDATE("Document Date")) AND
        //                                                 (("Account Type" <> "Account Type"::"G/L Account") OR
        //                                          #26..32
        //                                                ["Account Type"::Customer,
        //                                                 "Account Type"::Vendor,
        //                                                 "Account Type"::"Fixed Asset",
        //                                                 "Account Type"::"IC Partner"]) AND
        //                                               ("Bal. Account Type" IN
        //                                                ["Bal. Account Type"::Customer,
        //                                                 "Bal. Account Type"::Vendor,
        //                                                 "Bal. Account Type"::"Fixed Asset",
        //                                                 "Bal. Account Type"::"IC Partner"])
        //                                            THEN
        //                                              ERROR(
        //                                                Text002,
        //                                          #45..290
        //                                              EXIT;
        //  
        //                                            IF NOT DimMgt.CheckDimIDComb("Dimension Set ID") THEN
        //                                              ThrowGenJnlLineError(GenJnlLine,Text011,DimMgt.GetDimCombErr);
        //  
        //                                            TableID[1] := DimMgt.TypeToTableID1("Account Type");
        //                                            No[1] := "Account No.";
        //                                          #298..303
        //                                            TableID[5] := DATABASE::Campaign;
        //                                            No[5] := "Campaign No.";
        //                                            IF NOT DimMgt.CheckDimValuePosting(TableID,No,"Dimension Set ID") THEN
        //                                              ThrowGenJnlLineError(GenJnlLine,Text012,DimMgt.GetDimValuePostingErr);
        //                                          END;
        //  
        //                                          IF CostAccSetup.GET THEN
        //                                            CostAccMgt.CheckValidCCAndCOInGLEntry(GenJnlLine."Dimension Set ID");
        //  
        //                                          OnAfterCheckGenJnlLine(GenJnlLine);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..22
        //                                            //Oketch
        //                                            //IF TimeNotAllowed(TIME) THEN
        //                                              //ERROR(FORMAT(TIME) +'-: '+ Text013);
        //  
        //                                          #23..35
        //                                                 "Account Type"::"IC Partner",
        //                                                 "Account Type"::Savings,
        //                                                 "Account Type"::Credit]) AND
        //                                          #37..40
        //                                                 "Bal. Account Type"::"IC Partner",
        //                                                 "Bal. Account Type"::Credit,
        //                                                 "Bal. Account Type"::Savings])
        //                                          #42..293
        //                                              ERROR(
        //                                                Text011,
        //                                                TABLECAPTION,"Journal Template Name","Journal Batch Name","Line No.",
        //                                                DimMgt.GetDimCombErr);
        //                                          #295..306
        //                                              IF "Line No." <> 0 THEN
        //                                                ERROR(
        //                                                  Text012,
        //                                                  TABLECAPTION,"Journal Template Name","Journal Batch Name","Line No.",
        //                                                  DimMgt.GetDimValuePostingErr)
        //                                              ELSE
        //                                                ERROR(DimMgt.GetDimValuePostingErr);
        //                                          #308..313
        //                                        END;
        //  
        //                           Target=RunCheck(PROCEDURE 4) }
        //      { Insertion         ;Target=DateNotAllowed(PROCEDURE 1);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             BaseCalendar@1001 : Record "Base Calendar";
        //                             CompanyInformation@1002 : Record "Company Information";
        //                             DateFiltr@1003 : Record Date;
        //                             BaseCalendarChange@1004 : Record "Base Calendar Change";
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF (AllowPostingFrom = 0D) AND (AllowPostingTo = 0D) THEN BEGIN
        //                                            IF USERID <> '' THEN
        //                                              IF UserSetup.GET(USERID) THEN BEGIN
        //                                          #4..8
        //                                              AllowPostingFrom := GLSetup."Allow Posting From";
        //                                              AllowPostingTo := GLSetup."Allow Posting To";
        //                                            END;
        //                                            IF AllowPostingTo = 0D THEN
        //                                              AllowPostingTo := 99991231D;
        //                                          END;
        //                                          EXIT((PostingDate < AllowPostingFrom) OR (PostingDate > AllowPostingTo));
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..11
        //  
        //                                            IF AllowPostingTo = 0D THEN
        //                                              AllowPostingTo := 99991231D;
        //  
        //                                          //Oketch
        //                                          CompanyInformation.GET;
        //                                          IF BaseCalendar.GET(CompanyInformation."Base Calendar Code") THEN BEGIN
        //                                           BaseCalendarChange.RESET;
        //                                           BaseCalendarChange.SETFILTER(Nonworking,'%1',TRUE);
        //                                           BaseCalendarChange.SETRANGE(Date,AllowPostingFrom,AllowPostingTo);
        //                                           IF BaseCalendarChange.FIND('-') THEN BEGIN
        //                                             IF TODAY = BaseCalendarChange.Date THEN
        //                                               ERROR(FORMAT(TODAY) +'-: '+ Text014);
        //                                           END;
        //                                          END;
        //  
        //                                          END;
        //                                          EXIT((PostingDate < AllowPostingFrom) OR (PostingDate > AllowPostingTo));
        //                                        END;
        //  
        //                           Target=DateNotAllowed(PROCEDURE 1) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH GenJnlLine DO
        //                                            IF "Document Type" <> 0 THEN BEGIN
        //                                              IsPayment := "Document Type" IN ["Document Type"::Payment,"Document Type"::"Credit Memo"];
        //                                              IF (IsPayment XOR (("Account Type" = "Account Type"::Customer) OR IsVendorPaymentToCrMemo(GenJnlLine)))
        //                                              THEN
        //                                                ErrorIfNegativeAmt(GenJnlLine)
        //                                              ELSE
        //                                                ErrorIfPositiveAmt(GenJnlLine);
        //                                            END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..3
        //                                              IF IsPayment XOR ("Account Type" = "Account Type"::Customer) THEN
        //                                          #6..9
        //                                        END;
        //  
        //                           Target=CheckGenJnlLineDocType(PROCEDURE 7) }
        //      { Deletion          ;Target=IsVendorPaymentToCrMemo(PROCEDURE 26);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE IsVendorPaymentToCrMemo@26(GenJournalLine@1002 : Record "Gen. Journal Line") : Boolean;
        //                             VAR
        //                               GenJournalTemplate@1001 : Record "Gen. Journal Template";
        //                             BEGIN
        //                               WITH GenJournalLine DO BEGIN
        //                                 IF ("Account Type" = "Account Type"::Vendor) AND
        //                                    ("Document Type" = "Document Type"::Payment) AND
        //                                    ("Applies-to Doc. Type" = "Applies-to Doc. Type"::"Credit Memo") AND
        //                                    ("Applies-to Doc. No." <> '')
        //                                 THEN BEGIN
        //                                   GenJournalTemplate.GET("Journal Template Name");
        //                                   EXIT(GenJournalTemplate.Type = GenJournalTemplate.Type::Payments);
        //                                 END;
        //                                 EXIT(FALSE);
        //                               END;
        //                             END;
        //  
        //                           }
        //                            }
        //      { Deletion          ;Target=ThrowGenJnlLineError(PROCEDURE 8);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE ThrowGenJnlLineError@8(GenJournalLine@1000 : Record "Gen. Journal Line";ErrorTemplate@1001 : Text;ErrorText@1002 : Text);
        //                             BEGIN
        //                               WITH GenJournalLine DO
        //                                 IF "Line No." <> 0 THEN
        //                                   ERROR(
        //                                     ErrorTemplate,
        //                                     TABLECAPTION,"Journal Template Name","Journal Batch Name","Line No.",
        //                                     ErrorText);
        //                               ERROR(ErrorText);
        //                             END;
        //  
        //                           }
        //                            }
        //      { Insertion         ;InsertAfter=DateNotAllowed(PROCEDURE 1);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             PROCEDURE TimeNotAllowed@9(PostingTime@1000 : Time) : Boolean;
        //                             VAR
        //                               MaxTime@1001 : Time;
        //                             BEGIN
        //                               IF (AllowPostingTimeFrom = 0T) AND (AllowPostingTimeTo = 0T) THEN BEGIN
        //                                 IF USERID <> '' THEN
        //                                   IF UserSetup.GET(USERID) THEN BEGIN
        //                                     AllowPostingTimeFrom := UserSetup."Allow Posting From [Time]";
        //                                     AllowPostingTimeTo := UserSetup."Allow Posting To [Time]";
        //                                   END;
        //                                 IF (AllowPostingTimeFrom = 0T) AND (AllowPostingTimeTo = 0T) THEN BEGIN
        //                                   GLSetup.GET;
        //                                   AllowPostingTimeFrom := GLSetup."Allow Posting From [Time]";
        //                                   AllowPostingTimeTo := GLSetup."Allow Posting To [Time]";
        //                                 END;
        //                                 IF AllowPostingTimeFrom = 0T THEN
        //                                   EVALUATE(MaxTime,'23:59:00');
        //                                   AllowPostingTimeTo := MaxTime;
        //                               END;
        //                               EXIT((PostingTime < AllowPostingTimeFrom) OR (PostingTime > AllowPostingTimeTo));
        //                             END;
        //  
        //                           }
        //                            }
        //      { Insertion         ;InsertAfter=OverrideDimErr(Variable 1022);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             Text013@1029 : TextConst 'ENU=is not within your range of allowed posting time.';
        //                             Text014@1030 : TextConst 'ENU=is not within your range of allowed posting dates';
        //                           }
        //                            }
        //      { Insertion         ;InsertAfter=PurchDocAlreadyExistsErr(Variable 1025);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             "-"@1016 : Integer;
        //                             AllowPostingTimeFrom@1028 : Time;
        //                             AllowPostingTimeTo@1027 : Time;
        //                           }
        //                            }
        //      { PropertyModification;
        //                           Property=Version List;
        //                           OriginalValue=NAVW19.00.00.46290;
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
