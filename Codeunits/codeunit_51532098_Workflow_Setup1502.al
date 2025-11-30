#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532098 "Workflow Setup1502"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Workflow Setup"(Codeunit 1502)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=01122017D;
        //      Time=170642T;
        //      Modified=Yes;
        //      Version List=NAVW19.00;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Workflow Setup"(Codeunit 1502);
        //    }
        //    CHANGES
        //    {
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          InsertApprovalsTableRelations;
        //  
        //                                          InsertIncomingDocumentWorkflowTemplate;
        //                                          #4..27
        //  
        //                                          InsertCustomerApprovalWorkflowTemplate;
        //                                          InsertCustomerCreditLimitChangeApprovalWorkflowTemplate;
        //  
        //                                          InsertGeneralJournalBatchApprovalWorkflowTemplate;
        //                                          InsertGeneralJournalLineApprovalWorkflowTemplate;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..30
        //                                          InsertLoansApprovedAmtLimitChangeApprovalWorkflowTemplate;
        //                                          #31..33
        //                                        END;
        //  
        //                           Target=InsertWorkflowTemplates(PROCEDURE 24) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          InsertTableRelation(DATABASE::"Purchase Header",0,
        //                                            DATABASE::"Approval Entry",ApprovalEntry.FIELDNO("Record ID to Approve"));
        //  
        //                                          #4..13
        //                                            DATABASE::"Approval Entry",ApprovalEntry.FIELDNO("Record ID to Approve"));
        //                                          InsertTableRelation(DATABASE::"Gen. Journal Batch",0,
        //                                            DATABASE::"Approval Entry",ApprovalEntry.FIELDNO("Record ID to Approve"));
        //  
        //                                          InsertTableRelation(
        //                                            DATABASE::"Incoming Document",IncomingDocument.FIELDNO("Entry No."),
        //                                            DATABASE::"Approval Entry",ApprovalEntry.FIELDNO("Document No."));
        //                                          InsertTableRelation(
        //                                            DATABASE::"Approval Entry",ApprovalEntry.FIELDNO("Document No."),
        //                                            DATABASE::"Incoming Document",IncomingDocument.FIELDNO("Entry No."));
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..16
        //                                          InsertTableRelation(DATABASE::Loans,0,
        //                                          DATABASE::"Approval Entry",ApprovalEntry.FIELDNO("Record ID to Approve"));
        //                                          #17..23
        //                                        END;
        //  
        //                           Target=InsertApprovalsTableRelations(PROCEDURE 50) }
        //      { Deletion          ;Target=InsertPurchaseOrderApprovalWorkflowDetails(PROCEDURE 112).PurchaseLine(Variable 1002);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             PurchaseLine@1002 : Record "Purchase Line";
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          InsertTableRelation(DATABASE::"Purchase Header",PurchaseHeader.FIELDNO("Document Type"),
        //                                            DATABASE::"Purchase Line",PurchaseLine.FIELDNO("Document Type"));
        //                                          InsertTableRelation(DATABASE::"Purchase Header",PurchaseHeader.FIELDNO("No."),
        //                                            DATABASE::"Purchase Line",PurchaseLine.FIELDNO("Document No."));
        //  
        //                                          PopulateWorkflowStepArgument(WorkflowStepArgument,
        //                                            WorkflowStepArgument."Approver Type"::Approver,WorkflowStepArgument."Approver Limit Type"::"Approver Chain",
        //                                            0,'',BlankDateFormula,TRUE);
        //                                          #9..12
        //                                            BuildPurchHeaderTypeConditions(PurchaseHeader."Document Type"::Order,PurchaseHeader.Status::"Pending Approval"),
        //                                            WorkflowEventHandling.RunWorkflowOnCancelPurchaseApprovalRequestCode,
        //                                            WorkflowStepArgument,TRUE);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #6..15
        //                                        END;
        //  
        //                           Target=InsertPurchaseOrderApprovalWorkflowDetails(PROCEDURE 112) }
        //      { Deletion          ;Target=InsertSalesOrderApprovalWorkflowDetails(PROCEDURE 99).SalesLine(Variable 1002);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             SalesLine@1002 : Record "Sales Line";
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          InsertTableRelation(DATABASE::"Sales Header",SalesHeader.FIELDNO("Document Type"),
        //                                            DATABASE::"Sales Line",SalesLine.FIELDNO("Document Type"));
        //                                          InsertTableRelation(DATABASE::"Sales Header",SalesHeader.FIELDNO("No."),
        //                                            DATABASE::"Sales Line",SalesLine.FIELDNO("Document No."));
        //  
        //                                          PopulateWorkflowStepArgument(WorkflowStepArgument,
        //                                            WorkflowStepArgument."Approver Type"::"Salesperson/Purchaser",
        //                                            WorkflowStepArgument."Approver Limit Type"::"Approver Chain",0,'',BlankDateFormula,TRUE);
        //                                          #9..12
        //                                            BuildSalesHeaderTypeConditions(SalesHeader."Document Type"::Order,SalesHeader.Status::"Pending Approval"),
        //                                            WorkflowEventHandling.RunWorkflowOnCancelSalesApprovalRequestCode,
        //                                            WorkflowStepArgument,TRUE);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #6..15
        //                                        END;
        //  
        //                           Target=InsertSalesOrderApprovalWorkflowDetails(PROCEDURE 99) }
        //      { Insertion         ;Target=InsertSalesDocWithCreditLimitApprovalWorkflowSteps(PROCEDURE 54);
        //                           InsertAfter=ShowMessageResponseID(Variable 1005);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             CheckLoanApprvdAmtResponseID@1027 : Integer;
        //                             LoanApprvdAmtExceededEventID@1024 : Integer;
        //                             LoanApprvdAmtNotExceededEventID@1022 : Integer;
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          SentForApprovalEventID := InsertEntryPointEventStep(Workflow,WorkflowEventHandling.RunWorkflowOnSendSalesDocForApprovalCode);
        //                                          InsertEventArgument(SentForApprovalEventID,DocSentForApprovalConditionString);
        //  
        //                                          #4..6
        //                                          CustomerCreditLimitExceededEventID := InsertEventStep(Workflow,
        //                                              WorkflowEventHandling.RunWorkflowOnCustomerCreditLimitExceededCode,CheckCustomerCreditLimitResponseID);
        //  
        //                                          SetStatusToPendingApprovalResponseID := InsertResponseStep(Workflow,WorkflowResponseHandling.SetStatusToPendingApprovalCode,
        //                                              CustomerCreditLimitExceededEventID);
        //                                          CreateApprovalRequestResponseID := InsertResponseStep(Workflow,WorkflowResponseHandling.CreateApprovalRequestsCode,
        //                                          #13..65
        //                                              WorkflowResponseHandling.CreateAndApproveApprovalRequestAutomaticallyCode,SetStatusToPendingApprovalResponseID2);
        //                                          InsertResponseStep(Workflow,WorkflowResponseHandling.ReleaseDocumentCode,
        //                                            CreateAndApproveApprovalRequestResponseID);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..9
        //  
        //                                          //CheckLoanApprvdAmtResponseID :=InsertResponseStep(Workflow,WorkflowResponseHandling.ch);
        //  
        //                                          #10..68
        //                                        END;
        //  
        //                           Target=InsertSalesDocWithCreditLimitApprovalWorkflowSteps(PROCEDURE 54) }
        //      { Insertion         ;Target=InsertGenJnlBatchApprovalWorkflowSteps(PROCEDURE 8);
        //                           InsertAfter=RestrictUsageResponseID(Variable 1019);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             AllowRecordUsageResponseID@1021 : Integer;
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          SentForApprovalEventID := InsertEntryPointEventStep(Workflow,RecSendForApprovalEventCode);
        //                                          InsertEventArgument(SentForApprovalEventID,ConditionString);
        //  
        //                                          #4..40
        //                                          CancelAllApprovalsResponseID := InsertResponseStep(Workflow,WorkflowResponseHandling.CancelAllApprovalRequestsCode,
        //                                              OnRequestCanceledEventID);
        //                                          InsertNotificationArgument(CancelAllApprovalsResponseID,'',WorkflowStepArgument."Link Target Page",'');
        //                                          ShowMessageResponseID := InsertResponseStep(Workflow,WorkflowResponseHandling.ShowMessageCode,CancelAllApprovalsResponseID);
        //                                          InsertMessageArgument(ShowMessageResponseID,ApprovalRequestCanceledMsg);
        //  
        //                                          OnRequestDelegatedEventID := InsertEventStep(Workflow,WorkflowEventHandling.RunWorkflowOnDelegateApprovalRequestCode,
        //                                          #48..55
        //  
        //                                          ShowMessageResponseID := InsertResponseStep(Workflow,WorkflowResponseHandling.ShowMessageCode,OnBatchIsNotBalancedEventID);
        //                                          InsertMessageArgument(ShowMessageResponseID,GeneralJournalBatchIsNotBalancedMsg);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..43
        //                                          AllowRecordUsageResponseID :=
        //                                            InsertResponseStep(Workflow,WorkflowResponseHandling.AllowRecordUsageCode,CancelAllApprovalsResponseID);
        //                                          ShowMessageResponseID := InsertResponseStep(Workflow,WorkflowResponseHandling.ShowMessageCode,AllowRecordUsageResponseID);
        //                                          #45..58
        //                                        END;
        //  
        //                           Target=InsertGenJnlBatchApprovalWorkflowSteps(PROCEDURE 8) }
        //      { Insertion         ;InsertAfter=InsertCustomerCreditLimitChangeApprovalWorkflowDetails(PROCEDURE 114);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE InsertLoansApprovedAmtLimitChangeApprovalWorkflowTemplate@123();
        //                             VAR
        //                               Workflow@1000 : Record Workflow;
        //                             BEGIN
        //                               InsertWorkflowTemplate(Workflow,LnAppdAmtChangeSentForAppTxt,
        //                                 LoanAppvdAmtChangeApprWorkflowDescTxt,LoansCategoryTxt);
        //                               InsertLoansApprovedAmtLimitChangeApprovalWorkflowDetails(Workflow);
        //                               MarkWorkflowAsTemplate(Workflow);
        //                             END;
        //  
        //                             LOCAL PROCEDURE InsertLoansApprovedAmtLimitChangeApprovalWorkflowDetails@101(VAR Workflow@1000 : Record Workflow);
        //                             VAR
        //                               Loans@1001 : Record Loans;
        //                               WorkflowRule@1002 : Record "Workflow Rule";
        //                               WorkflowStepArgument@1004 : Record "Workflow Step Argument";
        //                             BEGIN
        //  
        //                               PopulateWorkflowStepArgument(WorkflowStepArgument,
        //                                 WorkflowStepArgument."Approver Type"::"Workflow User Group",WorkflowStepArgument."Approver Limit Type"::"Direct Approver",
        //                                 0,'',BlankDateFormula,FALSE);
        //  
        //                               InsertRecChangedApprovalWorkflowSteps(Workflow,WorkflowRule.Operator::Increased,
        //                                 WorkflowEventHandling.RunWorkflowOnLoansChangedCode,
        //                                 WorkflowResponseHandling.CreateApprovalRequestsCode,
        //                                 WorkflowResponseHandling.SendApprovalRequestForApprovalCode,
        //                                 WorkflowStepArgument,DATABASE::Loans,Loans.FIELDNO("Approved Amount"),
        //                                 LnAppdAmtChangeSentForAppTxt);
        //  
        //                             END;
        //  
        //                           }
        //                            }
        //      { Insertion         ;InsertAfter=CustomerCredLmtChangeApprWorkflowDescTxt(Variable 1069);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             LoanAppvdAmtChangeApprWorkflowDescTxt@1068 : TextConst 'ENU=Loan Approved Amount Changes Approval Workflow';
        //                           }
        //                            }
        //      { Insertion         ;InsertAfter=CustCredLmtChangeSentForAppTxt(Variable 1072);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             LnAppdAmtChangeSentForAppTxt@1066 : TextConst 'ENU=The Loan Approved Amount change was sent for approval.';
        //                           }
        //                            }
        //      { Insertion         ;InsertAfter=SalesMktCategoryTxt(Variable 1073);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             LoansCategoryTxt@1089 : TextConst '@@@={Locked};ENU=Loans';
        //                           }
        //                            }
        //      { Insertion         ;InsertAfter=SalesMktCategoryDescTxt(Variable 1085);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             LoansCategoryDescTxt@1094 : TextConst 'ENU=Credit and Banking';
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
