#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532104 "Record Restriction Mgt.1550"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Record Restriction Mgt."(Codeunit 1550)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=10212025D;
        //      Time=155307T;
        //      Modified=Yes;
        //      Version List=NAVW19.00;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Record Restriction Mgt."(Codeunit 1550);
        //    }
        //    CHANGES
        //    {
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF FORMAT(Rec) = FORMAT(xRec) THEN
        //                                            EXIT;
        //                                          RestrictGenJournalLine(Rec);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          RestrictGenJournalLine(Rec);
        //                                        END;
        //  
        //                           Target=RestrictGenJournalLineAfterModify(PROCEDURE 29) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF GenJournalLine."System-Created Entry" OR GenJournalLine.ISTEMPORARY THEN
        //                                            EXIT;
        //  
        //                                          IF ApprovalsMgmt.IsGeneralJournalLineApprovalsWorkflowEnabled(GenJournalLine) THEN
        //                                            RestrictRecordUsage(GenJournalLine.RECORDID,RestrictLineUsageDetailsTxt);
        //  
        //                                          IF GenJournalBatch.GET(GenJournalLine."Journal Template Name",GenJournalLine."Journal Batch Name") THEN
        //                                            IF ApprovalsMgmt.IsGeneralJournalBatchApprovalsWorkflowEnabled(GenJournalBatch) THEN
        //                                              RestrictRecordUsage(GenJournalLine.RECORDID,RestrictBatchUsageDetailsTxt);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          IF GenJournalLine."System-Created Entry" THEN
        //                                          #2..9
        //                                        END;
        //  
        //                           Target=RestrictGenJournalLine(PROCEDURE 17) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          Customer.GET(Sender."Sell-to Customer No.");
        //                                          CheckRecordHasUsageRestrictions(Customer.RECORDID);
        //                                          IF Sender."Sell-to Customer No." = Sender."Bill-to Customer No." THEN
        //                                            EXIT;
        //                                          Customer.GET(Sender."Bill-to Customer No.");
        //                                          CheckRecordHasUsageRestrictions(Customer.RECORDID);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          Customer.GET(Sender."Sell-to Customer No.");
        //                                          CheckRecordHasUsageRestrictions(Customer.RECORDID);
        //  
        //                                          Customer.GET(Sender."Bill-to Customer No.");
        //                                          CheckRecordHasUsageRestrictions(Customer.RECORDID);
        //                                        END;
        //  
        //                           Target=CustomerCheckSalesPostRestrictions(PROCEDURE 3) }
        //      { Deletion          ;Target=VendorCheckPurchasePostRestrictions(PROCEDURE 33);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             [EventSubscriber(Table,38,OnCheckPurchasePostRestrictions)]
        //                             PROCEDURE VendorCheckPurchasePostRestrictions@33(VAR Sender@1000 : Record "Purchase Header");
        //                             VAR
        //                               Vendor@1001 : Record Vendor;
        //                             BEGIN
        //                               Vendor.GET(Sender."Buy-from Vendor No.");
        //                               CheckRecordHasUsageRestrictions(Vendor.RECORDID);
        //                               IF Sender."Buy-from Vendor No." = Sender."Pay-to Vendor No." THEN
        //                                 EXIT;
        //                               Vendor.GET(Sender."Pay-to Vendor No.");
        //                               CheckRecordHasUsageRestrictions(Vendor.RECORDID);
        //                             END;
        //  
        //                           }
        //                            }
        //      { Deletion          ;Target=ContractorCheckGenJournalLinePostRestrictions(PROCEDURE 5).Vendor(Variable 1002);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             Vendor@1002 : Record Vendor;
        //                           }
        //                            }
        //      { PropertyModification;
        //                           Target=ContractorCheckGenJournalLinePostRestrictions(PROCEDURE 5);
        //                           Property=Name;
        //                           OriginalValue=ContractorCheckGenJournalLinePostRestrictions;
        //                           ModifiedValue=CustomerCheckGenJournalLinePostRestrictions }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF Sender."Account Type" = Sender."Account Type"::Customer THEN
        //                                            IF Customer.GET(Sender."Account No.") THEN
        //                                              CheckRecordHasUsageRestrictions(Customer.RECORDID);
        //  
        //                                          IF Sender."Bal. Account Type" = Sender."Bal. Account Type"::Customer THEN
        //                                            IF Customer.GET(Sender."Bal. Account No.") THEN
        //                                              CheckRecordHasUsageRestrictions(Customer.RECORDID);
        //  
        //                                          IF Sender."Account Type" = Sender."Account Type"::Vendor THEN
        //                                            IF Vendor.GET(Sender."Account No.") THEN
        //                                              CheckRecordHasUsageRestrictions(Vendor.RECORDID);
        //  
        //                                          IF Sender."Bal. Account Type" = Sender."Bal. Account Type"::Vendor THEN
        //                                            IF Vendor.GET(Sender."Bal. Account No.") THEN
        //                                              CheckRecordHasUsageRestrictions(Vendor.RECORDID);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..7
        //                                        END;
        //  
        //                           Target=ContractorCheckGenJournalLinePostRestrictions(PROCEDURE 5) }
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
