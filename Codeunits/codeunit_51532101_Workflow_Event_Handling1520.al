#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532101 "Workflow Event Handling1520"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Workflow Event Handling"(Codeunit 1520)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=10212025D;
        //      Time=155251T;
        //      Modified=Yes;
        //      Version List=NAVW19.00;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Workflow Event Handling"(Codeunit 1520);
        //    }
        //    CHANGES
        //    {
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          AddEventToLibrary(
        //                                            RunWorkflowOnAfterInsertIncomingDocumentCode,DATABASE::"Incoming Document",IncDocCreatedEventDescTxt,0,FALSE);
        //                                          AddEventToLibrary(
        //                                          #4..90
        //                                          AddEventToLibrary(RunWorkflowOnCustomerChangedCode,DATABASE::Customer,CustChangedTxt,0,TRUE);
        //                                          AddEventToLibrary(RunWorkflowOnVendorChangedCode,DATABASE::Vendor,VendChangedTxt,0,TRUE);
        //                                          AddEventToLibrary(RunWorkflowOnItemChangedCode,DATABASE::Item,ItemChangedTxt,0,TRUE);
        //  
        //                                          OnAddWorkflowEventsToLibrary;
        //                                          OnAddWorkflowTableRelationsToLibrary;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..93
        //                                          AddEventToLibrary(RunWorkflowOnLoansChangedCode,DATABASE::Loans,LoanChangedTxt,0,TRUE);
        //  
        //                                          #94..96
        //                                        END;
        //  
        //                           Target=CreateEventsLibrary(PROCEDURE 13) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          CASE EventFunctionName OF
        //                                            RunWorkflowOnAfterPostPurchaseDocCode:
        //                                              AddEventPredecessor(RunWorkflowOnAfterPostPurchaseDocCode,RunWorkflowOnAfterReleasePurchaseDocCode);
        //                                          #4..36
        //                                                AddEventPredecessor(RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendGeneralJournalBatchForApprovalCode);
        //                                                AddEventPredecessor(RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnGeneralJournalBatchBalancedCode);
        //                                                AddEventPredecessor(RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnSendGeneralJournalLineForApprovalCode);
        //                                                AddEventPredecessor(RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnCustomerChangedCode);
        //                                                AddEventPredecessor(RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnVendorChangedCode);
        //                                                AddEventPredecessor(RunWorkflowOnApproveApprovalRequestCode,RunWorkflowOnItemChangedCode);
        //                                              END;
        //                                            RunWorkflowOnRejectApprovalRequestCode:
        //                                              BEGIN
        //                                          #46..71
        //                                          END;
        //  
        //                                          OnAddWorkflowEventPredecessorsToLibrary(EventFunctionName);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..39
        //                                          #43..74
        //                                        END;
        //  
        //                           Target=AddEventPredecessors(PROCEDURE 67) }
        //      { PropertyModification;
        //                           Target=RunWorkflowOnAfterPostPurchaseDoc(PROCEDURE 5).PurchaseHeader(Parameter 1000);
        //                           Property=Name;
        //                           OriginalValue=PurchaseHeader;
        //                           ModifiedValue=Sender }
        //      { PropertyModification;
        //                           Target=RunWorkflowOnAfterPostPurchaseDoc(PROCEDURE 5);
        //                           Property=Attributes;
        //                           OriginalValue=[[EventSubscriber(Codeunit,90,OnAfterPostPurchaseDoc)]]];
        //                           ModifiedValue=[[EventSubscriber(Table,38,OnAfterPostPurchaseDoc)]]] }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          CASE PurchaseHeader."Document Type" OF
        //                                            PurchaseHeader."Document Type"::Order,PurchaseHeader."Document Type"::Invoice:
        //                                              BEGIN
        //                                                IF PurchInvHeader.GET(PurchInvHdrNo) THEN
        //                                                  WorkflowManagement.HandleEvent(RunWorkflowOnAfterPostPurchaseDocCode,PurchInvHeader);
        //                                              END;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          CASE Sender."Document Type" OF
        //                                            Sender."Document Type"::Order,Sender."Document Type"::Invoice:
        //                                          #3..7
        //                                        END;
        //  
        //                           Target=RunWorkflowOnAfterPostPurchaseDoc(PROCEDURE 5) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WorkflowManagement.HandleEvent(RunWorkflowOnAfterInsertGeneralJournalLineCode,Rec);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          //WorkflowManagement.HandleEvent(RunWorkflowOnAfterInsertGeneralJournalLineCode,Rec);
        //                                        END;
        //  
        //                           Target=RunWorkflowOnAfterInsertGeneralJournalLine(PROCEDURE 6) }
        //      { Insertion         ;InsertAfter=RunWorkflowOnVendorChangedCode(PROCEDURE 49);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             PROCEDURE RunWorkflowOnLoansChangedCode@73() : Code[128];
        //                             BEGIN
        //                               EXIT(UPPERCASE('RunWorkflowOnLoansChangedCode'));
        //                             END;
        //  
        //                           }
        //                            }
        //      { Insertion         ;InsertAfter=RunWorkflowOnItemChanged(PROCEDURE 61);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             [EventSubscriber(Table,18,OnAfterModifyEvent)]
        //                             PROCEDURE RunWorkflowOnLoansChanged@72(VAR Rec@1000 : Record Loans;VAR xRec@1001 : Record Loans;RunTrigger@1002 : Boolean);
        //                             BEGIN
        //                               IF FORMAT(xRec) <> FORMAT(Rec) THEN
        //                                 WorkflowManagement.HandleEventWithxRec(RunWorkflowOnLoansChangedCode,Rec,xRec);
        //                             END;
        //  
        //                           }
        //                            }
        //      { Insertion         ;InsertAfter=ItemChangedTxt(Variable 1032);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             LoanChangedTxt@1035 : TextConst 'ENU=A Loan record is changed.';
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
