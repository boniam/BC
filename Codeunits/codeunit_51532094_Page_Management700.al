#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532094 "Page Management700"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Page Management"(Codeunit 700)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=09012016D;
        //      Time=095043T;
        //      Modified=Yes;
        //      Version List=NAVW19.00 FundsV1.1;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Page Management"(Codeunit 700);
        //    }
        //    CHANGES
        //    {
        //      { Insertion         ;Target=GetConditionalCardPageID(PROCEDURE 3);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             MemberApplication@1000 : Record "Member Application";
        //                             SavingsAccountApplication@1002 : Record "Savings Account Application";
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          CASE RecordRef.NUMBER OF
        //                                            DATABASE::"Company Information":
        //                                              EXIT(PAGE::"Company Information");
        //                                          #4..30
        //                                              EXIT(PAGE::"Incoming Documents Setup");
        //                                            DATABASE::"Text-to-Account Mapping":
        //                                              EXIT(PAGE::"Text-to-Account Mapping Wksh.");
        //                                          END;
        //                                          EXIT(0);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..33
        //                                            DATABASE::"Payments Header":
        //                                              EXIT(GetPaymentHeaderPageID(RecordRef));
        //                                            //
        //                                            DATABASE::"Savings Account Application":
        //                                              EXIT(PAGE::"Savings Account Application");
        //                                            DATABASE::"Member Application":
        //                                              EXIT(getMemberTypePageID(RecordRef));
        //                                            DATABASE::"Standing Order Header":
        //                                              EXIT(PAGE::"Standing Order");
        //                                            DATABASE::"EFT Transfer Header":
        //                                              EXIT(PAGE::"EFT Transfer Header");
        //                                            //
        //                                          END;
        //                                          EXIT(0);
        //                                        END;
        //  
        //                           Target=GetConditionalCardPageID(PROCEDURE 3) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          RecordRef.SETTABLE(PurchaseHeader);
        //                                          CASE PurchaseHeader."Document Type" OF
        //                                            PurchaseHeader."Document Type"::Quote:
        //                                              EXIT(PAGE::"Purchase Quote");
        //                                            PurchaseHeader."Document Type"::Order:
        //                                              EXIT(PAGE::"Purchase Order");
        //                                            PurchaseHeader."Document Type"::Invoice:
        //                                          #8..12
        //                                            PurchaseHeader."Document Type"::"Return Order":
        //                                              EXIT(PAGE::"Purchase Return Order");
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..3
        //                                              IF PurchaseHeader.DocApprovalType = PurchaseHeader.DocApprovalType::Quote THEN
        //                                                EXIT(PAGE::"Purchase Quote")
        //                                              ELSE
        //                                                EXIT(PAGE::"Internal Requisitions");
        //                                          #5..15
        //                                        END;
        //  
        //                           Target=GetPurchaseHeaderPageID(PROCEDURE 17) }
        //      { Insertion         ;InsertAfter=VerifyPageID(PROCEDURE 11);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE "**coretec**"@14();
        //                             BEGIN
        //                             END;
        //  
        //                             LOCAL PROCEDURE GetPaymentHeaderPageID@16(RecordRef@1000 : RecordRef) : Integer;
        //                             VAR
        //                               PaymentHeader@1001 : Record "Payments Header";
        //                             BEGIN
        //                               RecordRef.SETTABLE(PaymentHeader);
        //                               CASE PaymentHeader."Payment Type" OF
        //                                 PaymentHeader."Payment Type"::Normal:
        //                                   EXIT(PAGE::"Payment Header");
        //                                 PaymentHeader."Payment Type"::"Petty Cash":
        //                                   EXIT(PAGE::"Cash Payment Header");
        //                               END;
        //                             END;
        //  
        //                             PROCEDURE getMemberTypePageID@29(RecordRef@1000 : RecordRef) : Integer;
        //                             VAR
        //                               MemberApplication@1001 : Record "Member Application";
        //                             BEGIN
        //                               RecordRef.SETTABLE(MemberApplication);
        //                               CASE MemberApplication."Group Account" OF
        //                                MemberApplication."Group Account" :
        //                                  BEGIN
        //                                    EXIT(PAGE::"Member Application Group");
        //                                    END;
        //  
        //                                NOT MemberApplication."Group Account" :
        //                                  BEGIN
        //                                   EXIT(PAGE::"Member Application Single");
        //                                    END;
        //                               END;
        //                             END;
        //  
        //                           }
        //                            }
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
