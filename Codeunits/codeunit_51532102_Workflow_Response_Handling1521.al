#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532102 "Workflow Response Handling1521"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Workflow Response Handling"(Codeunit 1521)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=01122017D;
        //      Time=171244T;
        //      Modified=Yes;
        //      Version List=NAVW19.00;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Workflow Response Handling"(Codeunit 1521);
        //    }
        //    CHANGES
        //    {
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          CASE ResponseFunctionName OF
        //                                            SetStatusToPendingApprovalCode:
        //                                              BEGIN
        //                                                AddResponsePredecessor(SetStatusToPendingApprovalCode,WorkflowEventHandling.RunWorkflowOnSendPurchaseDocForApprovalCode);
        //                                                AddResponsePredecessor(SetStatusToPendingApprovalCode,WorkflowEventHandling.RunWorkflowOnSendSalesDocForApprovalCode);
        //                                                AddResponsePredecessor(SetStatusToPendingApprovalCode,WorkflowEventHandling.RunWorkflowOnSendIncomingDocForApprovalCode);
        //                                                AddResponsePredecessor(
        //                                                  SetStatusToPendingApprovalCode,WorkflowEventHandling.RunWorkflowOnCustomerCreditLimitNotExceededCode);
        //                                              END;
        //                                            CreateApprovalRequestsCode:
        //                                              BEGIN
        //                                                AddResponsePredecessor(CreateApprovalRequestsCode,WorkflowEventHandling.RunWorkflowOnSendPurchaseDocForApprovalCode);
        //                                                AddResponsePredecessor(CreateApprovalRequestsCode,WorkflowEventHandling.RunWorkflowOnSendSalesDocForApprovalCode);
        //                                                AddResponsePredecessor(CreateApprovalRequestsCode,WorkflowEventHandling.RunWorkflowOnSendIncomingDocForApprovalCode);
        //                                                AddResponsePredecessor(CreateApprovalRequestsCode,WorkflowEventHandling.RunWorkflowOnSendCustomerForApprovalCode);
        //                                                AddResponsePredecessor(CreateApprovalRequestsCode,WorkflowEventHandling.RunWorkflowOnCustomerChangedCode);
        //                                                AddResponsePredecessor(CreateApprovalRequestsCode,WorkflowEventHandling.RunWorkflowOnSendVendorForApprovalCode);
        //                                                AddResponsePredecessor(CreateApprovalRequestsCode,WorkflowEventHandling.RunWorkflowOnVendorChangedCode);
        //                                                AddResponsePredecessor(CreateApprovalRequestsCode,WorkflowEventHandling.RunWorkflowOnSendItemForApprovalCode);
        //                                                AddResponsePredecessor(CreateApprovalRequestsCode,WorkflowEventHandling.RunWorkflowOnItemChangedCode);
        //                                                AddResponsePredecessor(
        //                                                  CreateApprovalRequestsCode,WorkflowEventHandling.RunWorkflowOnSendGeneralJournalLineForApprovalCode);
        //                                                AddResponsePredecessor(
        //                                                  CreateApprovalRequestsCode,WorkflowEventHandling.RunWorkflowOnSendGeneralJournalBatchForApprovalCode);
        //                                                AddResponsePredecessor(CreateApprovalRequestsCode,WorkflowEventHandling.RunWorkflowOnGeneralJournalBatchBalancedCode);
        //                                              END;
        //                                            SendApprovalRequestForApprovalCode:
        //                                              BEGIN
        //                                                AddResponsePredecessor(
        //                                                  SendApprovalRequestForApprovalCode,WorkflowEventHandling.RunWorkflowOnSendPurchaseDocForApprovalCode);
        //                                                AddResponsePredecessor(SendApprovalRequestForApprovalCode,WorkflowEventHandling.RunWorkflowOnSendSalesDocForApprovalCode);
        //                                                AddResponsePredecessor(
        //                                                  SendApprovalRequestForApprovalCode,WorkflowEventHandling.RunWorkflowOnSendIncomingDocForApprovalCode);
        //                                                AddResponsePredecessor(SendApprovalRequestForApprovalCode,WorkflowEventHandling.RunWorkflowOnSendCustomerForApprovalCode);
        //                                                AddResponsePredecessor(SendApprovalRequestForApprovalCode,WorkflowEventHandling.RunWorkflowOnCustomerChangedCode);
        //                                                AddResponsePredecessor(SendApprovalRequestForApprovalCode,WorkflowEventHandling.RunWorkflowOnSendVendorForApprovalCode);
        //                                                AddResponsePredecessor(SendApprovalRequestForApprovalCode,WorkflowEventHandling.RunWorkflowOnVendorChangedCode);
        //                                                AddResponsePredecessor(SendApprovalRequestForApprovalCode,WorkflowEventHandling.RunWorkflowOnSendItemForApprovalCode);
        //                                                AddResponsePredecessor(SendApprovalRequestForApprovalCode,WorkflowEventHandling.RunWorkflowOnItemChangedCode);
        //                                                AddResponsePredecessor(SendApprovalRequestForApprovalCode,
        //                                                  WorkflowEventHandling.RunWorkflowOnSendGeneralJournalLineForApprovalCode);
        //                                                AddResponsePredecessor(SendApprovalRequestForApprovalCode,
        //                                                  WorkflowEventHandling.RunWorkflowOnSendGeneralJournalBatchForApprovalCode);
        //                                                AddResponsePredecessor(
        //                                                  SendApprovalRequestForApprovalCode,WorkflowEventHandling.RunWorkflowOnGeneralJournalBatchBalancedCode);
        //                                                AddResponsePredecessor(SendApprovalRequestForApprovalCode,WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode);
        //                                                AddResponsePredecessor(SendApprovalRequestForApprovalCode,WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode);
        //                                              END;
        //                                            ReleaseDocumentCode:
        //                                              BEGIN
        //                                                AddResponsePredecessor(ReleaseDocumentCode,WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode);
        //                                                AddResponsePredecessor(ReleaseDocumentCode,WorkflowEventHandling.RunWorkflowOnCustomerCreditLimitNotExceededCode);
        //                                              END;
        //                                            RejectAllApprovalRequestsCode:
        //                                              AddResponsePredecessor(RejectAllApprovalRequestsCode,WorkflowEventHandling.RunWorkflowOnRejectApprovalRequestCode);
        //                                            OpenDocumentCode:
        //                                              BEGIN
        //                                                AddResponsePredecessor(OpenDocumentCode,WorkflowEventHandling.RunWorkflowOnRejectApprovalRequestCode);
        //                                                AddResponsePredecessor(OpenDocumentCode,WorkflowEventHandling.RunWorkflowOnCancelPurchaseApprovalRequestCode);
        //                                                AddResponsePredecessor(OpenDocumentCode,WorkflowEventHandling.RunWorkflowOnCancelSalesApprovalRequestCode);
        //                                                AddResponsePredecessor(OpenDocumentCode,WorkflowEventHandling.RunWorkflowOnCancelIncomingDocApprovalRequestCode);
        //                                                AddResponsePredecessor(OpenDocumentCode,WorkflowEventHandling.RunWorkflowOnCancelCustomerApprovalRequestCode);
        //                                                AddResponsePredecessor(OpenDocumentCode,WorkflowEventHandling.RunWorkflowOnCancelVendorApprovalRequestCode);
        //                                                AddResponsePredecessor(OpenDocumentCode,WorkflowEventHandling.RunWorkflowOnCancelItemApprovalRequestCode);
        //                                                AddResponsePredecessor(OpenDocumentCode,WorkflowEventHandling.RunWorkflowOnCancelGeneralJournalLineApprovalRequestCode);
        //                                                AddResponsePredecessor(OpenDocumentCode,WorkflowEventHandling.RunWorkflowOnCancelGeneralJournalBatchApprovalRequestCode);
        //                                              END;
        //                                            CancelAllApprovalRequestsCode:
        //                                              BEGIN
        //                                                AddResponsePredecessor(CancelAllApprovalRequestsCode,WorkflowEventHandling.RunWorkflowOnCancelPurchaseApprovalRequestCode);
        //                                                AddResponsePredecessor(CancelAllApprovalRequestsCode,WorkflowEventHandling.RunWorkflowOnCancelSalesApprovalRequestCode);
        //                                                AddResponsePredecessor(
        //                                                  CancelAllApprovalRequestsCode,WorkflowEventHandling.RunWorkflowOnCancelIncomingDocApprovalRequestCode);
        //                                                AddResponsePredecessor(CancelAllApprovalRequestsCode,WorkflowEventHandling.RunWorkflowOnCancelCustomerApprovalRequestCode);
        //                                                AddResponsePredecessor(CancelAllApprovalRequestsCode,WorkflowEventHandling.RunWorkflowOnCancelVendorApprovalRequestCode);
        //                                                AddResponsePredecessor(CancelAllApprovalRequestsCode,WorkflowEventHandling.RunWorkflowOnCancelItemApprovalRequestCode);
        //                                                AddResponsePredecessor(CancelAllApprovalRequestsCode,
        //                                                  WorkflowEventHandling.RunWorkflowOnCancelGeneralJournalLineApprovalRequestCode);
        //                                                AddResponsePredecessor(CancelAllApprovalRequestsCode,
        //                                                  WorkflowEventHandling.RunWorkflowOnCancelGeneralJournalBatchApprovalRequestCode);
        //                                              END;
        //                                            RevertValueForFieldCode:
        //                                              BEGIN
        //                                                AddResponsePredecessor(RevertValueForFieldCode,WorkflowEventHandling.RunWorkflowOnCustomerChangedCode);
        //                                                AddResponsePredecessor(RevertValueForFieldCode,WorkflowEventHandling.RunWorkflowOnVendorChangedCode);
        //                                                AddResponsePredecessor(RevertValueForFieldCode,WorkflowEventHandling.RunWorkflowOnItemChangedCode);
        //                                              END;
        //                                            ApplyNewValuesCode:
        //                                              AddResponsePredecessor(ApplyNewValuesCode,WorkflowEventHandling.RunWorkflowOnApproveApprovalRequestCode);
        //                                            DiscardNewValuesCode:
        //                                              AddResponsePredecessor(DiscardNewValuesCode,WorkflowEventHandling.RunWorkflowOnRejectApprovalRequestCode);
        //                                            GetMarkReadyForOCRCode:
        //                                              AddResponsePredecessor(GetMarkReadyForOCRCode,WorkflowEventHandling.RunWorkflowOnBinaryFileAttachedCode);
        //                                            CreateOverdueNotificationCode:
        //                                              AddResponsePredecessor(CreateOverdueNotificationCode,WorkflowEventHandling.RunWorkflowOnSendOverdueNotificationsCode);
        //                                            PostDocumentAsyncCode:
        //                                              AddResponsePredecessor(PostDocumentAsyncCode,WorkflowEventHandling.RunWorkflowOnAfterReleasePurchaseDocCode);
        //                                            PostDocumentCode:
        //                                              AddResponsePredecessor(PostDocumentCode,WorkflowEventHandling.RunWorkflowOnAfterReleasePurchaseDocCode);
        //                                            CreatePmtLineForPostedPurchaseDocAsyncCode:
        //                                              AddResponsePredecessor(
        //                                                CreatePmtLineForPostedPurchaseDocAsyncCode,WorkflowEventHandling.RunWorkflowOnAfterPostPurchaseDocCode);
        //                                            CreatePmtLineForPostedPurchaseDocCode:
        //                                              AddResponsePredecessor(CreatePmtLineForPostedPurchaseDocCode,WorkflowEventHandling.RunWorkflowOnAfterPostPurchaseDocCode);
        //                                            CheckGeneralJournalBatchBalanceCode:
        //                                              AddResponsePredecessor(CheckGeneralJournalBatchBalanceCode,
        //                                                WorkflowEventHandling.RunWorkflowOnSendGeneralJournalBatchForApprovalCode);
        //                                            CheckCustomerCreditLimitCode:
        //                                              AddResponsePredecessor(CheckCustomerCreditLimitCode,WorkflowEventHandling.RunWorkflowOnSendSalesDocForApprovalCode);
        //                                            CreateAndApproveApprovalRequestAutomaticallyCode:
        //                                              AddResponsePredecessor(CreateAndApproveApprovalRequestAutomaticallyCode,
        //                                                WorkflowEventHandling.RunWorkflowOnCustomerCreditLimitNotExceededCode);
        //                                            GetReceiveFromOCRCode:
        //                                              AddResponsePredecessor(GetReceiveFromOCRCode,WorkflowEventHandling.RunWorkflowOnAfterSendToOCRIncomingDocCode);
        //                                            GetReceiveFromOCRAsyncCode:
        //                                              AddResponsePredecessor(GetReceiveFromOCRAsyncCode,WorkflowEventHandling.RunWorkflowOnAfterSendToOCRIncomingDocCode);
        //                                            GetSendToOCRCode:
        //                                              AddResponsePredecessor(GetSendToOCRCode,WorkflowEventHandling.RunWorkflowOnAfterReadyForOCRIncomingDocCode);
        //                                            GetSendToOCRAsyncCode:
        //                                              AddResponsePredecessor(GetSendToOCRAsyncCode,WorkflowEventHandling.RunWorkflowOnAfterReadyForOCRIncomingDocCode);
        //                                          END;
        //                                          OnAddWorkflowResponsePredecessorsToLibrary(ResponseFunctionName);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..8
        //  
        //                                          #9..25
        //  
        //                                          #26..47
        //  
        //  
        //                                          #48..66
        //  
        //                                          #67..80
        //  
        //                                          #81..85
        //                                                AddResponsePredecessor(RevertValueForFieldCode,WorkflowEventHandling.RunWorkflowOnVendorChangedCode);
        //                                          #87..112
        //                                          END;
        //                                          OnAddWorkflowResponsePredecessorsToLibrary(ResponseFunctionName);
        //                                        END;
        //  
        //                           Target=AddResponsePredecessors(PROCEDURE 33) }
        //      { Insertion         ;Target=ReleaseDocument(PROCEDURE 5);
        //                           InsertAfter=TargetRecRef(Variable 1008);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             CustomApprovalsCodeunit@1002 : Codeunit "Custom Approvals Codeunit";
        //                             HRJobs@1015 : Record "HR Jobs";
        //                             Hrempreq@1014 : Record "HR Employee Requisitions";
        //                             HrLeave@1013 : Record "HR Leave Application";
        //                             hrtraining@1012 : Record "HR Training App Header";
        //                             hrtransport@1011 : Record "HR Transport Requisition Head";
        //                             EmpTrans@1010 : Record "HR Employee Transfer Header";
        //                             HRInternReq@1007 : Record "HR Interns Requisition";
        //                             leavePlanner@1003 : Record "HR Leave Planner Header";
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          RecRef.GETTABLE(Variant);
        //  
        //                                          CASE RecRef.NUMBER OF
        //                                          #4..13
        //                                              ReleaseSalesDocument.PerformManualRelease(Variant);
        //                                            DATABASE::"Incoming Document":
        //                                              ReleaseIncomingDocument.PerformManualRelease(Variant);
        //                                            ELSE
        //                                              ERROR(UnsupportedRecordTypeErr,RecRef.CAPTION);
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..16
        //  
        //  
        //                                            ELSE
        //                                              //ERROR(UnsupportedRecordTypeErr,RecRef.CAPTION);
        //                                              CustomApprovalsCodeunit.Release(Variant);
        //                                          END;
        //                                        END;
        //  
        //                           Target=ReleaseDocument(PROCEDURE 5) }
        //      { Insertion         ;Target=OpenDocument(PROCEDURE 6);
        //                           InsertAfter=TargetRecRef(Variable 1007);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             CustomApprovalsCodeunit@1003 : Codeunit "Custom Approvals Codeunit";
        //                             HRJobs@1015 : Record "HR Jobs";
        //                             Hrempreq@1014 : Record "HR Employee Requisitions";
        //                             HrLeave@1013 : Record "HR Leave Application";
        //                             hrtraining@1012 : Record "HR Training App Header";
        //                             hrtransport@1011 : Record "HR Transport Requisition Head";
        //                             EmpTrans@1010 : Record "HR Employee Transfer Header";
        //                             HRInternReq@1009 : Record "HR Interns Requisition";
        //                             leavePlanner@1004 : Record "HR Leave Planner Header";
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          RecRef.GETTABLE(Variant);
        //  
        //                                          CASE RecRef.NUMBER OF
        //                                          #4..13
        //                                              ReleaseSalesDocument.Reopen(Variant);
        //                                            DATABASE::"Incoming Document":
        //                                              ReleaseIncomingDocument.Reopen(Variant);
        //                                            ELSE
        //                                              ERROR(UnsupportedRecordTypeErr,RecRef.CAPTION);
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..16
        //  
        //                                            ELSE
        //                                              //ERROR(UnsupportedRecordTypeErr,RecRef.CAPTION);
        //                                              CustomApprovalsCodeunit.ReOpen(Variant); //check the custom approvals first
        //                                          END;
        //                                        END;
        //  
        //                           Target=OpenDocument(PROCEDURE 6) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          RecRef.GETTABLE(Variant);
        //  
        //                                          CASE RecRef.NUMBER OF
        //                                            DATABASE::"Sales Header":
        //                                              BEGIN
        //                                                SalesHeader := Variant;
        //                                                SalesHeader.CheckAvailableCreditLimit;
        //                                              END;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..7
        //  
        //                                              END;
        //                                          END;
        //                                        END;
        //  
        //                           Target=CheckCustomerCreditLimit(PROCEDURE 53) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IncomingDocument := Variant;
        //                                          IF NOT IncomingDocument.TryCreateDocumentWithDataExchange THEN BEGIN
        //                                            ErrorMsg := COPYSTR(GETLASTERRORTEXT,1,MAXSTRLEN(ErrorMessage.Description));
        //                                            ErrorMessage.SetContext(IncomingDocument);
        //                                            ErrorMessage.LogSimpleMessage(ErrorMessage."Message Type"::Error,ErrorMsg);
        //                                            CLEARLASTERROR;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..3
        //                                            ErrorMessage.LogSimpleMessageInContext(IncomingDocument.RECORDID,ErrorMessage."Message Type"::Error,ErrorMsg);
        //                                            CLEARLASTERROR;
        //                                          END;
        //                                        END;
        //  
        //                           Target=CreateDocFromIncomingDoc(PROCEDURE 51) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IncomingDocument := Variant;
        //                                          IF NOT IncomingDocument.TryCreateGeneralJournalLineWithDataExchange THEN BEGIN
        //                                            ErrorMsg := COPYSTR(GETLASTERRORTEXT,1,MAXSTRLEN(ErrorMessage.Description));
        //                                            ErrorMessage.SetContext(IncomingDocument);
        //                                            ErrorMessage.LogSimpleMessage(ErrorMessage."Message Type"::Error,ErrorMsg);
        //                                            CLEARLASTERROR;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..3
        //                                            ErrorMessage.LogSimpleMessageInContext(IncomingDocument.RECORDID,ErrorMessage."Message Type"::Error,ErrorMsg);
        //                                            CLEARLASTERROR;
        //                                          END;
        //                                        END;
        //  
        //                           Target=CreateJournalFromIncomingDoc(PROCEDURE 62) }
        //      { Insertion         ;InsertAfter=CheckCustomerCreditLimit(PROCEDURE 53);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE CheckLoanApprvdAmtLimit@73(Variant@1000 : Variant);
        //                             VAR
        //                               LoanApp@1003 : Record Loans;
        //                               RecRef@1001 : RecordRef;
        //                             BEGIN
        //                               RecRef.GETTABLE(Variant);
        //                               {
        //                               CASE RecRef.NUMBER OF
        //                                 DATABASE::Loans:
        //                                   BEGIN
        //                                     LoanApp := Variant;
        //  
        //  
        //                                   END;
        //                               END;
        //                               }
        //                             END;
        //  
        //                           }
        //                            }
        //      { PropertyModification;
        //                           Property=Version List;
        //                           OriginalValue=NAVW19.00.00.43402;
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
