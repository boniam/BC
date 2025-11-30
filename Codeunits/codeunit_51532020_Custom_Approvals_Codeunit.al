#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532020 "Custom Approvals Codeunit"
{

    trigger OnRun()
    begin
        AddWorkflowEventsToLibrary();
        message('added');
    end;

    var
        WorkflowManagement: Codeunit "Workflow Management";
        UnsupportedRecordTypeErr: label 'Record type %1 is not supported by this workflow response.', Comment = 'Record type Customer is not supported by this workflow response.';
        NoWorkflowEnabledErr: label 'This record is not supported by related approval workflow.';
        OnSendPaymentApprovalRequestTxt: label 'Approval of a Payment is requested';
        RunWorkflowOnSendPaymentForApprovalCode: label 'RUNWORKFLOWONSENDPAYMENTFORAPPROVAL';
        OnCancelPaymentApprovalRequestTxt: label 'An Approval of a Payment is canceled';
        RunWorkflowOnCancelPaymentForApprovalCode: label 'RUNWORKFLOWONCANCELPAYMENTFORAPPROVAL';
        OnSendInterbankApprovalRequestTxt: label 'Approval of a Interbank is requested';
        RunWorkflowOnSendInterbankForApprovalCode: label 'RUNWORKFLOWONSENDINTERBANKFORAPPROVAL';
        OnCancelInterbankApprovalRequestTxt: label 'An Approval of a Interbank is canceled';
        RunWorkflowOnCancelInterbankForApprovalCode: label 'RUNWORKFLOWONCANCELINTERBANKFORAPPROVAL';
        OnSendStaffClaimApprovalRequestTxt: label 'Approval of a Staff Claim is requested';
        RunWorkflowOnSendStaffClaimForApprovalCode: label 'RUNWORKFLOWONSENDSTAFFCLAIMFORAPPROVAL';
        OnCancelStaffClaimApprovalRequestTxt: label 'An Approval of a Staff Claim is canceled';
        RunWorkflowOnCancelStaffClaimForApprovalCode: label 'RUNWORKFLOWONCANCELSTAFFCLAIMFORAPPROVAL';
        OnSendStaffAdvanceApprovalRequestTxt: label 'Approval of a Staff Advance is requested';
        RunWorkflowOnSendStaffAdvanceForApprovalCode: label 'RUNWORKFLOWONSENDSTAFFADVANCEFORAPPROVAL';
        OnCancelStaffAdvanceApprovalRequestTxt: label 'An Approval of a Staff Advance is canceled';
        RunWorkflowOnCancelStaffAdvanceForApprovalCode: label 'RUNWORKFLOWONCANCELSTAFFADVANCEFORAPPROVAL';
        OnSendStaffAdvanceSurrenderApprovalRequestTxt: label 'Approval of a Staff Advance Surrender is requested';
        RunWorkflowOnSendStaffAdvanceSurrenderForApprovalCode: label 'RUNWORKFLOWONSENDSTAFFADVANCESURRENDERFORAPPROVAL';
        OnCancelStaffAdvanceSurrenderApprovalRequestTxt: label 'An Approval of a Staff Advance Surrender is canceled';
        RunWorkflowOnCancelStaffAdvanceSurrenderForApprovalCode: label 'RUNWORKFLOWONCANCELSTAFFADVANCESURRENDERFORAPPROVAL';
        OnSendStoreRequisitionApprovalRequestTxt: label 'Approval of a Store Requisition is requested';
        RunWorkflowOnSendStoreRequisitionForApprovalCode: label 'RUNWORKFLOWONSENDSTOREREQUISITIONFORAPPROVAL';
        OnCancelStoreRequisitionApprovalRequestTxt: label 'An Approval of a Store Requisition is canceled';
        RunWorkflowOnCancelStoreRequisitionForApprovalCode: label 'RUNWORKFLOWONCANCELSTOREREQUISITIONFORAPPROVAL';
        OnSendImprestApprovalRequestTxt: label 'Approval of a Imprest is requested';
        RunWorkflowOnSendImprestForApprovalCode: label 'RUNWORKFLOWONSENDIMPRESTFORAPPROVAL';
        OnCancelImprestApprovalRequestTxt: label 'An Approval of a Imprest is canceled';
        RunWorkflowOnCancelImprestForApprovalCode: label 'RUNWORKFLOWONCANCELIMPRESTFORAPPROVAL';
        OnSendImprestSurrenderApprovalRequestTxt: label 'Approval of a Imprest Surrender is requested';
        RunWorkflowOnSendImprestSurrenderForApprovalCode: label 'RUNWORKFLOWONSENDIMPRESTSURRENDERFORAPPROVAL';
        OnCancelImprestSurrenderApprovalRequestTxt: label 'An Approval of a Imprest Surrender is canceled';
        RunWorkflowOnCancelImprestSurrenderForApprovalCode: label 'RUNWORKFLOWONCANCELIMPRESTSURRENDERFORAPPROVAL';
        OnSendOvertimeApprovalRequestTxt: label 'Approval of a Overtime is requested';
        RunWorkflowOnSendOvertimeForApprovalCode: label 'RUNWORKFLOWONSENDOVERTIMEFORAPPROVAL';
        OnCancelOvertimeApprovalRequestTxt: label 'An Approval of a Overtime is canceled';
        RunWorkflowOnCancelOvertimeForApprovalCode: label 'RUNWORKFLOWONCANCELOVERTIMEFORAPPROVAL';
        OnSendBudgetApprovalRequestTxt: label 'Approval of a Budget is requested';
        RunWorkflowOnSendBudgetForApprovalCode: label 'RUNWORKFLOWONSENDBUDGETFORAPPROVAL';
        OnCancelBudgetApprovalRequestTxt: label 'An Approval of a Budget is canceled';
        RunWorkflowOnCancelBudgetForApprovalCode: label 'RUNWORKFLOWONCANCELBUDGETFORAPPROVAL';
        OnSendVoteApprovalRequestTxt: label 'Approval of a Vote Transfer is requested';
        RunWorkflowOnSendVoteForApprovalCode: label 'RUNWORKFLOWONSENDVOTEFORAPPROVAL';
        OnCancelVoteApprovalRequestTxt: label 'An Approval of a Vote is canceled';
        RunWorkflowOnCancelVoteForApprovalCode: label 'RUNWORKFLOWONCANCELVOTEFORAPPROVAL';
        OnSendWorkplanApprovalRequestTxt: label 'Approval of a Workplan is requested';
        RunWorkflowOnSendWorkplanForApprovalCode: label 'RUNWORKFLOWONSENDWORKPLANFORAPPROVAL';
        OnCancelWorkplanApprovalRequestTxt: label 'An Approval of a Workplan is canceled';
        RunWorkflowOnCancelWorkplanForApprovalCode: label 'RUNWORKFLOWONCANCELWORKPLANFORAPPROVAL';
        OnSendAssetTransferApprovalRequestTxt: label 'Approval of an Asset Transfer is requested';
        RunWorkflowOnSendAssetTransferForApprovalCode: label 'RUNWORKFLOWONSENDASSETTRANSFERFORAPPROVAL';
        OnCancelAssetTransferApprovalRequestTxt: label 'An Approval of an Asset Transfer is canceled';
        RunWorkflowOnCancelAssetTransferForApprovalCode: label 'RUNWORKFLOWONCANCELASSETTRANSFERFORAPPROVAL';
        OnSendBoardPVApprovalRequestTxt: label 'Approval of a Board Payment is requested';
        RunWorkflowOnSendBoardPVForApprovalCode: label 'RUNWORKFLOWONSENDBOARDPVFORAPPROVAL';
        OnCancelBoardPVApprovalRequestTxt: label 'An Approval of a Board Payment is canceled';
        RunWorkflowOnCancelBoardPVForApprovalCode: label 'RUNWORKFLOWONCANCELBOARDPVFORAPPROVAL';
        "*************CORETEC": label 'SACCO***********************';
        OnSendCashierTRANSApprovalRequestTxt: label 'Approval of a Cashier Transaction is requested';
        RunWorkflowOnSendCashierTRANSForApprovalCode: label 'RUNWORKFLOWONSENDCASHIERTRANSFORAPPROVAL';
        OnCancelCashierTRANSApprovalRequestTxt: label 'An Approval of Cashier Transaction is canceled';
        RunWorkflowOnCancelCashierTRANSForApprovalCode: label 'RUNWORKFLOWONCANCELCASHIERTRANSFORAPPROVAL';
        //TODO "Cheque Clearence": ;
        OnSendChequeClearenceApprovalRequestTxt: label 'Approval of a Cheque Clearence is requested';
        RunWorkflowOnSendChequeClearenceForApprovalCode: label 'RUNWORKFLOWONSENDChequeClearenceFORAPPROVAL';
        OnCancelChequeClearenceApprovalRequestTxt: label 'An Approval of Cheque Clearence is canceled';
        RunWorkflowOnCancelChequeClearenceForApprovalCode: label 'RUNWORKFLOWONCANCELChequeClearenceFORAPPROVAL';
        OnSendSalaryTRANSApprovalRequestTxt: label 'Approval of Salary Transaction is requested';
        RunWorkflowOnSendSalaryTRANSForApprovalCode: label 'RUNWORKFLOWONSENDSALARYTRANSFORAPPROVAL';
        OnCancelSalaryTRANSApprovalRequestTxt: label 'An Approval of Salary Transaction is canceled';
        RunWorkflowOnCancelSalaryTRANSForApprovalCode: label 'RUNWORKFLOWONCANCELSALARYTRANSFORAPPROVAL';
        OnSendBankersCApprovalRequestTxt: label 'Approval of Bankers Cheque  is requested';
        RunWorkflowOnSendBankersCForApprovalCode: label 'RUNWORKFLOWONSENDBANKERSCSFORAPPROVAL';
        OnCancelBankersCApprovalRequestTxt: label 'An Approval of bankers Cheque is canceled';
        RunWorkflowOnCancelBankersCForApprovalCode: label 'RUNWORKFLOWONCANCELBANKERSCTRANSFORAPPROVAL';
        OnSendBankCApprovalRequestTxt: label 'Approval of Bank Cheque  is requested';
        RunWorkflowOnSendBankCForApprovalCode: label 'RUNWORKFLOWONSENDBANKCSFORAPPROVAL';
        OnCancelBankCApprovalRequestTxt: label 'An Approval of bank Cheque is canceled';
        RunWorkflowOnCancelBankCForApprovalCode: label 'RUNWORKFLOWONCANCELBANKCTRANSFORAPPROVAL';
        OnSendODApprovalRequestTxt: label 'Approval of Over Draft is requested';
        RunWorkflowOnSendODForApprovalCode: label 'RUNWORKFLOWONSENDODSFORAPPROVAL';
        OnCancelODApprovalRequestTxt: label 'An Approval of Over Draft Request is canceled';
        RunWorkflowOnCancelODForApprovalCode: label 'RUNWORKFLOWONCANCELODTRANSFORAPPROVAL';
        OnSendACTApprovalRequestTxt: label 'Approval of Transfer is requested';
        RunWorkflowOnSendACTForApprovalCode: label 'RUNWORKFLOWONSENDACTSFORAPPROVAL';
        OnCancelACTApprovalRequestTxt: label 'An Approval of Transfer Request is canceled';
        RunWorkflowOnCancelACTForApprovalCode: label 'RUNWORKFLOWONCANCELACTTRANSFORAPPROVAL';
        OnSendTREASApprovalRequestTxt: label 'Approval of Interteller Transfer is requested';
        RunWorkflowOnSendTREASForApprovalCode: label 'RUNWORKFLOWONSENDTREASSFORAPPROVAL';
        OnCancelTREASApprovalRequestTxt: label 'An Approval of Interteller Transfer Request is canceled';
        RunWorkflowOnCancelTREASForApprovalCode: label 'RUNWORKFLOWONCANCELTREASTRANSFORAPPROVAL';
        OnSendINVApprovalRequestTxt: label 'Approval of Treasury Investment is requested';
        RunWorkflowOnSendINVForApprovalCode: label 'RUNWORKFLOWONSENDINVFORAPPROVAL';
        OnCancelINVApprovalRequestTxt: label 'An Approval of Treasury Investment Request is canceled';
        RunWorkflowOnCancelINVForApprovalCode: label 'RUNWORKFLOWONCANCELINVFORAPPROVAL';
        OnSendCHQApprovalRequestTxt: label 'Approval of Bank Cheque Transaction is requested';
        RunWorkflowOnSendCHQForApprovalCode: label 'RUNWORKFLOWONSENDCHQFORAPPROVAL';
        OnCancelCHQApprovalRequestTxt: label 'An Approval of bank Cheque Transactions Request is canceled';
        RunWorkflowOnCancelCHQForApprovalCode: label 'RUNWORKFLOWONCANCELCHQFORAPPROVAL';
        OnSendDocExApprovalRequestTxt: label 'Approval of Document Exemptions Approvals is requested';
        RunWorkflowOnSendDocExForApprovalCode: label 'RUNWORKFLOWONSENDDOCEXFORAPPROVAL';
        OnCancelDocExApprovalRequestTxt: label 'An Approval of Document Exemption Request is canceled';
        RunWorkflowOnCancelDocExForApprovalCode: label 'RUNWORKFLOWONCANCELDOCEXFORAPPROVAL';
        OnSendMemberAppApprovalRequestTxt: label 'Approval of Member Application is requested';
        RunWorkflowOnSendMemberAppForApprovalCode: label 'RUNWORKFLOWONSENDMemberAppFORAPPROVAL';
        OnCancelMemberAppApprovalRequestTxt: label 'An Approval of Member Application is canceled';
        RunWorkflowOnCancelMemberAppForApprovalCode: label 'RUNWORKFLOWONCANCELMemberAppFORAPPROVAL';
        OnSendAccountAppApprovalRequestTxt: label 'Approval of Account Application is requested';
        RunWorkflowOnSendAccountAppForApprovalCode: label 'RUNWORKFLOWONSENDAccountAppFORAPPROVAL';
        OnCancelAccountAppApprovalRequestTxt: label 'An Approval of Account Application is canceled';
        RunWorkflowOnCancelAccountAppForApprovalCode: label 'RUNWORKFLOWONCANCELAccountAppFORAPPROVAL';
        OnSendEFTAppApprovalRequestTxt: label 'Approval of EFT Application is requested';
        RunWorkflowOnSendEFTAppForApprovalCode: label 'RUNWORKFLOWONSENDEFTAppFORAPPROVAL';
        OnCancelEFTAppApprovalRequestTxt: label 'An Approval of EFT Application is canceled';
        RunWorkflowOnCancelEFTAppForApprovalCode: label 'RUNWORKFLOWONCANCELEFTAppFORAPPROVAL';
        OnSendSTOAppApprovalRequestTxt: label 'Approval of Standing Order Application is requested';
        RunWorkflowOnSendSTOAppForApprovalCode: label 'RUNWORKFLOWONSENDSTOAppFORAPPROVAL';
        OnCancelSTOAppApprovalRequestTxt: label 'An Approval of Standing Order Application is canceled';
        RunWorkflowOnCancelSTOAppForApprovalCode: label 'RUNWORKFLOWONCANCELSTOAppFORAPPROVAL';
        OnSendPFAAppApprovalRequestTxt: label 'Approval of Product Factory Application is requested';
        RunWorkflowOnSendPFAAppForApprovalCode: label 'RUNWORKFLOWONSEND ProductFactoryAppFORAPPROVAL';
        OnCancelPFAAppApprovalRequestTxt: label 'An Approval of  Product Factory Application is canceled';
        RunWorkflowOnCancelPFAAppForApprovalCode: label 'RUNWORKFLOWONCANCEL ProductFactoryAppFORAPPROVAL';
        OnSendCollateralApprovalRequestTxt: label 'Approval of Collateral Application is requested';
        RunWorkflowOnSendCollateralForApprovalCode: label 'RUNWORKFLOWONSENDCollateralFORAPPROVAL';
        OnCancelCollateralApprovalRequestTxt: label 'An Approval of Collateral Application is canceled';
        RunWorkflowOnCancelCollateralForApprovalCode: label 'RUNWORKFLOWONCANCELCollateralFORAPPROVAL';

        OnSendSTOCTLAppApprovalRequestTxt: label 'Approval of Standing Order Control Application is requested';
        RunWorkflowOnSendSTOCTLAppForApprovalCode: label 'RUNWORKFLOWONSENDSTOCTLAppFORAPPROVAL';
        OnCancelSTOCTLAppApprovalRequestTxt: label 'An Approval of Standing Order Control Application is canceled';
        RunWorkflowOnCancelSTOCTLAppForApprovalCode: label 'RUNWORKFLOWONCANCELSTOCTLAppFORAPPROVAL';
        OnSendLoanAppApprovalRequestTxt: label 'An Approval of Loan Application is requested';
        RunWorkflowOnSendLoanAppForApprovalCode: label 'RUNWORKFLOWONSENDLoanAppFORAPPROVAL';
        OnCancelLoanAppApprovalRequestTxt: label 'An Approval of Loan Application is canceled';
        RunWorkflowOnCancelLoanAppForApprovalCode: label 'RUNWORKFLOWONCANCELLoanAppFORAPPROVAL';
        RunWorkflowOnSendInterestBillingForApprovalCode: label 'RUNWORKFLOWONSENDInterestBillingFORAPPROVAL';
        OnCancelInterestBillingApprovalRequestTxt: label 'An Approval of Interest Billing is canceled';
        RunWorkflowOnCancelInterestBillingForApprovalCode: label 'RUNWORKFLOWONCANCELInterestBillingFORAPPROVAL';
        OnSendInterestBillingApprovalRequestTxt: label 'Approval of Interest Billing Application is requested';
        RunWorkflowOnSendSavingsInterestHeaderForApprovalCode: label 'RunWorkflowOnSendSavingsInterestHeaderFORAPPROVAL';
        OnSendSavingsInterestHeaderApprovalRequestTxt: label 'Approval of Savings Interest Header is requested';
        RunWorkflowOnCancelSavingsInterestHeaderForApprovalCode: label 'RUNWORKFLOWONCANCELSavingsInterestHeaderFORAPPROVAL';
        OnCancelSavingsInterestHeaderApprovalRequestTxt: label 'An Approval of Savings Interest Header is canceled';
        RunWorkflowOnSendEndYearTransferHeaderForApprovalCode: label 'RunWorkflowOnSendEndYearTransferHeaderFORAPPROVAL';
        OnSendEndYearTransferHeaderApprovalRequestTxt: label 'Approval of End Year Transfer Header is requested';
        RunWorkflowOnCancelEndYearTransferHeaderForApprovalCode: label 'RUNWORKFLOWONCANCELEndYearTransferHeaderFORAPPROVAL';
        OnCancelEndYearTransferHeaderApprovalRequestTxt: label 'An Approval of End Year Transfer Header is canceled';
        RunWorkflowOnSendATMApplicationsForApprovalCode: label 'RunWorkflowOnSendATMApplicationsFORAPPROVAL';
        OnSendATMApplicationsApprovalRequestTxt: label 'Approval of ATM Applications is requested';
        RunWorkflowOnCancelATMApplicationsForApprovalCode: label 'RUNWORKFLOWONCANCELATMApplicationsFORAPPROVAL';
        OnCancelATMApplicationsApprovalRequestTxt: label 'An Approval of ATM Applications is canceled';
        RunWorkflowOnSendATMLinkingApplicationsForApprovalCode: label 'RunWorkflowOnSendATMLinkingApplicationsFORAPPROVAL';
        OnSendATMLinkingApplicationsApprovalRequestTxt: label 'Approval of ATM Linking Applications is requested';
        RunWorkflowOnCancelATMLinkingApplicationsForApprovalCode: label 'RUNWORKFLOWONCANCELATMLinkingApplicationsFORAPPROVAL';
        OnCancelATMLinkingApplicationsApprovalRequestTxt: label 'An Approval of ATM Linking Applications is canceled';
        OnSendLoanBatchApprovalRequestTxt: label 'An Approval of Loan Batch is requested';
        RunWorkflowOnSendLoanBatchForApprovalCode: label 'RUNWORKFLOWONSENDLoanBatchAppFORAPPROVAL';
        OnCancelLoanBatchApprovalRequestTxt: label 'An Approval of Loan Batch is canceled';
        RunWorkflowOnCancelLoanBatchForApprovalCode: label 'RUNWORKFLOWONCANCELLoanBatchFORAPPROVAL';
        OnSendDividendRateAppApprovalRequestTxt: label 'Approval of Dividend Rate Application is requested';
        RunWorkflowOnSendDividendRateAppForApprovalCode: label 'RUNWORKFLOWONSENDDividendtRateAppFORAPPROVAL';
        OnCancelDividendRateAppApprovalRequestTxt: label 'An Approval of Dividend Rate Application is canceled';
        RunWorkflowOnCancelDividendRateAppForApprovalCode: label 'RUNWORKFLOWONCANCELDividendtRateAppFORAPPROVAL';
        OnSendCheckoffAppApprovalRequestTxt: label 'Approval of checkoff Application is requested';
        RunWorkflowOnSendCheckoffAppForApprovalCode: label 'RUNWORKFLOWONSENDCheckoffAppFORAPPROVAL';
        OnCancelCheckoffAppApprovalRequestTxt: label 'An Approval of Checkoff Application is canceled';
        RunWorkflowOnCancelCheckoffAppForApprovalCode: label 'RUNWORKFLOWONCANCELCheckoffAppFORAPPROVAL';
        OnSendMembershipClosureAppApprovalRequestTxt: label 'Approval of Membership Closure Application is requested';
        RunWorkflowOnSendMembershipClosureAppForApprovalCode: label 'RUNWORKFLOWONSEND Membership Closure AppFORAPPROVAL';
        OnCancelMembershipClosureAppApprovalRequestTxt: label 'An Approval of Membership Closure Application is canceled';
        RunWorkflowOnCancelMembershipClosureAppForApprovalCode: label 'RUNWORKFLOWONCANCEL Membership Closure AppFORAPPROVAL';
        OnSendLoanRescheduleAppApprovalRequestTxt: label 'Approval of Loan Reschedule is requested';
        RunWorkflowOnSendLoanRescheduleAppForApprovalCode: label 'RUNWORKFLOWONSEND Loan Reschedule AppFORAPPROVAL';
        OnCancelLoanRescheduleAppApprovalRequestTxt: label 'An Approval of Loan Reschedule is canceled';
        RunWorkflowOnCancelLoanRescheduleAppForApprovalCode: label 'RUNWORKFLOWONCANCEL Loan Reschedule AppFORAPPROVAL';
        OnSendWithdrawalNoticeAppApprovalRequestTxt: label 'Approval of Withdrawal Notice is requested';
        RunWorkflowOnSendWithdrawalNoticeAppForApprovalCode: label 'RUNWORKFLOWONSEND Withdrawal Notice AppFORAPPROVAL';
        OnCancelWithdrawalNoticeAppApprovalRequestTxt: label 'An Approval of Withdrawal Notice is canceled';
        RunWorkflowOnCancelWithdrawalNoticeAppForApprovalCode: label 'RUNWORKFLOWONCANCEL Withdrawal Notice AppFORAPPROVAL';
        OnSendDRAppApprovalRequestTxt: label 'Approval of Deactivation/Reactivation Application is requested';
        RunWorkflowOnSendDRAppForApprovalCode: label 'RUNWORKFLOWONSENDDRAppFORAPPROVAL';
        OnCancelDRAppApprovalRequestTxt: label 'An Approval of Deactivation/Reactivation Application is canceled';
        RunWorkflowOnCancelDRAppForApprovalCode: label 'RUNWORKFLOWONCANCELDRAppFORAPPROVAL';
        OnSendGuarantorSubstitutionApprovalRequestTxt: label 'Approval of Guarantor Substitution Application is requested';
        RunWorkflowOnSendGuarantorSubstitutionAppForApprovalCode: label 'RUNWORKFLOWONSEND Guarantor Substitution AppFORAPPROVAL';
        OnCancelGuarantorSubstitutionAppApprovalRequestTxt: label 'An Approval of Guarantor Substitution Application is canceled';
        RunWorkflowOnCancelGuarantorSubstitutionAppForApprovalCode: label 'RUNWORKFLOWONCANCELGuarantor Substitution AppFORAPPROVAL';
        OnSendRecoveryHeaderApprovalRequestTxt: label 'Approval of Loan Recovery Header is requested';
        RunWorkflowOnSendRecoveryHeaderAppForApprovalCode: label 'RUNWORKFLOWONSEND Loan Recovery Header AppFORAPPROVAL';
        OnCancelRecoveryHeaderAppApprovalRequestTxt: label 'An Approval of Loan Recovery Header Application is canceled';
        RunWorkflowOnCancelRecoveryHeaderAppForApprovalCode: label 'RUNWORKFLOWONCANCEL Loan Recovery Header AppFORAPPROVAL';
        OnSendBondApprovalRequestTxt: label 'Approval of Bond is requested';
        RunWorkflowOnSendBondAppForApprovalCode: label 'RUNWORKFLOWONSEND Bond AppFORAPPROVAL';
        OnCancelBondAppApprovalRequestTxt: label 'An Approval of Bond Application is canceled';
        RunWorkflowOnCancelBondAppForApprovalCode: label 'RUNWORKFLOWONCANCEL Bond AppFORAPPROVAL';
        OnSendSinkFundApprovalRequestTxt: label 'Approval of Sink Fund is requested';
        RunWorkflowOnSendSinkFundAppForApprovalCode: label 'RUNWORKFLOWONSEND Sink Fund AppFORAPPROVAL';
        OnCancelSinkFundAppApprovalRequestTxt: label 'An Approval of Sink Fund Application is canceled';
        RunWorkflowOnCancelSinkFundAppForApprovalCode: label 'RUNWORKFLOWONCANCEL Sink Fund AppFORAPPROVAL';
        OnSendDelegateGroupsApplicationssApprovalRequestTxt: label 'Approval of Delegate Groups Applications is requested';
        RunWorkflowOnSendDelegateGroupsApplicationssForApprovalCode: label 'RUNWORKFLOWONSENDDelegateGroupsApplicationssFORAPPROVAL';
        OnCancelDelegateGroupsApplicationssApprovalRequestTxt: label 'An Approval of Delegate Groups Applications is canceled';
        RunWorkflowOnCancelDelegateGroupsApplicationssForApprovalCode: label 'RUNWORKFLOWONCANCELDelegate Groups ApplicationsFORAPPROVAL';
        OnSendDelegateGroupMemRetirementsApprovalRequestTxt: label 'Approval of Delegate Group Member Retirements is requested';
        RunWorkflowOnSendDelegateGroupMemRetirementsForApprovalCode: label 'RUNWORKFLOWONSENDDelegateGroupMemRetirementsFORAPPROVAL';
        OnCancelDelegateGroupMemRetirementsApprovalRequestTxt: label 'An Approval of Delegate Group Member Retirements is canceled';
        RunWorkflowOnCancelDelegateGroupMemRetirementsForApprovalCode: label 'RUNWORKFLOWONCANCELDelegateGroupMemRetirementsFORAPPROVAL';
        OnSendBDEManagementApprovalRequestTxt: label 'Approval of BDE Management is requested';
        RunWorkflowOnSendBDEManagementAppForApprovalCode: label 'RUNWORKFLOWONSEND BDE Management AppFORAPPROVAL';
        OnCancelBDEManagementAppApprovalRequestTxt: label 'An Approval of BDE Management Application is canceled';
        RunWorkflowOnCancelBDEManagementAppForApprovalCode: label 'RUNWORKFLOWONCANCEL BDE Management AppFORAPPROVAL';
        OnSendDelegatesPaymentApprovalRequestTxt: label 'Approval of Delegates Payment is requested';
        RunWorkflowOnSendDelegatesPaymentForApprovalCode: label 'RUNWORKFLOWONSENDDelegatesPaymentFORAPPROVAL';
        OnCancelDelegatesPaymentApprovalRequestTxt: label 'An Approval of Delegates Payment is canceled';
        RunWorkflowOnCancelDelegatesPaymentForApprovalCode: label 'RUNWORKFLOWONCANCELDelegatesPaymentFORAPPROVAL';
        OnSendRecoveryFromSavingsApprovalRequestTxt: label 'Approval of Recovery From Savings is requested';
        RunWorkflowOnSendRecoveryFromSavingsForApprovalCode: label 'RUNWORKFLOWONSENDRecoveryFromSavingsFORAPPROVAL';
        OnCancelRecoveryFromSavingsApprovalRequestTxt: label 'An Approval of Recovery From Savings is canceled';
        RunWorkflowOnCancelRecoveryFromSavingsForApprovalCode: label 'RUNWORKFLOWONCANCELRecoveryFromSavingsFORAPPROVAL';
        OnCancelEmployeeRequisitionAppApprovalRequestTxt: label 'An Approval of Employee Requisition Application is canceled';
        RunWorkflowOnCancelEmployeeRequisitionAppForApprovalCode: label 'RUNWORKFLOWONCANCEEmployeeRequisitionAppFORAPPROVAL';
        OnSendlEmployeeRequisitionAppApprovalRequestTxt: label 'Approval oflEmployee Requisition is requested';
        RunWorkflowOnSendEmployeeRequisitionAppForApprovalCode: label 'RUNWORKFLOWONSENDEmployeeRequisitionAppFORAPPROVAL';
        RunWorkflowOnSendLeaveForApprovalCode: label 'RUNWORKFLOWONSENDleaveAppFORAPPROVAL';
        OnCancelleaveAppApprovalRequestTxt: label 'An Approval of leave Application is canceled';
        OnSendStaffLoanAppApprovalRequestTxt: label 'Approval of Staff Loan Application is requested';
        RunWorkflowOnSendStaffLoansForApprovalCode: label 'RUNWORKFLOWONSENDStaffLoanAppFORAPPROVAL';
        OnCancelStaffLoanAppApprovalRequestTxt: label 'An Approval of Staff Loan Application is canceled';
        RunWorkflowOnCancelStaffLoanAppForApprovalCode: label 'RUNWORKFLOWONCANCELStaffLoanAppFORAPPROVAL';
        RunWorkflowOnCancelleaveAppForApprovalCode: label 'RUNWORKFLOWONCANCELleaveAppFORAPPROVAL';
        OnSendTrainingAppApprovalRequestTxt: label 'Approval of Training Application is requested';
        RunWorkflowOnSendTrainingForApprovalCode: label 'RUNWORKFLOWONSENDTrainingAppFORAPPROVAL';
        OnCancelTrainingAppApprovalRequestTxt: label 'An Approval of Training Application is canceled';
        RunWorkflowOnCancelTrainingAppForApprovalCode: label 'RUNWORKFLOWONCANCELTrainingAppFORAPPROVAL';
        OnSendJobAppApprovalRequestTxt: label 'Approval of HR Job is requested';
        RunWorkflowOnSendJobAppForApprovalCode: label 'RUNWORKFLOWONSENDJOBAPPFORAPPROVAL';
        OnCancelJobAppApprovalRequestTxt: label 'An Approval of HR Job is canceled';
        RunWorkflowOnCancelJobAppForApprovalCode: label 'RUNWORKFLOWONCANCELJOBAPPFORAPPROVAL';
        OnSendEmpTransferAppApprovalRequestTxt: label 'Approval of Employee Transfer is requested';
        RunWorkflowOnSendEmpTransferAppForApprovalCode: label 'RUNWORKFLOWONSENDEmpTransferAppFORAPPROVAL';
        OnCancelEmpTransferAppApprovalRequestTxt: label 'An Approval of Employee Transfer is canceled';
        RunWorkflowOnCancelEmpTransferAppForApprovalCode: label 'RUNWORKFLOWONCANCELEmpTransferAppFORAPPROVAL';
        OnSendPlannerAppApprovalRequestTxt: label 'Approval of leave Planner is requested';
        RunWorkflowOnSendPlannerAppForApprovalCode: label 'RUNWORKFLOWONSENDPlannerAppFORAPPROVAL';
        OnCancelPlannerAppApprovalRequestTxt: label 'An Approval of leave Planner is canceled';
        RunWorkflowOnCancelPlannerAppForApprovalCode: label 'RUNWORKFLOWONCANCELPlannerAppFORAPPROVAL';
        OnSendEmployeeAppApprovalRequestTxt: label 'Approval of Employee Application is requested';
        RunWorkflowOnSendEmployeeAppForApprovalCode: label 'RUNWORKFLOWONSENDEmployeeAppFORAPPROVAL';
        OnCancelEmployeeAppApprovalRequestTxt: label 'An Approval of Employee Application is canceled';
        RunWorkflowOnCancelEmployeeAppForApprovalCode: label 'RUNWORKFLOWONCANCELEmployeeAppFORAPPROVAL';
        OnSendInternReqAppApprovalRequestTxt: label 'Approval of Intern Requisition is requested';
        RunWorkflowOnSendInternReqAppForApprovalCode: label 'RUNWORKFLOWONSENDInternReqFORAPPROVAL';
        OnCancelInternReqAppApprovalRequestTxt: label 'An Approval of Intern Requisition is canceled';
        RunWorkflowOnCancelInternReqAppForApprovalCode: label 'RUNWORKFLOWONCANCELInternReqAppFORAPPROVAL';
        OnSendTransportAppApprovalRequestTxt: label 'Approval of Transport Requisition is requested';
        RunWorkflowOnSendTransportForApprovalCode: label 'RUNWORKFLOWONSENDTransportFORAPPROVAL';
        OnCancelTransportAppApprovalRequestTxt: label 'An Approval of Transport Requisition is canceled';
        RunWorkflowOnCancelTransportAppForApprovalCode: label 'RUNWORKFLOWONCANCELTransportAppFORAPPROVAL';
        OnSendMSACCOPINApprovalRequest: label 'Approval of MSACCO PIN Change Request';
        RunWorkflowOnSendMSACCOPINApprovalCode: label 'RUNWORKFLOWSENDMSACCOPINFORAPPROVAL';
        OnCancelMSACCOPINApprovalRequest: label 'An Approval of MSACCO PIN CHANGE is Cancelled';
        RunWorkflowOnCancelMSACCOPINRequestApprovalCode: label 'RUNWORKFLOWONCANCELMSACCOPINChangeFORAPPROVAL';
        OnSendMsaccoApplicationApprovalRequest: label 'Approval of MSACCO Application Request';
        RunWorkflowOnSendMsaccoApplicationApprovalCode: label 'RUNWORKFLOWSENDMSACCOAPPLICATIONFORAPPROVAL';
        OnCancelMsaccoAPPLICATIONApprovalRequest: label 'An Approval of MSACCO APPLICATION is Cancelled';
        RunWorkflowOnCancelMsaccoAPPLICATIONRequestApprovalCode: label 'RUNWORKFLOWONCANCELMSACCOAPPLICATIONFORAPPROVAL';
        OnSendTNeedAppApprovalRequestTxt: label 'Approval of Training Need Application is requested';
        RunWorkflowOnSendTNeedForApprovalCode: label 'RUNWORKFLOWONSENDTNeedAppFORAPPROVAL';
        OnCancelTNeedAppApprovalRequestTxt: label 'An Approval of Training Need Application is canceled';
        RunWorkflowOnCanceTNeedAppForApprovalCode: label 'RUNWORKFLOWONCANCELTNeedAppFORAPPROVAL';
        RunWorkflowOnCancelTNeedAppForApprovalCode: label 'RUNWORKFLOWONCANCELTNeedAppFORAPPROVAL';
        OnSendDisciplinaryAppApprovalRequestTxt: label 'Approval of Disciplinary Application is requested';
        RunWorkflowOnSendDisciplinaryForApprovalCode: label 'RUNWORKFLOWONSENDDisciplinaryAppFORAPPROVAL';
        OnCancelDisciplinaryAppApprovalRequestTxt: label 'An Approval of Disciplinary Application is canceled';
        RunWorkflowOnCancelDisciplinaryAppForApprovalCode: label 'RUNWORKFLOWONCANCELDisciplinaryAppFORAPPROVAL';
        OnSendDisciplinaryAppealAppApprovalRequestTxt: label 'Approval of Disciplinary Appeal Application is requested';
        RunWorkflowOnSendDisciplinaryAppealForApprovalCode: label 'RUNWORKFLOWONSENDDisciplinaryAppealAppFORAPPROVAL';
        OnCancelDisciplinaryAppealAppApprovalRequestTxt: label 'An Approval of Disciplinary Appeal Application is canceled';
        RunWorkflowOnCancelDisciplinaryAppealAppForApprovalCode: label 'RUNWORKFLOWONCANCELDisciplinaryAppealAppFORAPPROVAL';
        OnSendDisciplinaryWithdrawalAppApprovalRequestTxt: label 'Approval of Disciplinary Withdrawal Application is requested';
        RunWorkflowOnSendDisciplinaryWithdrawalForApprovalCode: label 'RUNWORKFLOWONSENDDisciplinaryWithdrawalAppFORAPPROVAL';
        OnCancelDisciplinaryWithdrawalAppApprovalRequestTxt: label 'An Approval of Disciplinary Withdrawal Application is canceled';
        RunWorkflowOnCancelDisciplinaryWithdrawalAppForApprovalCode: label 'RUNWORKFLOWONCANCELDisciplinaryWithdrawalAppFORAPPROVAL';
        OnSendAppraisalAppealAppApprovalRequestTxt: label 'Approval of Appraisal Appeal Application is requested';
        RunWorkflowOnSendAppraisalAppealForApprovalCode: label 'RUNWORKFLOWONSENDAppraisalAppealAppFORAPPROVAL';
        OnCancelAppraisalAppealAppApprovalRequestTxt: label 'An Approval of Appraisal Appeal Application is canceled';
        RunWorkflowOnCancelAppraisalAppealAppForApprovalCode: label 'RUNWORKFLOWONCANCELAppraisalAppealAppFORAPPROVAL';
        "****ReturnCollateral": label '***';
        OnSendCollatReturnApprovalRequestTxt: label 'Approval of Collateral Return Application is requested';
        RunWorkflowOnSendCollateReturnForApprovalCode: label 'RUNWORKFLOWONSENDCollatReturnFORAPPROVAL';
        OnCancelCollatReturnApprovalRequestTxt: label 'An Approval of Collateral Return Application is cancelled';
        RunWorkflowOnCancelCollatReturnForApprovalCode: label 'RUNWORKFLOWONCANCELCollateraReturnlFORAPPROVAL';
        RunWorkflowOnSendMPESAChangeTransactionsForApprovalCode: label 'RUNWORKFLOWONSENDM-PESAChangeTransactionsFORAPPROVAL';
        OnCancelMPESAChangeTransactionsApprovalRequestTxt: label 'An Approval of M-PESA Change Transactions is canceled';
        RunWorkflowOnCancelMPESAChangeTransactionsForApprovalCode: label 'RUNWORKFLOWONCANCELM-PESAChangeTransactionsFORAPPROVAL';
        OnSendMPESAChangeTransactionsApprovalRequestTxt: label 'Approval of M-PESA Change Transactions Application is requested';
        "*****Agency Banking**": label '********************';
        OnSendAgencyAppApprovalRequestTxt: label 'Approval of Agency Application is requested';
        OnCancelAgencyAppApprovalRequestTxt: label 'An Approval of Agency Application is canceled';
        RunWorkflowOnSendAgencyAppForApprovalCode: label 'RUNWORKFLOWONSENDAgencyAppFORAPPROVAL';
        RunWorkflowOnCancelAgencyAppForApprovalCode: label 'RUNWORKFLOWONCANCELAgencyAppFORAPPROVAL';
        "********Leave Application****": label '**************************';
        OnSendLeaveApprovalRequestTxt: label 'Approval of Leave Application is requested';
        OnCancelLeaveApprovalRequestTxt: label 'An Approval of Leave Application is canceled';
        RunWorkflowOnSendReversalEntryForApprovalCode: label 'RunWorkflowOnSendReversalEntryForApproval';
        OnSendReversalEntryApprovalRequestTxt: label 'An approval of Reversal entry is requested';
        RunWorkflowOnCancelReversalEntryForApprovalCode: label 'RunWorkflowOnCancelReversalEntryForApproval';
        OnCancelReversalEntryApprovalRequestTxt: label 'An approval request of reversal entry is canceled';
        ReversalEntry: Record "Reversal Entry";


    procedure CheckApprovalsWorkflowEnabled(var Variant: Variant): Boolean
    var
        RecRef: RecordRef;
        WorkflowEventHandling: Codeunit "Workflow Event Handling";
    begin
        RecRef.GetTable(Variant);
        case RecRef.Number of
            Database::"Payments Header":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendPaymentForApprovalCode));
            Database::"InterBank Transfers":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendInterbankForApprovalCode));
            Database::"Staff Claims Header":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendStaffClaimForApprovalCode));
            Database::"Staff Advance Header":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendStaffAdvanceForApprovalCode));
            Database::"Staff Advance Surrender Header":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendStaffAdvanceSurrenderForApprovalCode));
            Database::"Imprest Header":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendImprestForApprovalCode));
            Database::"Imprest Surrender Header":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendImprestSurrenderForApprovalCode));
            Database::"Overtime Claim Header":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendOvertimeForApprovalCode));
            Database::"Store Requistion Header":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendStoreRequisitionForApprovalCode));
            Database::"G/L Budget Name":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendBudgetForApprovalCode));
            Database::Workplan:
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendWorkplanForApprovalCode));
            Database::"Vote Transfer":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendVoteForApprovalCode));
            Database::"Asset Transfer":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendAssetTransferForApprovalCode));
            Database::"Payments Header Board":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendBoardPVForApprovalCode));

            //Cashier Transactions
            Database::"Cashier Transactions":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendCashierTRANSForApprovalCode));
            //Cashier Transactions
            //Cheque Clearence
            Database::"Cheque Clearence":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendChequeClearenceForApprovalCode));


            //TODO Database::"Document Exemptions Auth.":
            //   exit(CheckApprovalsWorkflowEnabledCode(Variant,RunWorkflowOnSendDocExForApprovalCode));
            //Salary Transactions
            Database::"Salary Header":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendSalaryTRANSForApprovalCode));
            //Salary Transactions

            //Bankers Cheques
            Database::"Bankers Cheque Application":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendBankersCForApprovalCode));
            //Bankers Cheques

            //Bank Cheques
            Database::"Cheque Book Application":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendBankCForApprovalCode));
            //Bank Cheques

            //Overdraft
            Database::"Over Draft Authorisation":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendODForApprovalCode));
            //Overdraft

            //Account Transfers
            Database::"Account Transfer Header":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendACTForApprovalCode));
            //Account Transfers

            //Inter Teller
            Database::"Treasury Cashier Transactions":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendTREASForApprovalCode));
            //Inter Teller

            //Investment
            Database::"Investment Header":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendINVForApprovalCode));
            //Investment

            //Cheque Receipts
            Database::"Cheque Receipts":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendCHQForApprovalCode));
            //Cheque Receipts

            //Member Application
            Database::"Member Application":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendMemberAppForApprovalCode)); //
                                                                                                             //Account Application
            Database::"Savings Account Application":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendAccountAppForApprovalCode)); //
                                                                                                              //Electronic Fund Transfer Application
            Database::"EFT Transfer Header":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendEFTAppForApprovalCode)); //
                                                                                                          //Standing Order Application
            Database::"Standing Order Header":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendSTOAppForApprovalCode)); //
                                                                                                          //Standing Order Control Application
            Database::"Standing Order Control":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendSTOCTLAppForApprovalCode)); //
                                                                                                             //Dividend Rate Application
            Database::"Dividend Simulation Header":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendDividendRateAppForApprovalCode)); //
                                                                                                                   //Account/Member deactivation or reactivation
            Database::"Reactivate/Deactivate Header":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendDRAppForApprovalCode)); //
                                                                                                         //Product Factory Application
            Database::"Product Factory Application":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendPFAAppForApprovalCode)); //
                                                                                                          //Loans
            Database::Loans:
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendLoanAppForApprovalCode));
            //Reversal Entry
            Database::"Reversal Entry":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendReversalEntryForApprovalCode));

            Database::"Document Exemptions Auth.":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendDocExForApprovalCode));
            //
            //Collateral
            Database::"Securities Register":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendCollateralForApprovalCode)); //
                                                                                                              //Collateral collection
            Database::"Securities Collection Register":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendCollateReturnForApprovalCode)); //
                                                                                                                 //Loans batch
            Database::"Loan Disbursement Header":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendLoanBatchForApprovalCode)); //
                                                                                                             //Interest Billing
            Database::"Interest Header":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendInterestBillingForApprovalCode)); //

            //M-PESA Change Transactions
            Database::"M-PESA Change Transactions":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendMPESAChangeTransactionsForApprovalCode)); //

            //Savings Interest Header
            Database::"Savings Interest Header":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendSavingsInterestHeaderForApprovalCode)); //
                                                                                                                         //End Year Transfer Header
            Database::"End Year Transfer Header":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendEndYearTransferHeaderForApprovalCode)); //
                                                                                                                         //ATM Applications
            Database::"ATM Applications":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendATMApplicationsForApprovalCode)); //
                                                                                                                   //ATM Linking Applications
            Database::"ATM Linking Applications":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendATMLinkingApplicationsForApprovalCode)); //
            //Recovery Header
            Database::"Recovery Header":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendRecoveryFromSavingsForApprovalCode)); //
                                                                                                                       //Checkoff
            Database::"Checkoff Header":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendCheckoffAppForApprovalCode)); //
                                                                                                               //Membership closure
            Database::"Membership closure":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendMembershipClosureAppForApprovalCode)); //
                                                                                                                        //Loan Reschedule
            Database::"Loan Rescheduling":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendLoanRescheduleAppForApprovalCode)); //
                                                                                                                     //Withdrawal Notice
            Database::"Member withdrawal Notice":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendWithdrawalNoticeAppForApprovalCode)); //
                                                                                                                       //Guaraton Substitution
            Database::"Guarantors Substitution":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendGuarantorSubstitutionAppForApprovalCode)); //
                                                                                                                            //Guarantor Recovery
            Database::"Loan Recovery Header":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendRecoveryHeaderAppForApprovalCode)); //
                                                                                                                     //Bonds
            Database::Bond:
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendBondAppForApprovalCode)); //
                                                                                                           //Sink Fund
            Database::"BBF Requisation Header":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendSinkFundAppForApprovalCode)); //
                                                                                                               //BDE Management
            Database::"BDE Management Header":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendBDEManagementAppForApprovalCode)); //
                                                                                                                    //Delegate Groups Applicationss
            Database::"Delegate Groups Applicationss":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendDelegateGroupsApplicationssForApprovalCode)); //
                                                                                                                               //Delegate Group Mem Retirements
            Database::"Delegate Group Mem Retirements":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendDelegateGroupMemRetirementsForApprovalCode)); //
                                                                                                                               //Delegates Payment
            Database::"Delegates Payment":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendDelegatesPaymentForApprovalCode)); //
                                                                                                                    //HR
                                                                                                                    //Employee Requisitions
            Database::"HR Employee Requisitions":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendEmployeeRequisitionAppForApprovalCode)); //

            //HR Leave Application
            //TODO Database::"HR Leave Application":
            // exit(CheckApprovalsWorkflowEnabledCode(Variant,RunWorkflowOnSendLeaveForApprovalCode)); //

            //HR Appraisal Appeal
            Database::"HR Appraissal Appeal":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendAppraisalAppealForApprovalCode)); //

            //HR Disciplinary Appeal
            Database::"HRDisciplinary Appeal":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendDisciplinaryAppealForApprovalCode)); //

            //HR Disciplinary Withdrawal
            Database::"HRDisciplinary Case Withdrawal":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendDisciplinaryWithdrawalForApprovalCode)); //


            //HR Training App Header
            Database::"HR Training App Header":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendTrainingForApprovalCode)); //
                                                                                                            //HR Training Needs
            Database::"HR Training Needs":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendTNeedForApprovalCode)); //
                                                                                                         //HR Transport Requisition Head
            Database::"HR Transport Requisition Head":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendTransportForApprovalCode)); //
                                                                                                             //HR Employee Transfer Header
            Database::"HR Employee Transfer Header":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendEmpTransferAppForApprovalCode)); //
                                                                                                                  //HR Jobs
            Database::"HR Jobs":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendJobAppForApprovalCode)); //
                                                                                                          //HR Leave Planner Header
            Database::"HR Leave Planner Header":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendPlannerAppForApprovalCode)); //
                                                                                                              //HR Employees
            Database::"HR Employees":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendEmployeeAppForApprovalCode)); //
                                                                                                               //HR Interns Requisition
            Database::"HR Interns Requisition":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendInternReqAppForApprovalCode)); //
                                                                                                                //  //HR Leave Application
                                                                                                                //  DATABASE::"HR Leave Application":
                                                                                                                //  EXIT(CheckApprovalsWorkflowEnabledCode(Variant,RunWorkflowOnSendLeaveForApprovalCode)); //HR Training Needs
                                                                                                                //end HR

            //HR Disciplinary cases
            Database::"HR Disciplinary Cases NCA":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendDisciplinaryForApprovalCode)); //

            //Staff loans
            Database::"prSalary Advance":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendStaffLoansForApprovalCode)); //RunWorkflowOnSendStaffLoansForApprovalCode

            // MSACCO
            Database::"M-SACCO Change PIN No":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendMSACCOPINApprovalCode));
            Database::"M-SACCO Applications":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendMsaccoApplicationApprovalCode));
            //agency
            Database::"Agent Applications Two":
                exit(CheckApprovalsWorkflowEnabledCode(Variant, RunWorkflowOnSendAgencyAppForApprovalCode)); //
                                                                                                             // MSACCO

            //leave
            Database::"HR Leave Application":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendLeaveForApprovalCode, Variant); //

            else
                Error(UnsupportedRecordTypeErr, RecRef.Caption);
        end;
    end;


    procedure CheckApprovalsWorkflowEnabledCode(var Variant: Variant; CheckApprovalsWorkflowTxt: Text): Boolean
    var
        RecRef: RecordRef;
        WorkflowEventHandling: Codeunit "Workflow Event Handling";
    begin
        begin
            if not WorkflowManagement.CanExecuteWorkflow(Variant, CheckApprovalsWorkflowTxt) then
                Error(NoWorkflowEnabledErr);
            exit(true);
        end;
    end;

    [IntegrationEvent(false, false)]

    procedure OnSendDocForApproval(var Variant: Variant)
    begin
        // MyOnSetStatusToPendingApproval(recre,Variant,false);
    end;

    [IntegrationEvent(false, false)]

    procedure OnCancelDocApprovalRequest(var Variant: Variant)
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Event Handling", 'OnAddWorkflowEventsToLibrary', '', false, false)]
    local procedure AddWorkflowEventsToLibrary()
    var
        WorkFlowEventHandling: Codeunit "Workflow Event Handling";
    begin
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendPaymentForApprovalCode, Database::"Payments Header", OnSendPaymentApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelPaymentForApprovalCode, Database::"Payments Header", OnCancelPaymentApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendInterbankForApprovalCode, Database::"InterBank Transfers", OnSendInterbankApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelInterbankForApprovalCode, Database::"InterBank Transfers", OnCancelInterbankApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendStaffClaimForApprovalCode, Database::"Staff Claims Header", OnSendStaffClaimApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelStaffClaimForApprovalCode, Database::"Staff Claims Header", OnCancelStaffClaimApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendStaffAdvanceForApprovalCode, Database::"Staff Advance Header", OnSendStaffAdvanceApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelStaffAdvanceForApprovalCode, Database::"Staff Advance Header", OnCancelStaffAdvanceApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendStaffAdvanceSurrenderForApprovalCode, Database::"Staff Advance Surrender Header", OnSendStaffAdvanceSurrenderApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelStaffAdvanceSurrenderForApprovalCode, Database::"Staff Advance Surrender Header", OnCancelStaffAdvanceSurrenderApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendImprestForApprovalCode, Database::"Imprest Header", OnSendImprestApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelImprestForApprovalCode, Database::"Imprest Header", OnCancelImprestApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendImprestSurrenderForApprovalCode, Database::"Imprest Surrender Header", OnSendImprestSurrenderApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelImprestSurrenderForApprovalCode, Database::"Imprest Surrender Header", OnCancelImprestSurrenderApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendStoreRequisitionForApprovalCode, Database::"Store Requistion Header", OnSendStoreRequisitionApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelStoreRequisitionForApprovalCode, Database::"Store Requistion Header", OnCancelStoreRequisitionApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendOvertimeForApprovalCode, Database::"Overtime Claim Header", OnSendOvertimeApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelOvertimeForApprovalCode, Database::"Overtime Claim Header", OnCancelOvertimeApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendBudgetForApprovalCode, Database::"G/L Budget Name", OnSendBudgetApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelBudgetForApprovalCode, Database::"G/L Budget Name", OnCancelBudgetApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendWorkplanForApprovalCode, Database::Workplan, OnSendWorkplanApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelWorkplanForApprovalCode, Database::Workplan, OnCancelWorkplanApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendVoteForApprovalCode, Database::"Vote Transfer", OnSendVoteApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelVoteForApprovalCode, Database::"Vote Transfer", OnCancelVoteApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendAssetTransferForApprovalCode, Database::"Asset Transfer", OnSendAssetTransferApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelAssetTransferForApprovalCode, Database::"Asset Transfer", OnCancelAssetTransferApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendAssetTransferForApprovalCode, Database::"Payments Header Board", OnSendBoardPVApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelAssetTransferForApprovalCode, Database::"Payments Header Board", OnCancelBoardPVApprovalRequestTxt, 0, false);
        //Cashier Transactions
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendCashierTRANSForApprovalCode, Database::"Cashier Transactions", OnSendCashierTRANSApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelCashierTRANSForApprovalCode, Database::"Cashier Transactions", OnCancelCashierTRANSApprovalRequestTxt, 0, false);
        //Cashier Transactions
        //Cheque Clearence \

        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendChequeClearenceForApprovalCode, Database::"Cheque Clearence", OnSendChequeClearenceApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelChequeClearenceForApprovalCode, Database::"Cheque Clearence", OnCancelChequeClearenceApprovalRequestTxt, 0, false);

        //Salary Transactions
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendSalaryTRANSForApprovalCode, Database::"Salary Header", OnSendSalaryTRANSApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelSalaryTRANSForApprovalCode, Database::"Salary Header", OnCancelSalaryTRANSApprovalRequestTxt, 0, false);
        //Salary Transactions

        //bankers Cheque
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendBankersCForApprovalCode, Database::"Bankers Cheque Application", OnSendBankersCApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelBankersCForApprovalCode, Database::"Bankers Cheque Application", OnCancelBankersCApprovalRequestTxt, 0, false);
        //bankers Cheque


        //bank Cheque
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendBankCForApprovalCode, Database::"Cheque Book Application", OnSendBankCApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelBankCForApprovalCode, Database::"Cheque Book Application", OnCancelBankCApprovalRequestTxt, 0, false);
        //bank Cheque

        //Overdraft
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendODForApprovalCode, Database::"Over Draft Authorisation", OnSendODApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelODForApprovalCode, Database::"Over Draft Authorisation", OnCancelODApprovalRequestTxt, 0, false);
        //Overdraft

        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendDocExForApprovalCode, Database::"Document Exemptions Auth.", OnSendDocExApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelDocExForApprovalCode, Database::"Document Exemptions Auth.", OnCancelDocExApprovalRequestTxt, 0, false);



        //Account Transfers
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendACTForApprovalCode, Database::"Account Transfer Header", OnSendACTApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelACTForApprovalCode, Database::"Account Transfer Header", OnCancelACTApprovalRequestTxt, 0, false);
        //Account Transfers

        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendDocExForApprovalCode, Database::"Document Exemptions Auth.", OnSendDocExApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelDocExForApprovalCode, Database::"Document Exemptions Auth.", OnCancelDocExApprovalRequestTxt, 0, false);

        //Inter Teller
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendTREASForApprovalCode, Database::"Treasury Cashier Transactions", OnSendTREASApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelTREASForApprovalCode, Database::"Treasury Cashier Transactions", OnCancelTREASApprovalRequestTxt, 0, false);
        //Inter Teller

        //Investments
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendINVForApprovalCode, Database::"Investment Header", OnSendINVApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelINVForApprovalCode, Database::"Investment Header", OnCancelINVApprovalRequestTxt, 0, false);
        //Investments

        //Cheque Receipts
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendCHQForApprovalCode, Database::"Cheque Receipts", OnSendCHQApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelCHQForApprovalCode, Database::"Cheque Receipts", OnCancelCHQApprovalRequestTxt, 0, false);
        //Cheque Receipts

        //Member Application
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendMemberAppForApprovalCode, Database::"Member Application", OnSendMemberAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelMemberAppForApprovalCode, Database::"Member Application", OnCancelMemberAppApprovalRequestTxt, 0, false); //
                                                                                                                                     //response


        //Account Application
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendAccountAppForApprovalCode, Database::"Savings Account Application", OnSendAccountAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelAccountAppForApprovalCode, Database::"Savings Account Application", OnCancelAccountAppApprovalRequestTxt, 0, false); //
        //member appli
        //Account Application
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendMemberAppForApprovalCode, Database::"member Application", OnSendMemberAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelMemberAppForApprovalCode, Database::"member Application", OnCancelMemberAppApprovalRequestTxt, 0, false);
        //member app
        //Electronic Fund Transfer Application
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendEFTAppForApprovalCode, Database::"EFT Transfer Header", OnSendEFTAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelEFTAppForApprovalCode, Database::"EFT Transfer Header", OnCancelEFTAppApprovalRequestTxt, 0, false); //
        //Standing Order Application
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendSTOAppForApprovalCode, Database::"Standing Order Header", OnSendSTOAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelSTOAppForApprovalCode, Database::"Standing Order Header", OnCancelSTOAppApprovalRequestTxt, 0, false); //
        //Standing Order Stoppage Application
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendSTOCTLAppForApprovalCode, Database::"Standing Order Control", OnSendSTOCTLAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelSTOCTLAppForApprovalCode, Database::"Standing Order Control", OnCancelSTOCTLAppApprovalRequestTxt, 0, false); //
        //Dividend Rate Application
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendDividendRateAppForApprovalCode, Database::"Dividend Simulation Header", OnSendDividendRateAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelDividendRateAppForApprovalCode, Database::"Dividend Simulation Header", OnCancelDividendRateAppApprovalRequestTxt, 0, false);
        //Account/Member deactivation or reactivation
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendDRAppForApprovalCode, Database::"Reactivate/Deactivate Header", OnSendDRAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelDRAppForApprovalCode, Database::"Reactivate/Deactivate Header", OnCancelDRAppApprovalRequestTxt, 0, false);
        //Product Factory Application
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendPFAAppForApprovalCode, Database::"Product Factory Application", OnSendPFAAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelPFAAppForApprovalCode, Database::"Product Factory Application", OnCancelPFAAppApprovalRequestTxt, 0, false);
        //Loans
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendLoanAppForApprovalCode, Database::Loans, OnSendLoanAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelLoanAppForApprovalCode, Database::Loans, OnCancelLoanAppApprovalRequestTxt, 0, false); //
        //reversal entry
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendReversalEntryForApprovalCode, Database::"Reversal Entry", OnSendReversalEntryApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelReversalEntryForApprovalCode, Database::"Reversal Entry", OnCancelReversalEntryApprovalRequestTxt, 0, false);
        //M-PESA Change Transactions
        WorkFlowEventHandling.AddEventToLibrary(

        RunWorkflowOnSendMPESAChangeTransactionsForApprovalCode, Database::"M-PESA Change Transactions", OnSendMPESAChangeTransactionsApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelMPESAChangeTransactionsForApprovalCode, Database::"M-PESA Change Transactions", OnCancelMPESAChangeTransactionsApprovalRequestTxt, 0, false); //

        //Collateral
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendCollateralForApprovalCode, Database::"Securities Register", OnSendCollateralApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelCollateralForApprovalCode, Database::"Securities Register", OnCancelCollateralApprovalRequestTxt, 0, false); //

        //Collaterals collection
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendCollateReturnForApprovalCode, Database::"Securities Collection Register", OnSendCollatReturnApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelCollatReturnForApprovalCode, Database::"Securities Collection Register", OnCancelCollatReturnApprovalRequestTxt, 0, false); //
        //Loan Batches
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendLoanBatchForApprovalCode, Database::"Loan Disbursement Header", OnSendLoanBatchApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelLoanBatchForApprovalCode, Database::"Loan Disbursement Header", OnCancelLoanBatchApprovalRequestTxt, 0, false); //

        ////INTEREST BILLING
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendInterestBillingForApprovalCode, Database::"Interest Header", OnSendInterestBillingApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelInterestBillingForApprovalCode, Database::"Interest Header", OnCancelInterestBillingApprovalRequestTxt, 0, false); //

        ////Savings Interest Header
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendSavingsInterestHeaderForApprovalCode, Database::"Savings Interest Header", OnSendSavingsInterestHeaderApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelSavingsInterestHeaderForApprovalCode, Database::"Savings Interest Header", OnCancelSavingsInterestHeaderApprovalRequestTxt, 0, false); //
        //End Year Transfer Header
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendEndYearTransferHeaderForApprovalCode, Database::"End Year Transfer Header", OnSendEndYearTransferHeaderApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelEndYearTransferHeaderForApprovalCode, Database::"End Year Transfer Header", OnCancelEndYearTransferHeaderApprovalRequestTxt, 0, false); //

        //ATM Applications
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendATMApplicationsForApprovalCode, Database::"ATM Applications", OnSendATMApplicationsApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelATMApplicationsForApprovalCode, Database::"ATM Applications", OnCancelATMApplicationsApprovalRequestTxt, 0, false); //
        //ATM Linking Applications
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendATMLinkingApplicationsForApprovalCode, Database::"ATM Linking Applications", OnSendATMLinkingApplicationsApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelATMLinkingApplicationsForApprovalCode, Database::"ATM Linking Applications", OnCancelATMLinkingApplicationsApprovalRequestTxt, 0, false); //
        //Recovery Header
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendRecoveryFromSavingsForApprovalCode, Database::"Recovery Header", OnSendRecoveryFromSavingsApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelRecoveryFromSavingsForApprovalCode, Database::"Recovery Header", OnCancelRecoveryFromSavingsApprovalRequestTxt, 0, false); //


        //Checkoff
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendCheckoffAppForApprovalCode, Database::"Checkoff Header", OnSendCheckoffAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelCheckoffAppForApprovalCode, Database::"Checkoff Header", OnCancelCheckoffAppApprovalRequestTxt, 0, false); //

        //Guarantor Substitution
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendGuarantorSubstitutionAppForApprovalCode, Database::"Guarantors Substitution", OnSendGuarantorSubstitutionApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelGuarantorSubstitutionAppForApprovalCode, Database::"Guarantors Substitution", OnCancelGuarantorSubstitutionAppApprovalRequestTxt, 0, false); //


        //Membership Closure
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendMembershipClosureAppForApprovalCode, Database::"Membership closure", OnSendMembershipClosureAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelMembershipClosureAppForApprovalCode, Database::"Membership closure", OnCancelMembershipClosureAppApprovalRequestTxt, 0, false); //

        //Loan Rescheduling
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendLoanRescheduleAppForApprovalCode, Database::"Loan Rescheduling", OnSendLoanRescheduleAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelLoanRescheduleAppForApprovalCode, Database::"Loan Rescheduling", OnCancelLoanRescheduleAppApprovalRequestTxt, 0, false); //

        //Withrawal Notice
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendWithdrawalNoticeAppForApprovalCode, Database::"Member withdrawal Notice", OnSendWithdrawalNoticeAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelWithdrawalNoticeAppForApprovalCode, Database::"Member withdrawal Notice", OnCancelWithdrawalNoticeAppApprovalRequestTxt, 0, false); //

        //Loan Recovery
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendRecoveryHeaderAppForApprovalCode, Database::"Loan Recovery Header", OnSendRecoveryHeaderApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelRecoveryHeaderAppForApprovalCode, Database::"Loan Recovery Header", OnCancelRecoveryHeaderAppApprovalRequestTxt, 0, false); //

        //Bond
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendBondAppForApprovalCode, Database::Bond, OnSendBondApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelBondAppForApprovalCode, Database::Bond, OnCancelBondAppApprovalRequestTxt, 0, false); //

        //Sink Funds
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendSinkFundAppForApprovalCode, Database::"BBF Requisation Header", OnSendSinkFundApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelSinkFundAppForApprovalCode, Database::"BBF Requisation Header", OnCancelSinkFundAppApprovalRequestTxt, 0, false); //

        //BDE Management
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendBDEManagementAppForApprovalCode, Database::"BDE Management Header", OnSendBDEManagementApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelBDEManagementAppForApprovalCode, Database::"BDE Management Header", OnCancelBDEManagementAppApprovalRequestTxt, 0, false); //
        //
        //Delegate Groups Applicationss
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendDelegateGroupsApplicationssForApprovalCode, Database::"Delegate Groups Applicationss", OnSendDelegateGroupsApplicationssApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelDelegateGroupsApplicationssForApprovalCode, Database::"Delegate Groups Applicationss", OnCancelDelegateGroupsApplicationssApprovalRequestTxt, 0, false); //
        //Delegate Group Mem Retirements
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendDelegateGroupMemRetirementsForApprovalCode, Database::"Delegate Group Mem Retirements", OnSendDelegateGroupMemRetirementsApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelDelegateGroupMemRetirementsForApprovalCode, Database::"Delegate Group Mem Retirements", OnCancelDelegateGroupMemRetirementsApprovalRequestTxt, 0, false); //
        //Delegates Payment
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendDelegatesPaymentForApprovalCode, Database::"Delegates Payment", OnSendDelegatesPaymentApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelDelegatesPaymentForApprovalCode, Database::"Delegates Payment", OnCancelDelegatesPaymentApprovalRequestTxt, 0, false); //
        //HR
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendEmployeeRequisitionAppForApprovalCode, Database::"HR Employee Requisitions", OnSendlEmployeeRequisitionAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelEmployeeRequisitionAppForApprovalCode, Database::"HR Employee Requisitions", OnCancelEmployeeRequisitionAppApprovalRequestTxt, 0, false); //
        // //leave
        // WorkFlowEventHandling.AddEventToLibrary(
        // RunWorkflowOnSendLeaveForApprovalCode,DATABASE::"HR Leave Application",OnSendleaveAppApprovalRequestTxt,0,FALSE);
        // WorkFlowEventHandling.AddEventToLibrary(
        // RunWorkflowOnCancelleaveAppForApprovalCode,DATABASE::"HR Leave Application",OnCancelleaveAppApprovalRequestTxt,0,FALSE); //

        //Appraisal Appeal
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendAppraisalAppealForApprovalCode, Database::"HR Appraissal Appeal", OnSendAppraisalAppealAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelAppraisalAppealAppForApprovalCode, Database::"HR Appraissal Appeal", OnCancelAppraisalAppealAppApprovalRequestTxt, 0, false); //


        //Disciplinary Appeal
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendDisciplinaryAppealForApprovalCode, Database::"HRDisciplinary Appeal", OnSendDisciplinaryAppealAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelDisciplinaryAppealAppForApprovalCode, Database::"HRDisciplinary Appeal", OnCancelDisciplinaryAppealAppApprovalRequestTxt, 0, false); //

        //Disciplinary Withdrawal
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendDisciplinaryWithdrawalForApprovalCode, Database::"HRDisciplinary Case Withdrawal", OnSendDisciplinaryWithdrawalAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelDisciplinaryWithdrawalAppForApprovalCode, Database::"HRDisciplinary Case Withdrawal", OnCancelDisciplinaryWithdrawalAppApprovalRequestTxt, 0, false); //

        //Disciplinary
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendDisciplinaryForApprovalCode, Database::"HR Disciplinary Cases NCA", OnSendDisciplinaryAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelDisciplinaryAppForApprovalCode, Database::"HR Disciplinary Cases NCA", OnCancelDisciplinaryAppApprovalRequestTxt, 0, false); //

        //staff loans
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendStaffLoansForApprovalCode, Database::"prSalary Advance", OnSendStaffLoanAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelStaffLoanAppForApprovalCode, Database::"prSalary Advance", OnCancelStaffLoanAppApprovalRequestTxt, 0, false); //

        //Training Need
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendTNeedForApprovalCode, Database::"HR Training Needs", OnSendTNeedAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelTNeedAppForApprovalCode, Database::"HR Training Needs", OnCancelTNeedAppApprovalRequestTxt, 0, false); //

        //training
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendTrainingForApprovalCode, Database::"HR Training App Header", OnSendTrainingAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelTrainingAppForApprovalCode, Database::"HR Training App Header", OnCancelTrainingAppApprovalRequestTxt, 0, false); //
        //Transport
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendTransportForApprovalCode, Database::"HR Transport Requisition Head", OnSendTransportAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelTransportAppForApprovalCode, Database::"HR Transport Requisition Head", OnCancelTransportAppApprovalRequestTxt, 0, false); //
        //EmpTransfer
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendEmpTransferAppForApprovalCode, Database::"HR Employee Transfer Header", OnSendEmpTransferAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelEmpTransferAppForApprovalCode, Database::"HR Employee Transfer Header", OnCancelEmpTransferAppApprovalRequestTxt, 0, false); //

        //Jobs
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendJobAppForApprovalCode, Database::"HR Jobs", OnSendJobAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelJobAppForApprovalCode, Database::"HR Jobs", OnCancelJobAppApprovalRequestTxt, 0, false); //

        //Planner
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendPlannerAppForApprovalCode, Database::"HR Leave Planner Header", OnSendPlannerAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelPlannerAppForApprovalCode, Database::"HR Leave Planner Header", OnCancelPlannerAppApprovalRequestTxt, 0, false); //

        //HR Employees  DATABASE::"HR Employees":
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendEmployeeAppForApprovalCode, Database::"HR Employees", OnSendEmployeeAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelEmployeeAppForApprovalCode, Database::"HR Employees", OnCancelEmployeeAppApprovalRequestTxt, 0, false); //

        //HR Interns Requisition  DATABASE::"HR Interns Requisition":
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendInternReqAppForApprovalCode, Database::"HR Interns Requisition", OnSendInternReqAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelInternReqAppForApprovalCode, Database::"HR Interns Requisition", OnCancelInternReqAppApprovalRequestTxt, 0, false); //

        //HR End
        // MSACCO

        // MSACCO PIN Change DATABASE::"M-SACCO Change PIN No":

        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendMSACCOPINApprovalCode, Database::"M-SACCO Change PIN No", OnSendMSACCOPINApprovalRequest, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelMSACCOPINRequestApprovalCode, Database::"M-SACCO Change PIN No", OnCancelMSACCOPINApprovalRequest, 0, false); //

        // MSACCO Applications DATABASE::"M-SACCO Applications":

        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendMsaccoApplicationApprovalCode, Database::"M-SACCO Applications", OnSendMsaccoApplicationApprovalRequest, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelMsaccoAPPLICATIONRequestApprovalCode, Database::"M-SACCO Applications", OnCancelMsaccoAPPLICATIONApprovalRequest, 0, false); //

        //agent app
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendAgencyAppForApprovalCode, Database::"Agent Applications Two", OnSendAgencyAppApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelAgencyAppForApprovalCode, Database::"Agent Applications Two", OnCancelAgencyAppApprovalRequestTxt, 0, false); //
        // MSACCO

        //leave Application
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnSendLeaveForApprovalCode, Database::"HR Leave Application", OnSendLeaveApprovalRequestTxt, 0, false);
        WorkFlowEventHandling.AddEventToLibrary(
        RunWorkflowOnCancelleaveAppForApprovalCode, Database::"HR Leave Application", OnCancelleaveAppApprovalRequestTxt, 0, false); //
    end;

    local procedure RunWorkflowOnSendApprovalRequestCode(): Code[128]
    begin
        exit(UpperCase('RunWorkflowOnSendApprovalRequest'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Codeunit", 'OnSendDocForApproval', '', false, false)]

    procedure RunWorkflowOnSendApprovalRequest(var Variant: Variant)
    var
        RecRef: RecordRef;
    begin
        RecRef.GetTable(Variant);

        case RecRef.Number of
            Database::"Payments Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendPaymentForApprovalCode, Variant);
            Database::"InterBank Transfers":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendInterbankForApprovalCode, Variant);
            Database::"Staff Claims Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendStaffClaimForApprovalCode, Variant);
            Database::"Staff Advance Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendStaffAdvanceForApprovalCode, Variant);
            Database::"Staff Advance Surrender Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendStaffAdvanceSurrenderForApprovalCode, Variant);
            Database::"Imprest Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendImprestForApprovalCode, Variant);
            Database::"Imprest Surrender Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendImprestSurrenderForApprovalCode, Variant);
            Database::"Store Requistion Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendStoreRequisitionForApprovalCode, Variant);
            Database::"Overtime Claim Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendOvertimeForApprovalCode, Variant);
            Database::"G/L Budget Name":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendBudgetForApprovalCode, Variant);
            Database::Workplan:
                WorkflowManagement.HandleEvent(RunWorkflowOnSendWorkplanForApprovalCode, Variant);
            Database::"Vote Transfer":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendVoteForApprovalCode, Variant);
            Database::"Asset Transfer":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendAssetTransferForApprovalCode, Variant);
            Database::"Payments Header Board":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendBoardPVForApprovalCode, Variant);

            //Cashier Transactions
            Database::"Cashier Transactions":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendCashierTRANSForApprovalCode, Variant);
            //end Cashier Transactions
            //Cheque Clearence
            Database::"Cheque Clearence":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendChequeClearenceForApprovalCode, Variant);

            //TODO Database::"Document Exemptions Auth.":
            //   WorkflowManagement.HandleEvent(RunWorkflowOnSendDocExForApprovalCode,Variant);

            //Salary Transactions
            Database::"Salary Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendSalaryTRANSForApprovalCode, Variant);
            //Salary Transactions

            //bankers Cheque
            Database::"Bankers Cheque Application":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendBankersCForApprovalCode, Variant);
            //bankers Cheque

            //bank Cheque
            Database::"Cheque Book Application":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendBankCForApprovalCode, Variant);
            //bank Cheque

            //Overdraft
            Database::"Over Draft Authorisation":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendODForApprovalCode, Variant);
            //Overdraft

            //Account Transfers
            Database::"Account Transfer Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendACTForApprovalCode, Variant);
            //Account Transfers

            //Inter Teller
            Database::"Treasury Cashier Transactions":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendTREASForApprovalCode, Variant);
            //Inter Teller

            //Investments
            Database::"Investment Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendINVForApprovalCode, Variant);
            //Investments

            //Cheque receipts
            Database::"Cheque Receipts":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendCHQForApprovalCode, Variant);
            //Cheque receipts

            //Member Application
            Database::"Member Application":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendMemberAppForApprovalCode, Variant); //
            //Account Application
            Database::"Savings Account Application":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendAccountAppForApprovalCode, Variant); //
            //Electronic Fund Transfer Application
            Database::"EFT Transfer Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendEFTAppForApprovalCode, Variant); //
            //Standing Order Application
            Database::"Standing Order Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendSTOAppForApprovalCode, Variant); //
            //Standing Order Control Application
            Database::"Standing Order Control":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendSTOCTLAppForApprovalCode, Variant); //
            //Dividend Rate Application
            Database::"Dividend Simulation Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendDividendRateAppForApprovalCode, Variant); //
            //Account/Member deactivation or reactivation
            Database::"Reactivate/Deactivate Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendDRAppForApprovalCode, Variant); //
            //Product Factory Application
            Database::"Product Factory Application":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendPFAAppForApprovalCode, Variant); //
            //Loans
            Database::Loans:
                WorkflowManagement.HandleEvent(RunWorkflowOnSendLoanAppForApprovalCode, Variant); //
                                                                                                  //reversal entry
            Database::"Reversal Entry":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendReversalEntryForApprovalCode, Variant); //
            //Collateral
            Database::"Securities Register":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendCollateralForApprovalCode, Variant); //
                                                                                                     //Collateral collection

            Database::"Securities Collection Register":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendCollateReturnForApprovalCode, Variant); //

            //Loan batch
            Database::"Loan Disbursement Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendLoanBatchForApprovalCode, Variant); //

            //INTEREST BILLING
            Database::"Interest Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendInterestBillingForApprovalCode, Variant); //
                                                                                                          //M-PESA Change Transactions
            Database::"M-PESA Change Transactions":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendMPESAChangeTransactionsForApprovalCode, Variant); //

            //Savings Interest Header
            Database::"Savings Interest Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendSavingsInterestHeaderForApprovalCode, Variant); //
                                                                                                                //End Year Transfer Header
            Database::"End Year Transfer Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendEndYearTransferHeaderForApprovalCode, Variant); //

            //ATM Applications
            Database::"ATM Applications":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendATMApplicationsForApprovalCode, Variant); //
                                                                                                          //ATM Linking Applications
            Database::"ATM Linking Applications":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendATMLinkingApplicationsForApprovalCode, Variant); //
                                                                                                                 //Recovery Header
            Database::"Recovery Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendRecoveryFromSavingsForApprovalCode, Variant); //
                                                                                                              //Checkoff
            Database::"Checkoff Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendCheckoffAppForApprovalCode, Variant); //
                                                                                                      //Membership Closure
            Database::"Membership closure":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendMembershipClosureAppForApprovalCode, Variant); //
                                                                                                               //Loan Rescheduling
            Database::"Loan Rescheduling":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendLoanRescheduleAppForApprovalCode, Variant);

            Database::"Document Exemptions Auth.":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendDocExForApprovalCode, Variant);

            //Withdrawal Notice
            Database::"Member withdrawal Notice":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendWithdrawalNoticeAppForApprovalCode, Variant); //

            //Guarantor Substitution
            Database::"Guarantors Substitution":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendGuarantorSubstitutionAppForApprovalCode, Variant); //

            //Loan Recovery
            Database::"Loan Recovery Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendRecoveryHeaderAppForApprovalCode, Variant); //
                                                                                                            //Bond
            Database::Bond:
                WorkflowManagement.HandleEvent(RunWorkflowOnSendBondAppForApprovalCode, Variant); //

            //Sink Fund
            Database::"BBF Requisation Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendSinkFundAppForApprovalCode, Variant); //

            //BDE Management
            Database::"BDE Management Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendBDEManagementAppForApprovalCode, Variant); //

            //Delegate Groups Applicationss
            Database::"Delegate Groups Applicationss":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendDelegateGroupsApplicationssForApprovalCode, Variant); //
                                                                                                                      //Delegate Group Mem Retirements
            Database::"Delegate Group Mem Retirements":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendDelegateGroupMemRetirementsForApprovalCode, Variant); //
                                                                                                                      //Delegates Payment
            Database::"Delegates Payment":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendDelegatesPaymentForApprovalCode, Variant); //

            //HR
            //EmployeeRequisition
            Database::"HR Employee Requisitions":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendEmployeeRequisitionAppForApprovalCode, Variant); //

            //leave
            //TODO Database::"HR Leave Application":
            //    WorkflowManagement.HandleEvent(RunWorkflowOnSendLeaveForApprovalCode,Variant); //


            //Appraisal appeal
            Database::"HR Appraissal Appeal":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendAppraisalAppealForApprovalCode, Variant); //

            //Disciplinary appeal
            Database::"HRDisciplinary Appeal":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendDisciplinaryAppealForApprovalCode, Variant); //

            //Disciplinary withdrawal
            Database::"HRDisciplinary Case Withdrawal":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendDisciplinaryWithdrawalForApprovalCode, Variant); //

            //Disciplinary
            Database::"HR Disciplinary Cases NCA":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendDisciplinaryForApprovalCode, Variant); //

            //Staff Loan
            Database::"prSalary Advance":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendStaffLoansForApprovalCode, Variant); //

            //training
            Database::"HR Training App Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendTrainingForApprovalCode, Variant); //

            //Training Need
            Database::"HR Training Needs":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendTNeedForApprovalCode, Variant); //


            //Transport
            Database::"HR Transport Requisition Head":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendTransportForApprovalCode, Variant); //

            //EmpTransfer
            Database::"HR Employee Transfer Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendEmpTransferAppForApprovalCode, Variant); //


            //Jobs
            Database::"HR Jobs":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendJobAppForApprovalCode, Variant); //

            //Planner
            Database::"HR Leave Planner Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendPlannerAppForApprovalCode, Variant); //

            //HR Employees  DATABASE::"HR Employees":
            Database::"HR Employees":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendEmployeeAppForApprovalCode, Variant); //

            //HR Interns Requisition  DATABASE::"HR Interns Requisition":
            Database::"HR Interns Requisition":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendInternReqAppForApprovalCode, Variant); //

            //HR End

            // MSACCO

            // M-SACCO Change PIN No  DATABASE::"M-SACCO Change PIN No":
            Database::"M-SACCO Change PIN No":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendMSACCOPINApprovalCode, Variant); //

            // M-SACCO Applications DATABASE::"M-SACCO Applications":
            Database::"M-SACCO Applications":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendMsaccoApplicationApprovalCode, Variant); //

            //Agent app
            Database::"Agent Applications Two":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendAgencyAppForApprovalCode, Variant); //

            // MSACCO

            //leave application
            Database::"HR Leave Application":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendLeaveForApprovalCode, Variant); //

            else
                Error(UnsupportedRecordTypeErr, RecRef.Caption);
        end;
        //  MyOnSetStatusToPendingApproval(RecRef, Variant, Variant)
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Custom Approvals Codeunit", 'OnCancelDocApprovalRequest', '', false, false)]

    procedure RunWorkflowOnCancelApprovalRequest(var Variant: Variant)
    var
        RecRef: RecordRef;
    begin
        RecRef.GetTable(Variant);
        case RecRef.Number of
            Database::"Payments Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelPaymentForApprovalCode, Variant);
            Database::"InterBank Transfers":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelInterbankForApprovalCode, Variant);
            Database::"Staff Claims Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelStaffClaimForApprovalCode, Variant);
            Database::"Staff Advance Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelStaffAdvanceForApprovalCode, Variant);
            Database::"Staff Advance Surrender Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelStaffAdvanceSurrenderForApprovalCode, Variant);
            Database::"Imprest Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelImprestForApprovalCode, Variant);
            Database::"Imprest Surrender Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelImprestSurrenderForApprovalCode, Variant);
            Database::"Store Requistion Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelStoreRequisitionForApprovalCode, Variant);
            Database::"Overtime Claim Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelOvertimeForApprovalCode, Variant);
            Database::"G/L Budget Name":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelBudgetForApprovalCode, Variant);
            Database::Workplan:
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelWorkplanForApprovalCode, Variant);
            Database::"Vote Transfer":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelVoteForApprovalCode, Variant);
            Database::"Asset Transfer":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelAssetTransferForApprovalCode, Variant);
            Database::"Payments Header Board":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelBoardPVForApprovalCode, Variant);
            //Cashier Transaction
            Database::"Cashier Transactions":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelCashierTRANSForApprovalCode, Variant);
            //Cashier Transaction
            //Cheque Clearence
            Database::"Cheque Clearence":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelChequeClearenceForApprovalCode, Variant);

            //Salary Transaction
            Database::"Salary Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelSalaryTRANSForApprovalCode, Variant);
            //Salary Transaction

            //Bankers Cheque
            Database::"Bankers Cheque Application":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelBankersCForApprovalCode, Variant);
            //Bankers Cheque

            //Bank Cheque
            Database::"Cheque Book Application":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelBankCForApprovalCode, Variant);
            //Bank Cheque
            //TODO Database::"Document Exemptions Auth.":
            //   WorkflowManagement.HandleEvent(RunWorkflowOnCancelDocExForApprovalCode,Variant);

            //Overdraft
            Database::"Over Draft Authorisation":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelODForApprovalCode, Variant);
            //Overdraft

            //Account Transfer
            Database::"Account Transfer Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelACTForApprovalCode, Variant);
            //Account Transfer

            //Inter Teller
            Database::"Treasury Cashier Transactions":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelTREASForApprovalCode, Variant);
            //Inter Teller

            //Investments
            Database::"Investment Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelINVForApprovalCode, Variant);
            //Investments

            //Cheque receipts
            Database::"Cheque Receipts":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelCHQForApprovalCode, Variant);
            //Cheque receipts

            //Member Application
            Database::"Member Application":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelMemberAppForApprovalCode, Variant); //
            //Account Application
            Database::"Savings Account Application":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelAccountAppForApprovalCode, Variant); //
            //Electronic Fund Transfer Application
            Database::"EFT Transfer Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelEFTAppForApprovalCode, Variant); //
            //Standing Order Application
            Database::"Standing Order Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelSTOAppForApprovalCode, Variant); //
            //Standing Order Control Application
            Database::"Standing Order Control":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelSTOCTLAppForApprovalCode, Variant); //
            //Dividend Rate Application
            Database::"Dividend Simulation Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendDividendRateAppForApprovalCode, Variant); //
            //Account/Member deactivation or reactivation
            Database::"Reactivate/Deactivate Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendDRAppForApprovalCode, Variant); //
            //Product Factory Application
            Database::"Product Factory Application":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendPFAAppForApprovalCode, Variant); //
            //Loan
            Database::Loans:
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelLoanAppForApprovalCode, Variant); //
                                                                                                    //reversal entry
            Database::"Reversal Entry":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelReversalEntryForApprovalCode, Variant);
            //Collateral
            Database::"Securities Register":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelCollateralForApprovalCode, Variant); //
                                                                                                       //Loan batch
            Database::"Loan Disbursement Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelLoanBatchForApprovalCode, Variant); //

            //Collateral collection
            Database::"Securities Collection Register":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelCollatReturnForApprovalCode, Variant); //

            //INTEREST BILLING
            Database::"Interest Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelInterestBillingForApprovalCode, Variant); //
                                                                                                            //M-PESA Change Transactions
            Database::"M-PESA Change Transactions":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelInterestBillingForApprovalCode, Variant); //

            //Savings Interest Header
            Database::"Savings Interest Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelSavingsInterestHeaderForApprovalCode, Variant); //
                                                                                                                  //End Year Transfer Header
            Database::"End Year Transfer Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelEndYearTransferHeaderForApprovalCode, Variant); //

            //ATM Applications
            Database::"ATM Applications":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelATMApplicationsForApprovalCode, Variant); //
                                                                                                            //ATM Linking Applications
            Database::"ATM Linking Applications":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelATMLinkingApplicationsForApprovalCode, Variant); //
            //Recovery Header
            Database::"Recovery Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelRecoveryFromSavingsForApprovalCode, Variant); //

            //Checkoff
            Database::"Checkoff Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelCheckoffAppForApprovalCode, Variant); //
                                                                                                        //Membership Closure
            Database::"Membership closure":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelMembershipClosureAppForApprovalCode, Variant); //
                                                                                                                 //Loan Rescheduling
            Database::"Loan Rescheduling":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelLoanRescheduleAppForApprovalCode, Variant); //
                                                                                                              //Withdrawal Notice
            Database::"Member withdrawal Notice":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelWithdrawalNoticeAppForApprovalCode, Variant); //
            //Guarantor Substitution
            Database::"Guarantors Substitution":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelGuarantorSubstitutionAppForApprovalCode, Variant); //
            //Loan Recovery
            Database::"Loan Recovery Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelRecoveryHeaderAppForApprovalCode, Variant); //

            Database::"Document Exemptions Auth.":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelDocExForApprovalCode, Variant);
            //Bond
            Database::Bond:
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelBondAppForApprovalCode, Variant); //

            //Sink Fund
            Database::"BBF Requisation Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelSinkFundAppForApprovalCode, Variant); //

            //BDE Management
            Database::"BDE Management Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelBDEManagementAppForApprovalCode, Variant); //

            //Delegate Groups Applicationss
            Database::"Delegate Groups Applicationss":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelDelegateGroupsApplicationssForApprovalCode, Variant); //
                                                                                                                        //Delegate Group Mem Retirements
            Database::"Delegate Group Mem Retirements":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelDelegateGroupMemRetirementsForApprovalCode, Variant); //
                                                                                                                        //Delegates Payment
            Database::"Delegates Payment":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelDelegatesPaymentForApprovalCode, Variant); //

            //HR
            //EmployeeRequisition
            Database::"HR Employee Requisitions":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelEmployeeRequisitionAppForApprovalCode, Variant); //

            //leave
            //TODO Database::"HR Leave Application":
            //    WorkflowManagement.HandleEvent(RunWorkflowOnCancelleaveAppForApprovalCode,Variant); //

            //Appraisal Appeal
            Database::"HR Appraissal Appeal":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelAppraisalAppealAppForApprovalCode, Variant); //

            //Disciplinary appeal
            Database::"HRDisciplinary Appeal":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelDisciplinaryAppealAppForApprovalCode, Variant); //

            //Disciplinary Withdrawal
            Database::"HRDisciplinary Case Withdrawal":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelDisciplinaryWithdrawalAppForApprovalCode, Variant); //

            //Disciplinary
            Database::"HR Disciplinary Cases NCA":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelDisciplinaryAppForApprovalCode, Variant); //

            //StaffLoan
            Database::"prSalary Advance":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelStaffLoanAppForApprovalCode, Variant); //

            //training
            Database::"HR Training App Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelTrainingAppForApprovalCode, Variant); //

            //Training Need
            Database::"HR Training Needs":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelTNeedAppForApprovalCode, Variant); //


            //Transport
            Database::"HR Transport Requisition Head":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelTransportAppForApprovalCode, Variant); //

            //EmpTransfer
            Database::"HR Employee Transfer Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelEmpTransferAppForApprovalCode, Variant); //


            //Jobs
            Database::"HR Jobs":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelJobAppForApprovalCode, Variant); //

            //Planner
            Database::"HR Leave Planner Header":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelPlannerAppForApprovalCode, Variant); //

            //HR Employees  DATABASE::"HR Employees":
            Database::"HR Employees":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelEmployeeAppForApprovalCode, Variant); //

            //HR Interns Requisition  DATABASE::"HR Interns Requisition":
            Database::"HR Interns Requisition":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelInternReqAppForApprovalCode, Variant); //
                                                                                                         //HR End
                                                                                                         // MSACCO

            //M-SACCO Change PIN No DATABASE::"M-SACCO Change PIN No":
            Database::"M-SACCO Change PIN No":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelMSACCOPINRequestApprovalCode, Variant); //

            //M-SACCO Applications DATABASE::"M-SACCO Applications":
            Database::"M-SACCO Applications":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelMsaccoAPPLICATIONRequestApprovalCode, Variant); //
                                                                                                                  //Agent App
            Database::"Agent Applications Two":
                WorkflowManagement.HandleEvent(RunWorkflowOnCancelAgencyAppForApprovalCode, Variant); //

            //leave
            Database::"HR Leave Application":
                WorkflowManagement.HandleEvent(RunWorkflowOnSendLeaveForApprovalCode, Variant); //

            // MSACCO
            else
                Error(UnsupportedRecordTypeErr, RecRef.Caption);
        end;
    end;


    procedure ReOpen(RecRef: RecordRef; var Handled: Boolean)
    var
        // RecRef: RecordRef;
        PaymentsHeader: Record "Payments Header";
        StaffClaimsHeader: Record "Staff Claims Header";
        StaffAdvanceHeader: Record "Staff Advance Header";
        StaffAdvanceSurrenderHeader: Record "Staff Advance Surrender Header";
        ImprestHeader: Record "Imprest Header";
        ImprestSurrenderHeader: Record "Imprest Surrender Header";
        StoreRequistionHeader: Record "Store Requistion Header";
        InterBankTransfers: Record "InterBank Transfers";
        OvertimeClaimHeader: Record "Overtime Claim Header";
        Budget: Record "G/L Budget Name";
        Workplan: Record Workplan;
        WorkplanActivities: Record "Workplan Activities";
        Vote: Record "Vote Transfer";
        AssetTransfer: Record "Asset Transfer";
        PaymentsHeaderBoard: Record "Payments Header Board";
        Vendor: Record Vendor;
        ctrans: Record "Cashier Transactions";
        Sal: Record "Salary Header";
        MemberAppl: Record "Member Application";
        SAccountAppl: Record "Savings Account Application";
        EFTAppl: Record "EFT Transfer Header";
        STOAppl: Record "Standing Order Header";
        StandingOrderControl: Record "Standing Order Control";
        DeactivateReactivateHeader: Record "Reactivate/Deactivate Header";
        Loans: Record Loans;
        DocExempts: Record "Document Exemptions Auth.";
        ProductFactoryApplication: Record "Product Factory Application";
        SecuritiesRegister: Record "Securities Register";
        BankersC: Record "Bankers Cheque Application";
        BankC: Record "Cheque Book Application";
        OD: Record "Over Draft Authorisation";
        ACT: Record "Account Transfer Header";
        TREAS: Record "Treasury Cashier Transactions";
        INV: Record "Investment Header";
        CHQ: Record "Cheque Receipts";
        LoanBatch: Record "Loan Disbursement Header";
        DividendsSimulationHeader: Record "Dividend Simulation Header";
        InterestHeader: Record "Interest Header";
        SavingsInterestHeader: Record "Savings Interest Header";
        EndYearTransferHeader: Record "End Year Transfer Header";
        ATMApplications: Record "ATM Applications";
        ATMLinkingApplications: Record "ATM Linking Applications";
        Checkoff: Record "Checkoff Header";
        MembClosure: Record "Membership closure";
        LoanRescheduling: Record "Loan Rescheduling";
        MemberwithdrawalNotice: Record "Member withdrawal Notice";
        GuarantorsSubstitution: Record "Guarantors Substitution";
        LoanRecoveryHeader: Record "Loan Recovery Header";
        Bond: Record Bond;
        BDEManagementHeader: Record "BDE Management Header";
        DelegateGroupsApplicationss: Record "Delegate Groups Applicationss";
        DelegateGroupMemRetirements: Record "Delegate Group Mem Retirements";
        DelegatesPayment: Record "Delegates Payment";
        HRJobs: Record "HR Jobs";
        Hrempreq: Record "HR Employee Requisitions";
        Leave: Record "HR Leave Application";
        hrtraining: Record "HR Training App Header";
        hrtransport: Record "HR Transport Requisition Head";
        EmpTrans: Record "HR Employee Transfer Header";
        HRInternReq: Record "HR Interns Requisition";
        leavePlanner: Record "HR Leave Planner Header";
        MsaccoPIN: Record "M-SACCO Change PIN No";
        MsaccoApp: Record "M-SACCO Applications";
        StaffLoan: Record "prSalary Advance";
        TNeed: Record "HR Training Needs";
        SecuritiesCollectionRegister: Record "Securities Collection Register";
        BBFRequisationHeader: Record "BBF Requisation Header";
        Disciplinary: Record "HR Disciplinary Cases NCA";
        AppraisalAppeal: Record "HR Appraissal Appeal";
        DisciplinaryAppeal: Record "HRDisciplinary Appeal";
        DiscWithdrawal: Record "HRDisciplinary Case Withdrawal";
        RecoveryHeader: Record "Recovery Header";
        MPESAChangeTransactions: Record "M-PESA Change Transactions";
        AgentApplications: Record "Agent Applications Two";
        ChequeClearence: Record "Cheque Clearence";
        HRLeaveApplication: Record "HR Leave Application";
        ReversalEntry: Record "Reversal Entry";
    begin
        //RecRef.GetTable(Variant);
        case RecRef.Number of
            Database::"Payments Header":
                begin
                    RecRef.SetTable(PaymentsHeader);
                    PaymentsHeader.Validate(Status, PaymentsHeader.Status::Pending);
                    PaymentsHeader.Modify;
                    //Variant := PaymentsHeader;
                end;
            Database::"Staff Claims Header":
                begin
                    RecRef.SetTable(StaffClaimsHeader);
                    StaffClaimsHeader.Validate(Status, StaffClaimsHeader.Status::Pending);
                    StaffClaimsHeader.Modify;
                    // Variant := StaffClaimsHeader;
                end;
            Database::"Staff Advance Header":
                begin
                    RecRef.SetTable(StaffAdvanceHeader);
                    StaffAdvanceHeader.Validate(Status, StaffAdvanceHeader.Status::Pending);
                    StaffAdvanceHeader.Modify;
                    // Variant := StaffAdvanceHeader;
                end;
            Database::"Staff Advance Surrender Header":
                begin
                    RecRef.SetTable(StaffAdvanceSurrenderHeader);
                    StaffAdvanceSurrenderHeader.Validate(Status, StaffAdvanceSurrenderHeader.Status::Pending);
                    StaffAdvanceSurrenderHeader.Modify;
                    // Variant := StaffAdvanceSurrenderHeader;
                end;
            Database::"Imprest Header":
                begin
                    RecRef.SetTable(ImprestHeader);
                    ImprestHeader.Validate(Status, ImprestHeader.Status::Pending);
                    ImprestHeader.Modify;
                    // Variant := ImprestHeader;
                end;
            Database::"Imprest Surrender Header":
                begin
                    RecRef.SetTable(ImprestSurrenderHeader);
                    ImprestSurrenderHeader.Validate(Status, ImprestSurrenderHeader.Status::Pending);
                    ImprestSurrenderHeader.Modify;
                    // Variant := ImprestSurrenderHeader;
                end;
            Database::"Store Requistion Header":
                begin
                    RecRef.SetTable(StoreRequistionHeader);
                    StoreRequistionHeader.Validate(Status, StoreRequistionHeader.Status::Open);
                    StoreRequistionHeader.Modify;
                    //Variant := StoreRequistionHeader;
                end;
            Database::"InterBank Transfers":
                begin
                    RecRef.SetTable(InterBankTransfers);
                    InterBankTransfers.Validate(Status, InterBankTransfers.Status::Pending);
                    InterBankTransfers.Modify;
                    //Variant := InterBankTransfers;
                end;
            Database::"Overtime Claim Header":
                begin
                    RecRef.SetTable(OvertimeClaimHeader);
                    OvertimeClaimHeader.Validate(Status, OvertimeClaimHeader.Status::Pending);
                    OvertimeClaimHeader.Modify;
                    //Variant := OvertimeClaimHeader;
                end;
            Database::"G/L Budget Name":
                begin
                    RecRef.SetTable(Budget);
                    Budget.Validate(Status, Budget.Status::Open);
                    Budget.Modify;
                    //Variant := Budget;
                end;
            Database::Workplan:
                begin
                    RecRef.SetTable(Workplan);
                    Workplan.Validate(Status, Workplan.Status::Pending);
                    Workplan.Modify;
                    //Variant := Workplan;
                end;
            Database::"Vote Transfer":
                begin
                    RecRef.SetTable(Vote);
                    Vote.Validate(Status, Vote.Status::Open);
                    Vote.Modify;
                    // Variant := Vote;
                end;
            Database::"Asset Transfer":
                begin
                    RecRef.SetTable(AssetTransfer);
                    AssetTransfer.Validate(Status, AssetTransfer.Status::New);
                    AssetTransfer.Modify;
                    //  Variant := AssetTransfer;
                end;
            Database::"Payments Header Board":
                begin
                    RecRef.SetTable(PaymentsHeaderBoard);
                    PaymentsHeaderBoard.Validate(Status, PaymentsHeaderBoard.Status::Pending);
                    PaymentsHeaderBoard.Modify;
                    // Variant := PaymentsHeaderBoard;
                end;
            Database::Vendor:
                begin
                    RecRef.SetTable(Vendor);
                    Vendor.Validate(Status, Vendor.Status::New);
                    Vendor.Modify;
                    // Variant := Vendor;
                end;
            //Cashier Transactions
            Database::"Cashier Transactions":
                begin
                    RecRef.SetTable(ctrans);
                    ctrans.Validate(Status, ctrans.Status::Open);
                    ctrans.Modify;
                    //Variant := ctrans;
                end;

            //Cashier Transactions

            //Cheque Clearence
            Database::"Cheque Clearence":
                begin
                    RecRef.SetTable(ChequeClearence);
                    ChequeClearence.Validate(Status, ChequeClearence.Status::Open);
                    ChequeClearence.Modify;
                    // Variant := ChequeClearence;
                end;
            Database::"Document Exemptions Auth.":
                begin
                    RecRef.SetTable(DocExempts);
                    DocExempts.Validate(Status, DocExempts.Status::Open);
                    DocExempts.Modify;
                    // Variant := DocExempts;
                end;

            //Salary Transactions
            Database::"Salary Header":
                begin
                    RecRef.SetTable(Sal);
                    Sal.Validate(Status, Sal.Status::Open);
                    Sal.Modify;
                    // Variant := Sal;
                end;
            //Salary Transactions

            //Bankers Cheque
            Database::"Bankers Cheque Application":
                begin
                    RecRef.SetTable(BankersC);
                    BankersC.Validate(Status, BankersC.Status::Open);
                    BankersC.Modify;
                    // Variant := BankersC;
                end;
            //Bankers Cheque

            //Bank Cheque
            Database::"Cheque Book Application":
                begin
                    RecRef.SetTable(BankC);
                    BankC.Validate(Status, BankC.Status::Open);
                    BankC.Modify;
                    // Variant := BankC;
                end;
            //Bank Cheque

            //Over Draft
            Database::"Over Draft Authorisation":
                begin
                    RecRef.SetTable(OD);
                    OD.Validate(Status, OD.Status::Open);
                    OD.Modify;
                    //Variant := OD;
                end;
            //Over Draft

            //Account Transfers
            Database::"Account Transfer Header":
                begin
                    RecRef.SetTable(ACT);
                    ACT.Validate(Status, ACT.Status::Open);
                    ACT.Modify;
                    // Variant := ACT;
                end;
            //Account Transfers

            //Inter Teller
            Database::"Treasury Cashier Transactions":
                begin
                    RecRef.SetTable(TREAS);
                    TREAS.Validate(Status, TREAS.Status::Open);
                    TREAS.Modify;
                    // Variant := TREAS;
                end;
            //Inter Teller

            //Investments
            Database::"Investment Header":
                begin
                    RecRef.SetTable(INV);
                    INV.Validate(Status, INV.Status::Open);
                    INV.Modify;
                    // Variant := INV;
                end;
            //Investments


            //Cheque receipts
            Database::"Cheque Receipts":
                begin
                    RecRef.SetTable(CHQ);
                    CHQ.Validate(Status, CHQ.Status::Open);
                    CHQ.Modify;
                    // Variant := CHQ;
                end;
            //Cheque Receipts

            //Member Application
            Database::"Member Application":
                begin
                    RecRef.SetTable(MemberAppl);
                    MemberAppl.Validate(Status, MemberAppl.Status::Open);
                    MemberAppl.Modify;
                    // Variant := MemberAppl;
                end;//
                    //Account Application
            Database::"Savings Account Application":
                begin
                    RecRef.SetTable(SAccountAppl);
                    SAccountAppl.Validate(Status, SAccountAppl.Status::Open);
                    SAccountAppl.Modify;
                    //Variant := SAccountAppl;
                end;//
                    //Electronic Fund Transfer Application
            Database::"EFT Transfer Header":
                begin
                    RecRef.SetTable(EFTAppl);
                    EFTAppl.Validate(Status, EFTAppl.Status::Open);
                    EFTAppl.Modify;
                    // Variant := EFTAppl;
                end;//
                    //Standing Order Application
            Database::"Standing Order Header":
                begin
                    RecRef.SetTable(STOAppl);
                    STOAppl.Validate(Status, STOAppl.Status::Open);
                    STOAppl.Modify;
                    //Variant := STOAppl;
                end;//
                    //Standing Order Control Application
            Database::"Standing Order Control":
                begin
                    RecRef.SetTable(StandingOrderControl);
                    StandingOrderControl.Validate(Status, StandingOrderControl.Status::Open);
                    StandingOrderControl.Modify;
                    //Variant := StandingOrderControl;
                end;//
                    //Dividend Rate Application
            Database::"Dividend Simulation Header":
                begin
                    RecRef.SetTable(DividendsSimulationHeader);
                    DividendsSimulationHeader.Validate(Status, DividendsSimulationHeader.Status::Open);
                    DividendsSimulationHeader.Modify;
                    // Variant := DividendsSimulationHeader;
                end;//
                    //Account/Member deactivation or reactivation
            Database::"Reactivate/Deactivate Header":
                begin
                    RecRef.SetTable(DeactivateReactivateHeader);
                    DeactivateReactivateHeader.Validate(Status, DeactivateReactivateHeader.Status::Open);
                    DeactivateReactivateHeader.Modify;
                    //Variant := DeactivateReactivateHeader;
                end;//
                    //Product Factory Application
            Database::"Product Factory Application":
                begin
                    RecRef.SetTable(ProductFactoryApplication);
                    ProductFactoryApplication.Validate(Status, ProductFactoryApplication.Status::Open);
                    ProductFactoryApplication.Modify;
                    //Variant := ProductFactoryApplication;
                end;//
                    //Loans
            Database::Loans:
                begin
                    RecRef.SetTable(Loans);
                    Loans.Validate(Status, Loans.Status::Open);
                    Loans.Modify;
                    // Variant := Loans;
                end;
            //reversal entry
            Database::"Reversal Entry":
                begin
                    RecRef.SetTable(ReversalEntry);
                    //TODO ReversalEntry.Validate(Status, ReversalEntry.Status::Open);
                    ReversalEntry.Modify;
                    //Variant := ReversalEntry;
                end;
            //Collateral
            Database::"Securities Register":
                begin
                    RecRef.SetTable(SecuritiesRegister);
                    SecuritiesRegister.Validate(Status, SecuritiesRegister.Status::Open);
                    SecuritiesRegister.Modify;
                    // Variant := SecuritiesRegister;
                end;//

            //Collateral return
            Database::"Securities Collection Register":
                begin
                    RecRef.SetTable(SecuritiesCollectionRegister);
                    SecuritiesCollectionRegister.Validate(Status, SecuritiesCollectionRegister.Status::Open);
                    SecuritiesCollectionRegister.Modify;
                    //  Variant := SecuritiesCollectionRegister;
                end;
            //Loan batch
            Database::"Loan Disbursement Header":
                begin
                    RecRef.SetTable(LoanBatch);
                    LoanBatch.Validate(Status, LoanBatch.Status::Open);
                    LoanBatch.Modify;
                    // Variant := LoanBatch;
                end;
            //Interest Billing
            Database::"Interest Header":
                begin
                    RecRef.SetTable(InterestHeader);
                    InterestHeader.Validate(Status, InterestHeader.Status::Open);
                    InterestHeader.Modify;
                    //Variant := InterestHeader;
                end;//
                    //M-PESA Change Transactions
            Database::"M-PESA Change Transactions":
                begin
                    RecRef.SetTable(MPESAChangeTransactions);
                    InterestHeader.Validate(Status, MPESAChangeTransactions.Status::Open);
                    MPESAChangeTransactions.Modify;
                    // Variant := MPESAChangeTransactions;
                end;//
                    //Savings Interest Header
            Database::"Savings Interest Header":
                begin
                    RecRef.SetTable(SavingsInterestHeader);
                    SavingsInterestHeader.Validate(Status, SavingsInterestHeader.Status::Open);
                    SavingsInterestHeader.Modify;
                    // Variant := SavingsInterestHeader;
                end;//
                    //End Year Transfer Header
            Database::"End Year Transfer Header":
                begin
                    RecRef.SetTable(EndYearTransferHeader);
                    EndYearTransferHeader.Validate(Status, EndYearTransferHeader.Status::Open);
                    EndYearTransferHeader.Modify;
                    // Variant := EndYearTransferHeader;
                end;//


            //ATM Applications
            Database::"ATM Applications":
                begin
                    RecRef.SetTable(ATMApplications);
                    ATMApplications.Validate(Status, ATMApplications.Status::Open);
                    ATMApplications.Modify;
                    // Variant := ATMApplications;
                end;//
                    //ATM Linking Applications
            Database::"ATM Linking Applications":
                begin
                    RecRef.SetTable(ATMLinkingApplications);
                    ATMLinkingApplications.Validate(Status, ATMLinkingApplications.Status::Open);
                    ATMLinkingApplications.Modify;
                    // Variant := ATMLinkingApplications;
                end;//
                    //Recovery Header
            Database::"Recovery Header":
                begin
                    RecRef.SetTable(RecoveryHeader);
                    RecoveryHeader.Validate(Status, RecoveryHeader.Status::Open);
                    RecoveryHeader.Modify;
                    //Variant := RecoveryHeader;
                end;//
                    //Checkoff
            Database::"Checkoff Header":
                begin
                    RecRef.SetTable(Checkoff);
                    Checkoff.Validate(Status, Checkoff.Status::Open);
                    Checkoff.Modify;
                    // Variant := Checkoff;
                end;
            //
            //Membership Closure
            Database::"Membership closure":
                begin
                    RecRef.SetTable(MembClosure);
                    MembClosure.Validate(Status, MembClosure.Status::Open);
                    MembClosure.Modify;
                    //Variant := MembClosure;
                end;
            //

            //Lona Resheduling
            Database::"Loan Rescheduling":
                begin
                    RecRef.SetTable(LoanRescheduling);
                    LoanRescheduling.Validate(Status, LoanRescheduling.Status::Open);
                    LoanRescheduling.Modify;
                    //Variant := LoanRescheduling;
                end;
            //

            //Member Withdrawal
            Database::"Member withdrawal Notice":
                begin
                    RecRef.SetTable(MemberwithdrawalNotice);
                    MemberwithdrawalNotice.Validate(Status, MemberwithdrawalNotice.Status::Open);
                    MemberwithdrawalNotice.Modify;
                    // Variant := MemberwithdrawalNotice;
                end;
            //

            //Gurantor Substitution
            Database::"Guarantors Substitution":
                begin
                    RecRef.SetTable(GuarantorsSubstitution);
                    GuarantorsSubstitution.Validate(Status, GuarantorsSubstitution.Status::Open);
                    GuarantorsSubstitution.Modify;
                    //Variant := GuarantorsSubstitution;
                end;
            //

            //Loan Recovery
            Database::"Loan Recovery Header":
                begin
                    RecRef.SetTable(LoanRecoveryHeader);
                    LoanRecoveryHeader.Validate(Status, LoanRecoveryHeader.Status::Open);
                    LoanRecoveryHeader.Modify;
                    // Variant := LoanRecoveryHeader;
                end;
            //

            //Bond
            Database::Bond:
                begin
                    RecRef.SetTable(Bond);
                    Bond.Validate("Bond Status", Bond."bond status"::Open);
                    Bond.Modify;
                    // Variant := Bond;
                end;
            //

            //Sink Fund
            Database::"BBF Requisation Header":
                begin
                    RecRef.SetTable(BBFRequisationHeader);
                    BBFRequisationHeader.Validate(Status, BBFRequisationHeader.Status::Open);
                    BBFRequisationHeader.Modify;
                    // Variant := BBFRequisationHeader;
                end;
            //

            //BDE Management
            Database::"BDE Management Header":
                begin
                    RecRef.SetTable(BDEManagementHeader);
                    BDEManagementHeader.Validate(Status, BDEManagementHeader.Status::Open);
                    BDEManagementHeader.Modify;
                    // Variant := BDEManagementHeader;
                end;
            //
            //Delegate Groups Applicationss
            Database::"Delegate Groups Applicationss":
                begin
                    RecRef.SetTable(DelegateGroupsApplicationss);
                    DelegateGroupsApplicationss.Validate(Status, DelegateGroupsApplicationss.Status::Open);
                    DelegateGroupsApplicationss.Modify;
                    //Variant := DelegateGroupsApplicationss;
                end;
            //Delegate Group Mem Retirements
            Database::"Delegate Group Mem Retirements":
                begin
                    RecRef.SetTable(DelegateGroupMemRetirements);
                    DelegateGroupMemRetirements.Validate(Status, DelegateGroupMemRetirements.Status::Open);
                    DelegateGroupMemRetirements.Modify;
                    // Variant := DelegateGroupMemRetirements;
                end;
            //Delegates Payment
            Database::"Delegates Payment":
                begin
                    RecRef.SetTable(DelegatesPayment);
                    DelegatesPayment.Validate(Status, DelegatesPayment.Status::Open);
                    DelegatesPayment.Modify;
                    //Variant := DelegatesPayment;
                end;

            //HR______________
            //HR
            //Jobs
            Database::"HR Jobs":
                begin
                    RecRef.SetTable(HRJobs);
                    HRJobs.Validate(Status, HRJobs.Status::Open);
                    HRJobs.Modify;
                    //Variant := HRJobs;
                end;
            //HR Jobs
            //HR leave Planner
            Database::"HR Leave Planner Header":
                begin
                    RecRef.SetTable(leavePlanner);
                    leavePlanner.Validate(Status, leavePlanner.Status::New);
                    leavePlanner.Modify;
                    //Variant := leavePlanner;
                end;
            //HR Intern Requisition
            Database::"HR Interns Requisition":
                begin
                    RecRef.SetTable(HRInternReq);
                    HRInternReq.Validate(Status, HRInternReq.Status::Open);
                    HRInternReq.Modify;
                    //Variant := HRInternReq;
                end;
            //HR Intern Requisition

            //Employee Requisition
            Database::"HR Employee Requisitions":
                begin
                    RecRef.SetTable(Hrempreq);
                    Hrempreq.Validate("Approval Status", Hrempreq."approval status"::Open);
                    Hrempreq.Modify;
                    //Variant := Hrempreq;
                end;


            //Leave
            Database::"HR Leave Application":
                begin
                    RecRef.SetTable(Leave);
                    Leave.Validate(Status, Leave.Status::New);
                    Leave.Modify;
                    // Variant := Leave;
                end;

            //Appraisal Appeal
            Database::"HR Appraissal Appeal":
                begin
                    RecRef.SetTable(AppraisalAppeal);
                    AppraisalAppeal.Validate(Status, AppraisalAppeal.Status::New);
                    AppraisalAppeal.Modify;
                    // Variant := AppraisalAppeal;
                end;

            //Disciplinary Appeal
            Database::"HRDisciplinary Appeal":
                begin
                    RecRef.SetTable(DisciplinaryAppeal);
                    DisciplinaryAppeal.Validate(Status, DisciplinaryAppeal.Status::New);
                    DisciplinaryAppeal.Modify;
                    //Variant := DisciplinaryAppeal;
                end;

            //Disciplinary Withdrwal
            Database::"HRDisciplinary Case Withdrawal":
                begin
                    RecRef.SetTable(DiscWithdrawal);
                    DiscWithdrawal.Validate(Status, DiscWithdrawal.Status::New);
                    DiscWithdrawal.Modify;
                    // Variant := DiscWithdrawal;
                end;


            //Disciplinary
            Database::"HR Disciplinary Cases NCA":
                begin
                    RecRef.SetTable(Disciplinary);
                    Disciplinary.Validate(Status, Disciplinary.Status::New);
                    Disciplinary.Modify;
                    // Variant := Disciplinary;
                end;

            //Staff Loan
            Database::"prSalary Advance":
                begin
                    RecRef.SetTable(StaffLoan);
                    StaffLoan.Validate(Status, StaffLoan.Status::New);
                    StaffLoan.Modify;
                    //Variant := StaffLoan;
                end;

            //Training Need
            Database::"HR Training Needs":
                begin
                    RecRef.SetTable(TNeed);
                    TNeed.Validate(Status, TNeed.Status::New);
                    TNeed.Modify;
                    //Variant := TNeed;
                end;
            //Training
            Database::"HR Training App Header":
                begin
                    RecRef.SetTable(hrtraining);
                    hrtraining.Validate(Status, hrtraining.Status::New);
                    hrtraining.Modify;
                    //Variant := hrtraining;
                end;
            //Hr Transport hrtransport
            Database::"HR Transport Requisition Head":
                begin
                    RecRef.SetTable(hrtransport);
                    hrtransport.Validate(Status, hrtransport.Status::New);
                    hrtransport.Modify;
                    // Variant := hrtransport;
                end;

            //Hr Emplpoyee Transfer EmpTrans
            Database::"HR Employee Transfer Header":
                begin
                    RecRef.SetTable(EmpTrans);
                    EmpTrans.Validate(Status, EmpTrans.Status::New);
                    EmpTrans.Modify;
                    //Variant := EmpTrans;
                end;
            //end HR

            // M-SACCO PIN No Change MSACCOPIN
            Database::"M-SACCO Change PIN No":
                begin
                    RecRef.SetTable(MsaccoPIN);
                    MsaccoPIN.Validate(Status, MsaccoPIN.Status::Open);
                    MsaccoPIN."Entered By" := UserId;
                    MsaccoPIN."Date Entered" := Today;
                    MsaccoPIN."Time Entered" := Time;
                    MsaccoPIN.Modify;
                    // Variant := MsaccoPIN;
                end;

            // M-SACCO Applications
            Database::"M-SACCO Applications":
                begin
                    RecRef.SetTable(MsaccoApp);
                    MsaccoApp.Validate(Status, MsaccoApp.Status::Open);
                    MsaccoApp."Entered By" := UserId;
                    MsaccoApp."Date Entered" := Today;
                    MsaccoApp."Time Entered" := Time;
                    MsaccoApp."Document Date" := Today;
                    MsaccoApp.Modify;
                    // Variant := MsaccoApp;
                end;

            //Agent App
            Database::"Agent Applications Two":
                begin
                    RecRef.SetTable(AgentApplications);
                    AgentApplications.Validate(Status, AgentApplications.Status::Open);
                    AgentApplications.Modify;
                    //Variant := AgentApplications;
                end;//
                    //leave
                    //TODO Database::"HR Leave Application":
                    //   begin
                    //    RecRef.SetTable(HRLeaveApplication);
                    //    HRLeaveApplication.Validate(Status,HRLeaveApplication.Status::New);
                    //    HRLeaveApplication.Modify;
                    //    Variant := HRLeaveApplication;
                    //   end;//

            else
                Error(UnsupportedRecordTypeErr, RecRef.Caption);
        end
    end;
    //rele
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnReleaseDocument', '', false, false)]
    local procedure OnReleaseDocument(RecRef: RecordRef; var Handled: Boolean);
    begin
        // Release(RecRef, Handled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnOpenDocument', '', false, false)]
    local procedure OnOpenDocument(RecRef: RecordRef; var Handled: Boolean);
    begin
        // Reopen(RecRef, Handled);
    end;

    // local procedure MyOnSetStatusToPendingApproval(
    //     RecRef: RecordRef;
    //     var Variant: Variant;
    //     var IsHandled: Boolean)
    //     begin
    //         // Call your custom handler
    //         SetStatusToPending(Variant);

    //         // Tell the workflow engine this is handled
    //         IsHandled := true;
    // [EventSubscriber(
    //  ObjectType::Codeunit,
    //  Codeunit::"Workflow Response Handling",
    //  'OnReleaseDocument',
    //  '', false, false)]
    // local procedure MyOnReleaseDocument1(
    //  RecRef: RecordRef;
    //  var Handled: Boolean)
    // var
    //     TempVariant: Variant;
    //     variant: variant;
    //    // variant:RecRef.RecordId().TableNo();
    // begin
    //     // Check if RecRef points to a valid record
    //     // if not RecRef.gettable(TempVariant) then
    //     //   exit;

    //     // Convert RecRef to Variant
    //     //RecRef.gettable(Variant);
    //     //if (RecRef.RecordId().TableNo() = 0) 
    //     //    exit;
    //     // Call your custom function
    //     TempVariant:= cust;
    //     Release(TempVariant);

    //     // Mark event handled
    //     Handled := true;
    // end;
    //copy
    //rele

    procedure Release(RecRef: RecordRef; var Handled: Boolean)
    var
        //RecRef: RecordRef;
        PaymentsHeader: Record "Payments Header";
        StaffClaimsHeader: Record "Staff Claims Header";
        StaffAdvanceHeader: Record "Staff Advance Header";
        StaffAdvanceSurrenderHeader: Record "Staff Advance Surrender Header";
        ImprestHeader: Record "Imprest Header";
        ImprestSurrenderHeader: Record "Imprest Surrender Header";
        StoreRequistionHeader: Record "Store Requistion Header";
        InterBankTransfers: Record "InterBank Transfers";
        OvertimeClaimHeader: Record "Overtime Claim Header";
        Budget: Record "G/L Budget Name";
        Workplan: Record Workplan;
        WorkplanActivities: Record "Workplan Activities";
        Vote: Record "Vote Transfer";
        AssetTransfer: Record "Asset Transfer";
        PaymentsHeaderBoard: Record "Payments Header Board";
        Vendor: Record Vendor;
        ctrans: Record "Cashier Transactions";
        Sal: Record "Salary Header";
        MemberAppl: Record "Member Application";
        MemberAppl2: Record "Member Application";
        SAccountAppl: Record "Savings Account Application";
        EFTAppl: Record "EFT Transfer Header";
        SOControl: Codeunit "Mngt. Routine Processes";
        STOAppl: Record "Standing Order Header";
        StandingOrderControl: Record "Standing Order Control";
        DeactivateReactivateHeader: Record "Reactivate/Deactivate Header";
        DCode: Code[20];
        DocExempts: Record "Document Exemptions Auth.";
        Loans: Record Loans;
        ProductFactoryApplication: Record "Product Factory Application";
        SecuritiesRegister: Record "Securities Register";
        BankersC: Record "Bankers Cheque Application";
        BankC: Record "Cheque Book Application";
        OD: Record "Over Draft Authorisation";
        ACT: Record "Account Transfer Header";
        TREAS: Record "Treasury Cashier Transactions";
        INV: Record "Investment Header";
        CHQ: Record "Cheque Receipts";
        LoanBatch: Record "Loan Disbursement Header";
        DividendsSimulationHeader: Record "Dividend Simulation Header";
        InterestHeader: Record "Interest Header";
        SavingsInterestHeader: Record "Savings Interest Header";
        EndYearTransferHeader: Record "End Year Transfer Header";
        ATMApplications: Record "ATM Applications";
        ATMLinkingApplications: Record "ATM Linking Applications";
        Checkoff: Record "Checkoff Header";
        MembClosure: Record "Membership closure";
        LoanRescheduling: Record "Loan Rescheduling";
        MemberwithdrawalNotice: Record "Member withdrawal Notice";
        GuarantorsSubstitution: Record "Guarantors Substitution";
        LoanRecoveryHeader: Record "Loan Recovery Header";
        Bond: Record Bond;
        BDEManagementHeader: Record "BDE Management Header";
        DelegateGroupsApplicationss: Record "Delegate Groups Applicationss";
        DelegateGroupMemRetirements: Record "Delegate Group Mem Retirements";
        DelegatesPayment: Record "Delegates Payment";
        HRJobs: Record "HR Jobs";
        Hrempreq: Record "HR Employee Requisitions";
        Leave: Record "HR Leave Application";
        hrtraining: Record "HR Training App Header";
        hrtransport: Record "HR Transport Requisition Head";
        EmpTrans: Record "HR Employee Transfer Header";
        HRInternReq: Record "HR Interns Requisition";
        leavePlanner: Record "HR Leave Planner Header";
        MsaccoPIN: Record "M-SACCO Change PIN No";
        MsaccoApp: Record "M-SACCO Applications";
        PeriodicActivities: Codeunit "Periodic Activities";
        RegistrationProcess: Codeunit "Registration Process";
        TNeed: Record "HR Training Needs";
        StaffLoan: Record "prSalary Advance";
        SecuritiesCollectionRegister: Record "Securities Collection Register";
        BBFRequisationHeader: Record "BBF Requisation Header";
        Disciplinary: Record "HR Disciplinary Cases NCA";
        AppraisalAppeal: Record "HR Appraissal Appeal";
        DisciplinaryAppeal: Record "HRDisciplinary Appeal";
        DiscWithdrawal: Record "HRDisciplinary Case Withdrawal";
        RecoveryHeader: Record "Recovery Header";
        MPESAChangeTransactions: Record "M-PESA Change Transactions";
        AgentApplications: Record "Agent Applications Two";
        ChequeClearence: Record "Cheque Clearence";
        HRLeaveApplication: Record "HR Leave Application";
    begin
        // RecRef.GetTable(Variant);
        case RecRef.Number of
            Database::"Payments Header":
                begin
                    RecRef.SetTable(PaymentsHeader);
                    PaymentsHeader.Validate(Status, PaymentsHeader.Status::Approved);
                    PaymentsHeader.Modify;
                    // Variant := PaymentsHeader;
                end;
            Database::"Staff Claims Header":
                begin
                    RecRef.SetTable(StaffClaimsHeader);
                    StaffClaimsHeader.Validate(Status, StaffClaimsHeader.Status::Approved);
                    StaffClaimsHeader.Modify;
                    // Variant := StaffClaimsHeader;
                end;
            Database::"Staff Advance Header":
                begin
                    RecRef.SetTable(StaffAdvanceHeader);
                    StaffAdvanceHeader.Validate(Status, StaffAdvanceHeader.Status::Approved);
                    StaffAdvanceHeader.Modify;
                    // Variant := StaffAdvanceHeader;
                end;
            Database::"Staff Advance Surrender Header":
                begin
                    RecRef.SetTable(StaffAdvanceSurrenderHeader);
                    StaffAdvanceSurrenderHeader.Validate(Status, StaffAdvanceSurrenderHeader.Status::Approved);
                    StaffAdvanceSurrenderHeader.Modify;
                    // Variant := StaffAdvanceSurrenderHeader;
                end;
            Database::"Imprest Header":
                begin
                    RecRef.SetTable(ImprestHeader);
                    ImprestHeader.Validate(Status, ImprestHeader.Status::Approved);
                    ImprestHeader.Modify;
                    // Variant := ImprestHeader;
                end;
            Database::"Imprest Surrender Header":
                begin
                    RecRef.SetTable(ImprestSurrenderHeader);
                    ImprestSurrenderHeader.Validate(Status, ImprestSurrenderHeader.Status::Approved);
                    ImprestSurrenderHeader.Modify;
                    //  Variant := ImprestSurrenderHeader;
                end;
            Database::"Store Requistion Header":
                begin
                    RecRef.SetTable(StoreRequistionHeader);
                    StoreRequistionHeader.Validate(Status, StoreRequistionHeader.Status::Released);
                    StoreRequistionHeader.Modify;
                    // Variant := StoreRequistionHeader;
                end;
            Database::"InterBank Transfers":
                begin
                    RecRef.SetTable(InterBankTransfers);
                    InterBankTransfers.Validate(Status, InterBankTransfers.Status::Approved);
                    InterBankTransfers.Modify;
                    // Variant := InterBankTransfers;
                end;
            Database::"Overtime Claim Header":
                begin
                    RecRef.SetTable(OvertimeClaimHeader);
                    OvertimeClaimHeader.Validate(Status, OvertimeClaimHeader.Status::Approved);
                    OvertimeClaimHeader.Modify;
                    //  Variant := OvertimeClaimHeader;
                end;
            Database::"G/L Budget Name":
                begin
                    RecRef.SetTable(Budget);
                    Budget.Validate(Status, Budget.Status::Approved);
                    Budget.Modify;
                    // Variant := Budget;
                end;
            Database::Workplan:
                begin
                    RecRef.SetTable(Workplan);
                    Workplan.Validate(Status, Workplan.Status::Approved);
                    Workplan.Modify;
                    // Variant := Workplan;
                end;
            Database::"Vote Transfer":
                begin
                    RecRef.SetTable(Vote);
                    Vote.Validate(Status, Vote.Status::Approved);
                    Vote.Modify;
                    //  Variant := Vote;
                end;
            Database::"Asset Transfer":
                begin
                    RecRef.SetTable(AssetTransfer);
                    AssetTransfer.Validate(Status, AssetTransfer.Status::Approved);
                    AssetTransfer.Modify;
                    // Variant := AssetTransfer;
                end;
            Database::"Payments Header Board":
                begin
                    RecRef.SetTable(PaymentsHeaderBoard);
                    PaymentsHeaderBoard.Validate(Status, PaymentsHeaderBoard.Status::Approved);
                    PaymentsHeaderBoard.Modify;
                    // Variant := PaymentsHeaderBoard;
                end;
            Database::Vendor:
                begin
                    RecRef.SetTable(Vendor);
                    Vendor.Validate(Status, Vendor.Status::Approved);
                    Vendor.Blocked := Vendor.Blocked::" ";
                    Vendor.Modify;
                    // Variant := Vendor;
                end;

            //Cashier Transactions
            Database::"Cashier Transactions":
                begin
                    RecRef.SetTable(ctrans);
                    ctrans.Validate(Status, ctrans.Status::Approved);
                    ctrans.Modify;
                    // Variant := ctrans;
                end;
            //End Cashier Transactions
            //Cheque Clearence
            Database::"Cheque Clearence":
                begin
                    RecRef.SetTable(ChequeClearence);
                    ChequeClearence.Validate(Status, ChequeClearence.Status::Approved);
                    ChequeClearence.Modify;
                    //  Variant := ChequeClearence;
                end;
            Database::"Document Exemptions Auth.":
                begin
                    RecRef.SetTable(DocExempts);
                    DocExempts.Validate(Status, DocExempts.Status::Approved);
                    DocExempts.Modify;
                    // Variant := DocExempts;
                end;

            //Salary Transactions
            Database::"Salary Header":
                begin
                    RecRef.SetTable(Sal);
                    Sal.Validate(Status, Sal.Status::Approved);
                    Sal.Modify;
                    //  Variant := Sal;
                end;
            //Salary Transactions

            //Bankers Cheque
            Database::"Bankers Cheque Application":
                begin
                    RecRef.SetTable(BankersC);
                    BankersC.Validate(Status, BankersC.Status::Approved);
                    BankersC.Modify;
                    // Variant := BankersC;
                end;
            //Bankers Cheque

            //Bank Cheque
            Database::"Cheque Book Application":
                begin
                    RecRef.SetTable(BankC);
                    BankC.Validate(Status, BankC.Status::Approved);
                    BankC.Modify;
                    //  Variant := BankC;
                end;
            //Bank Cheque

            //over draft
            Database::"Over Draft Authorisation":
                begin
                    RecRef.SetTable(OD);
                    OD.Validate(Status, OD.Status::Approved);
                    OD.Modify;
                    // Variant := OD;
                end;
            //over draft

            //Account Transfers
            Database::"Account Transfer Header":
                begin
                    RecRef.SetTable(ACT);
                    ACT.Validate(Status, ACT.Status::Approved);
                    ACT.Modify;
                    //  Variant := ACT;
                end;
            //Account Transfers

            //Inter Teller
            Database::"Treasury Cashier Transactions":
                begin
                    RecRef.SetTable(TREAS);
                    TREAS.Validate(Status, TREAS.Status::Approved);
                    TREAS.Modify;
                    //  Variant := TREAS;
                end;
            //Inter Teller

            //Investment
            Database::"Investment Header":
                begin
                    RecRef.SetTable(INV);
                    INV.Validate(Status, INV.Status::Approved);
                    INV.Modify;
                    // Variant := INV;
                end;
            //Investment


            //Cheque receipts
            Database::"Cheque Receipts":
                begin
                    RecRef.SetTable(CHQ);
                    CHQ.Validate(Status, CHQ.Status::Approved);
                    CHQ.Modify;
                    // Variant := CHQ;
                end;
            //Cheque receipts

            //Member Application
            Database::"Member Application":
                begin
                    RecRef.SetTable(MemberAppl);
                    MemberAppl.Validate(Status, MemberAppl.Status::Approved);
                    MemberAppl.Modify;
                    // Variant := MemberAppl;
                    RegistrationProcess.MemberRegistration(MemberAppl);
                end;//
                    //Account Application
            Database::"Savings Account Application":
                begin
                    RecRef.SetTable(SAccountAppl);
                    SAccountAppl.Validate(Status, SAccountAppl.Status::Approved);
                    SAccountAppl.Modify;
                    // Variant := SAccountAppl;
                    RegistrationProcess.AccountRegistration(SAccountAppl);
                end;//
                    //Electronic Fund Transfer Application
            Database::"EFT Transfer Header":
                begin
                    RecRef.SetTable(EFTAppl);
                    EFTAppl.Validate(Status, EFTAppl.Status::Approved);
                    EFTAppl.Modify;
                    // Variant := EFTAppl;
                end;//
                    //Standing Order Application
            Database::"Standing Order Header":
                begin
                    RecRef.SetTable(STOAppl);
                    STOAppl.Validate(Status, STOAppl.Status::Approved);
                    STOAppl.Modify;
                    // Variant := STOAppl;
                end;//
                    //Standing Order Control Application
            Database::"Standing Order Control":
                begin
                    RecRef.SetTable(StandingOrderControl);
                    StandingOrderControl.Validate(Status, StandingOrderControl.Status::Approved);
                    StandingOrderControl.Modify;
                    // Variant := StandingOrderControl;
                    if STOAppl.Get(StandingOrderControl."Standing Order No") then begin
                        // SOControl.SOControl(Variant);
                    end;
                end;//
                    //Dividend Rate Application
            Database::"Dividend Simulation Header":
                begin
                    RecRef.SetTable(DividendsSimulationHeader);
                    DividendsSimulationHeader.Validate(Status, DividendsSimulationHeader.Status::Approved);
                    DividendsSimulationHeader.Modify;
                    //  Variant := DividendsSimulationHeader;
                end;//
                    //Account/Member deactivation or reactivation
            Database::"Reactivate/Deactivate Header":
                begin
                    RecRef.SetTable(DeactivateReactivateHeader);
                    DeactivateReactivateHeader.Validate(Status, DeactivateReactivateHeader.Status::Processed);
                    DeactivateReactivateHeader.Modify;
                    //Variant := DeactivateReactivateHeader;
                    RegistrationProcess.DeactivateReactive(DeactivateReactivateHeader);
                end;//
                    //Product Factory Application
            Database::"Product Factory Application":
                begin
                    RecRef.SetTable(ProductFactoryApplication);
                    ProductFactoryApplication.Validate(Status, ProductFactoryApplication.Status::Converted);
                    ProductFactoryApplication.Modify;
                    //Variant := ProductFactoryApplication;
                    RegistrationProcess.CreateProduct(ProductFactoryApplication);
                end;//
                    //Loans
            Database::Loans:
                begin
                    RecRef.SetTable(Loans);
                    Loans.Validate(Status, Loans.Status::Approved);
                    Loans."Approval Date" := Today;
                    Loans.Modify;
                    // Variant := Loans;
                end;//
                    //Reversal Entry
            Database::"Reversal Entry":
                begin
                    RecRef.SetTable(ReversalEntry);
                    // ReversalEntry.Validate(Status, ReversalEntry.Status::Approved);
                    // ReversalEntry."Approval Date" := Today;
                    ReversalEntry.Modify;
                    // Variant := ReversalEntry;
                end;//
                    //Collateral
            Database::"Securities Register":
                begin
                    RecRef.SetTable(SecuritiesRegister);
                    SecuritiesRegister.Validate(Status, SecuritiesRegister.Status::Approved);
                    SecuritiesRegister."Collateral Perfected" := true;
                    SecuritiesRegister."Inward/Outward" := SecuritiesRegister."inward/outward"::"In-Store";
                    SecuritiesRegister.Modify;
                    //Variant := SecuritiesRegister;
                end;//

            //SecuritiesCollectionRegister
            Database::"Securities Collection Register":
                begin
                    RecRef.SetTable(SecuritiesCollectionRegister);
                    SecuritiesCollectionRegister.Validate(Status, SecuritiesCollectionRegister.Status::Approved);
                    SecuritiesCollectionRegister."Inward/Outward" := SecuritiesCollectionRegister."inward/outward"::Returned;
                    if SecuritiesRegister.Get(SecuritiesCollectionRegister."Collateral Register No.") then begin
                        //MESSAGE(FORMAT(SecuritiesCollectionRegister."Collateral Register No."));
                        SecuritiesRegister."Inward/Outward" := SecuritiesRegister."inward/outward"::Returned;
                        SecuritiesRegister.Modify;
                    end;
                    SecuritiesCollectionRegister.Modify;
                    // Variant := SecuritiesRegister;
                end;
            //Loan posting
            Database::"Loan Disbursement Header":
                begin
                    RecRef.SetTable(LoanBatch);
                    LoanBatch.Validate(Status, LoanBatch.Status::Approved);
                    LoanBatch.Modify;
                    // Variant := LoanBatch;
                end;
            //Interest Billing
            Database::"Interest Header":
                begin
                    RecRef.SetTable(InterestHeader);
                    InterestHeader.Validate(Status, InterestHeader.Status::Approved);
                    InterestHeader.Modify;
                    // Variant := InterestHeader;
                end;//

            //M-PESA Change Transactions
            Database::"M-PESA Change Transactions":
                begin
                    RecRef.SetTable(MPESAChangeTransactions);
                    MPESAChangeTransactions.Validate(Status, MPESAChangeTransactions.Status::Approved);
                    MPESAChangeTransactions.Modify;
                    //  Variant := MPESAChangeTransactions;
                end;//
                    //Savings Interest Header
            Database::"Savings Interest Header":
                begin
                    RecRef.SetTable(SavingsInterestHeader);
                    SavingsInterestHeader.Validate(Status, SavingsInterestHeader.Status::Approved);
                    SavingsInterestHeader.Modify;
                    //  Variant := SavingsInterestHeader;
                end;//
                    //End Year Transfer Header
            Database::"End Year Transfer Header":
                begin
                    RecRef.SetTable(EndYearTransferHeader);
                    EndYearTransferHeader.Validate(Status, EndYearTransferHeader.Status::Approved);
                    EndYearTransferHeader.Modify;
                    // Variant := EndYearTransferHeader;
                end;//


            //ATM Applications
            Database::"ATM Applications":
                begin
                    RecRef.SetTable(ATMApplications);
                    ATMApplications.Validate(Status, ATMApplications.Status::Approved);
                    ATMApplications.Modify;
                    ATMApplications."Approval Date" := Today;
                    ATMApplications."Approved  By" := UserId;
                    //Variant := ATMApplications;
                end;//
                    //ATM Linking Applications
            Database::"ATM Linking Applications":
                begin
                    RecRef.SetTable(ATMLinkingApplications);
                    ATMLinkingApplications.Validate(Status, ATMLinkingApplications.Status::Approved);
                    ATMLinkingApplications.Modify;
                    ATMLinkingApplications."Approval Date" := Today;
                    ATMLinkingApplications."Approved  By" := UserId;
                    // Variant := ATMLinkingApplications;
                end;//
            //Recovery Header
            Database::"Recovery Header":
                begin
                    RecRef.SetTable(RecoveryHeader);
                    RecoveryHeader.Validate(Status, RecoveryHeader.Status::Approved);
                    RecoveryHeader.Modify;
                    RecoveryHeader."Approval Date" := Today;
                    RecoveryHeader."Approved  By" := UserId;
                    // Variant := RecoveryHeader;
                end;//
                    //Checkoff
            Database::"Checkoff Header":
                begin
                    RecRef.SetTable(Checkoff);
                    Checkoff.Validate(Status, Checkoff.Status::Approved);
                    Checkoff.Modify;
                    //Variant := Checkoff;
                end;//

            //Membership Closure
            Database::"Membership closure":
                begin
                    RecRef.SetTable(MembClosure);
                    MembClosure.Validate(Status, MembClosure.Status::Approved);
                    MembClosure.Modify;
                    // Variant := MembClosure;
                end;//

            //Loan Rescheduling
            Database::"Loan Rescheduling":
                begin
                    RecRef.SetTable(LoanRescheduling);
                    LoanRescheduling.Validate(Status, LoanRescheduling.Status::Approved);
                    LoanRescheduling.Modify;
                    // Variant := LoanRescheduling;
                end;//

            //Member Withdrawal
            Database::"Member withdrawal Notice":
                begin
                    RecRef.SetTable(MemberwithdrawalNotice);
                    MemberwithdrawalNotice.Validate(Status, MemberwithdrawalNotice.Status::Approved);
                    MemberwithdrawalNotice.Modify;
                    // Variant := MemberwithdrawalNotice;
                end;
            //

            //Gurantor Substitution
            Database::"Guarantors Substitution":
                begin
                    RecRef.SetTable(GuarantorsSubstitution);
                    GuarantorsSubstitution.Validate(Status, GuarantorsSubstitution.Status::Approved);
                    GuarantorsSubstitution.Modify;
                    // Variant := GuarantorsSubstitution;
                end;
            //

            //Loan Recovery
            Database::"Loan Recovery Header":
                begin
                    RecRef.SetTable(LoanRecoveryHeader);
                    LoanRecoveryHeader.Validate(Status, LoanRecoveryHeader.Status::Approved);
                    LoanRecoveryHeader.Modify;
                    // Variant := LoanRecoveryHeader;
                end;
            //

            //Bond
            Database::Bond:
                begin
                    RecRef.SetTable(Bond);
                    Bond.Validate("Bond Status", Bond."bond status"::Approved);
                    Bond.Modify;
                    // Variant := Bond;
                end;
            //

            //Sink Fund
            Database::"BBF Requisation Header":
                begin
                    RecRef.SetTable(BBFRequisationHeader);
                    BBFRequisationHeader.Validate(Status, BBFRequisationHeader.Status::Approved);
                    BBFRequisationHeader.Modify;
                    // Variant := BBFRequisationHeader;
                end;

            //BDE Management
            Database::"BDE Management Header":
                begin
                    RecRef.SetTable(BDEManagementHeader);
                    BDEManagementHeader.Validate(Status, BDEManagementHeader.Status::Approved);
                    BDEManagementHeader.Modify;
                    //Variant := BDEManagementHeader;
                end;
            //

            //Delegate Groups Applicationss
            Database::"Delegate Groups Applicationss":
                begin
                    RecRef.SetTable(DelegateGroupsApplicationss);
                    DelegateGroupsApplicationss.Validate(Status, DelegateGroupsApplicationss.Status::Approved);
                    DelegateGroupsApplicationss.Modify;
                    // Variant := DelegateGroupsApplicationss;
                end;
            //Delegate Group Mem Retirements
            Database::"Delegate Group Mem Retirements":
                begin
                    RecRef.SetTable(DelegateGroupMemRetirements);
                    DelegateGroupMemRetirements.Validate(Status, DelegateGroupMemRetirements.Status::Approved);
                    DelegateGroupMemRetirements.Modify;
                    // Variant := DelegateGroupMemRetirements;
                end;
            //Delegates Payment
            Database::"Delegates Payment":
                begin
                    RecRef.SetTable(DelegatesPayment);
                    DelegatesPayment.Validate(Status, DelegatesPayment.Status::Approved);
                    DelegatesPayment."Approval Date" := Today;
                    DelegatesPayment.Modify;
                    // Variant := DelegatesPayment;
                end;

            //Jobs
            Database::"HR Jobs":
                begin
                    RecRef.SetTable(HRJobs);
                    HRJobs.Validate(Status, HRJobs.Status::Approved);
                    HRJobs.Modify;
                    //Variant := HRJobs;
                end;
            //HR Jobs
            //HR leave Planner
            Database::"HR Leave Planner Header":
                begin
                    RecRef.SetTable(leavePlanner);
                    leavePlanner.Validate(Status, leavePlanner.Status::Approved);
                    leavePlanner.Modify;
                    //Variant := leavePlanner;
                end;
            //HR Intern Requisition
            Database::"HR Interns Requisition":
                begin
                    RecRef.SetTable(HRInternReq);
                    HRInternReq.Validate(Status, HRInternReq.Status::Approved);
                    HRInternReq.Modify;
                    // Variant := HRInternReq;
                end;
            //HR Intern Requisition

            //Employee Requisition
            Database::"HR Employee Requisitions":
                begin
                    RecRef.SetTable(Hrempreq);
                    Hrempreq.Validate("Approval Status", Hrempreq."approval status"::Approved);
                    Hrempreq.Modify;
                    // Variant := Hrempreq;
                end;

            //Leave
            //TODO Database::"HR Leave Application":
            // begin
            //    RecRef.SetTable(Leave);
            //    Leave.Validate(Status,Leave.Status::Approved);
            //    Leave.Modify;
            //    Leave.CreateLeaveLedgerEntries;
            //    Variant := Leave;
            //   end;

            //Appraisal Appeal
            Database::"HR Appraissal Appeal":
                begin
                    RecRef.SetTable(AppraisalAppeal);
                    AppraisalAppeal.Validate(Status, AppraisalAppeal.Status::Approved);
                    AppraisalAppeal.Modify;
                    // Variant := AppraisalAppeal;
                end;

            //Disciplinary Appeal
            Database::"HRDisciplinary Appeal":
                begin
                    RecRef.SetTable(DisciplinaryAppeal);
                    DisciplinaryAppeal.Validate(Status, DisciplinaryAppeal.Status::Approved);
                    DisciplinaryAppeal.Modify;
                    // Variant := DisciplinaryAppeal;
                end;

            //Disciplinary Withdrawal
            Database::"HRDisciplinary Case Withdrawal":
                begin
                    RecRef.SetTable(DiscWithdrawal);
                    DiscWithdrawal.Validate(Status, DiscWithdrawal.Status::Approved);
                    DiscWithdrawal.Modify;
                    //  Variant := DiscWithdrawal;
                end;



            //Disciplinary
            Database::"HR Disciplinary Cases NCA":
                begin
                    RecRef.SetTable(Disciplinary);
                    Disciplinary.Validate(Status, Disciplinary.Status::Approved);
                    Disciplinary.Modify;
                    // Variant := Disciplinary;
                end;


            //Training
            Database::"HR Training App Header":
                begin
                    RecRef.SetTable(hrtraining);
                    hrtraining.Validate(Status, hrtraining.Status::Approved);
                    hrtraining.Modify;
                    // Variant := hrtraining;
                end;

            //Training
            Database::"HR Training Needs":
                begin
                    RecRef.SetTable(TNeed);
                    TNeed.Validate(Status, TNeed.Status::Approved);
                    TNeed.Modify;
                    //Variant := TNeed;
                end;
            //Hr Transport hrtransport
            Database::"HR Transport Requisition Head":
                begin
                    RecRef.SetTable(hrtransport);
                    hrtransport.Validate(Status, hrtransport.Status::Approved);
                    hrtransport.Modify;
                    //Variant := hrtransport;
                end;

            //Hr Emplpoyee Transfer EmpTrans
            Database::"HR Employee Transfer Header":
                begin
                    RecRef.SetTable(EmpTrans);
                    EmpTrans.Validate(Status, EmpTrans.Status::Approved);
                    EmpTrans.Modify;
                    //Variant := EmpTrans;
                end;
            //Staff Loan
            Database::"prSalary Advance":
                begin
                    RecRef.SetTable(StaffLoan);
                    StaffLoan.Validate(Status, StaffLoan.Status::Approved);
                    StaffLoan.Modify;
                    // Variant := StaffLoan;
                end;
            //end HR

            // MSACCO

            //M-SACCO PIN
            Database::"M-SACCO Change PIN No":
                begin
                    RecRef.SetTable(MsaccoPIN);
                    MsaccoPIN.Validate(Status, MsaccoPIN.Status::Approved);
                    MsaccoPIN.Modify;
                    //Variant := MsaccoPIN;
                end;

            //M-SACCO Applications
            Database::"M-SACCO Applications":
                begin
                    RecRef.SetTable(MsaccoApp);
                    MsaccoApp.Validate(Status, MsaccoApp.Status::Approved);
                    MsaccoApp.Modify;
                    //Variant := MsaccoApp;
                end;

            //agent app
            Database::"Agent Applications Two":
                begin
                    RecRef.SetTable(AgentApplications);
                    AgentApplications.Validate(Status, AgentApplications.Status::Approved);
                    AgentApplications."Date Approved" := Today;
                    AgentApplications."Time Approved" := Time;
                    AgentApplications."Approved By" := UserId;
                    AgentApplications.Modify;
                    //Variant := AgentApplications;
                    Message('Approved');
                end;//
                    //leave
            Database::"HR Leave Application":
                begin
                    RecRef.SetTable(HRLeaveApplication);
                    HRLeaveApplication.Validate(Status, HRLeaveApplication.Status::Approved);
                    HRLeaveApplication.Modify;
                    //Variant := HRLeaveApplication;
                end;//

            else
                Error(UnsupportedRecordTypeErr, RecRef.Caption);
        end
    end;

    [EventSubscriber(
    ObjectType::Codeunit,
    Codeunit::"Approvals Mgmt.",
    'OnSetStatusToPendingApproval',
    '', false, false)]
    local procedure MyOnSetStatusToPendingApproval(RecRef: RecordRef; var Variant: Variant; var IsHandled: Boolean)
    begin
        // Call your custom handler
        //SetStatusToPending(Variant);

        // Tell the workflow engine this is handled
        IsHandled := true;
    end;



    procedure SetStatusToPending(RecRef: RecordRef; var Handled: Boolean)
    var

        PaymentsHeader: Record "Payments Header";
        StaffClaimsHeader: Record "Staff Claims Header";
        StaffAdvanceHeader: Record "Staff Advance Header";
        StaffAdvanceSurrenderHeader: Record "Staff Advance Surrender Header";
        ImprestHeader: Record "Imprest Header";
        ImprestSurrenderHeader: Record "Imprest Surrender Header";
        StoreRequistionHeader: Record "Store Requistion Header";
        InterBankTransfers: Record "InterBank Transfers";
        OvertimeClaimHeader: Record "Overtime Claim Header";
        Budget: Record "G/L Budget Name";
        Workplan: Record Workplan;
        WorkplanActivities: Record "Workplan Activities";
        Vote: Record "Vote Transfer";
        AssetTransfer: Record "Asset Transfer";
        PaymentsHeaderBoard: Record "Payments Header Board";
        Vendor: Record Vendor;
        ctrans: Record "Cashier Transactions";
        Sal: Record "Salary Header";
        MemberAppl: Record "Member Application";
        SAccountAppl: Record "Savings Account Application";
        EFTAppl: Record "EFT Transfer Header";
        STOAppl: Record "Standing Order Header";
        StandingOrderControl: Record "Standing Order Control";
        DeactivateReactivateHeader: Record "Reactivate/Deactivate Header";
        DocExempts: Record "Document Exemptions Auth.";
        Loans: Record Loans;
        ProductFactoryApplication: Record "Product Factory Application";
        SecuritiesRegister: Record "Securities Register";
        BankersC: Record "Bankers Cheque Application";
        BankC: Record "Cheque Book Application";
        OD: Record "Over Draft Authorisation";
        ACT: Record "Account Transfer Header";
        TREAS: Record "Treasury Cashier Transactions";
        INV: Record "Investment Header";
        CHQ: Record "Cheque Receipts";
        LoanBatch: Record "Loan Disbursement Header";
        DividendsSimulationHeader: Record "Dividend Simulation Header";
        InterestHeader: Record "Interest Header";
        SavingsInterestHeader: Record "Savings Interest Header";
        EndYearTransferHeader: Record "End Year Transfer Header";
        ATMApplications: Record "ATM Applications";
        ATMLinkingApplications: Record "ATM Linking Applications";
        Checkoff: Record "Checkoff Header";
        MembClosure: Record "Membership closure";
        LoanRescheduling: Record "Loan Rescheduling";
        MemberwithdrawalNotice: Record "Member withdrawal Notice";
        GuarantorsSubstitution: Record "Guarantors Substitution";
        LoanRecoveryHeader: Record "Loan Recovery Header";
        Bond: Record Bond;
        BDEManagementHeader: Record "BDE Management Header";
        DelegateGroupsApplicationss: Record "Delegate Groups Applicationss";
        DelegateGroupMemRetirements: Record "Delegate Group Mem Retirements";
        DelegatesPayment: Record "Delegates Payment";
        HRJobs: Record "HR Jobs";
        Hrempreq: Record "HR Employee Requisitions";
        Leave: Record "HR Leave Application";
        hrtraining: Record "HR Training App Header";
        hrtransport: Record "HR Transport Requisition Head";
        EmpTrans: Record "HR Employee Transfer Header";
        HRInternReq: Record "HR Interns Requisition";
        leavePlanner: Record "HR Leave Planner Header";
        MsaccoPIN: Record "M-SACCO Change PIN No";
        MsaccoApp: Record "M-SACCO Applications";
        StaffLoan: Record "prSalary Advance";
        TNeed: Record "HR Training Needs";
        SecuritiesCollectionRegister: Record "Securities Collection Register";
        BBFRequisationHeader: Record "BBF Requisation Header";
        Disciplinary: Record "HR Disciplinary Cases NCA";
        AppraisalAppeal: Record "HR Appraissal Appeal";
        DisciplinaryAppeal: Record "HRDisciplinary Appeal";
        DiscWithdrawal: Record "HRDisciplinary Case Withdrawal";
        RecoveryHeader: Record "Recovery Header";
        loandisbursementheader: Record "Loan Disbursement Header";
        MPESAChangeTransactions: Record "M-PESA Change Transactions";
        AgentApplications: Record "Agent Applications Two";
        ChequeClearence: Record "Cheque Clearence";
        HRLeaveApplication: Record "HR Leave Application";
    begin
        // RecRef.GetTable(Variant);
        case RecRef.Number of
            Database::"Payments Header":
                begin
                    RecRef.SetTable(PaymentsHeader);
                    PaymentsHeader.Validate(Status, PaymentsHeader.Status::"Pending Approval");
                    PaymentsHeader.Modify;
                    //Variant := PaymentsHeader;
                end;
            //loandisbursementheader
            Database::"Loan Disbursement Header":
                begin
                    RecRef.SetTable(loandisbursementheader);
                    loandisbursementheader.Validate(Status, loandisbursementheader.Status::Pending);
                    loandisbursementheader.Modify;
                    //Variant := StaffClaimsHeader;
                end;

            Database::"Staff Claims Header":
                begin
                    RecRef.SetTable(StaffClaimsHeader);
                    StaffClaimsHeader.Validate(Status, StaffClaimsHeader.Status::"Pending Approval");
                    StaffClaimsHeader.Modify;
                    //Variant := StaffClaimsHeader;
                end;
            Database::"Staff Advance Header":
                begin
                    RecRef.SetTable(StaffAdvanceHeader);
                    StaffAdvanceHeader.Validate(Status, StaffAdvanceHeader.Status::"Pending Approval");
                    StaffAdvanceHeader.Modify;
                    //Variant := StaffAdvanceHeader;
                end;
            Database::"Staff Advance Surrender Header":
                begin
                    RecRef.SetTable(StaffAdvanceSurrenderHeader);
                    StaffAdvanceSurrenderHeader.Validate(Status, StaffAdvanceSurrenderHeader.Status::"Pending Approval");
                    StaffAdvanceSurrenderHeader.Modify;
                    //Variant := StaffAdvanceSurrenderHeader;
                end;
            Database::"Imprest Header":
                begin
                    RecRef.SetTable(ImprestHeader);
                    ImprestHeader.Validate(Status, ImprestHeader.Status::"Pending Approval");
                    ImprestHeader.Modify;
                    //Variant := ImprestHeader;
                end;
            Database::"Imprest Surrender Header":
                begin
                    RecRef.SetTable(ImprestSurrenderHeader);
                    ImprestSurrenderHeader.Validate(Status, ImprestSurrenderHeader.Status::"Pending Approval");
                    ImprestSurrenderHeader.Modify;
                    //Variant := ImprestSurrenderHeader;
                end;
            Database::"Store Requistion Header":
                begin
                    RecRef.SetTable(StoreRequistionHeader);
                    StoreRequistionHeader.Validate(Status, StoreRequistionHeader.Status::"Pending Approval");
                    StoreRequistionHeader.Modify;
                    //Variant := StoreRequistionHeader;
                end;
            Database::"InterBank Transfers":
                begin
                    RecRef.SetTable(InterBankTransfers);
                    InterBankTransfers.Validate(Status, InterBankTransfers.Status::"Pending Approval");
                    InterBankTransfers.Modify;
                    //Variant := InterBankTransfers;
                end;
            Database::"Overtime Claim Header":
                begin
                    RecRef.SetTable(OvertimeClaimHeader);
                    OvertimeClaimHeader.Validate(Status, OvertimeClaimHeader.Status::"Pending Approval");
                    OvertimeClaimHeader.Modify;
                    //Variant := OvertimeClaimHeader;
                end;
            Database::"G/L Budget Name":
                begin
                    RecRef.SetTable(Budget);
                    Budget.Validate(Status, Budget.Status::"Pending Approval");
                    Budget.Modify;
                    //Variant := Budget;
                end;
            Database::Workplan:
                begin
                    RecRef.SetTable(Workplan);
                    Workplan.Validate(Status, Workplan.Status::"Pending Approval");
                    Workplan.Modify;
                    //Variant := Workplan;
                end;
            Database::"Vote Transfer":
                begin
                    RecRef.SetTable(Vote);
                    Vote.Validate(Status, Vote.Status::"Pending Approval");
                    Vote.Modify;
                    //Variant := Vote;
                end;
            Database::"Asset Transfer":
                begin
                    RecRef.SetTable(AssetTransfer);
                    AssetTransfer.Validate(Status, AssetTransfer.Status::"Pending Approval");
                    AssetTransfer.Modify;
                    //Variant := AssetTransfer;
                end;
            Database::"Payments Header Board":
                begin
                    RecRef.SetTable(PaymentsHeaderBoard);
                    PaymentsHeaderBoard.Validate(Status, PaymentsHeaderBoard.Status::"Pending Approval");
                    PaymentsHeaderBoard.Modify;
                    //Variant := PaymentsHeaderBoard;
                end;
            Database::Vendor:
                begin
                    RecRef.SetTable(Vendor);
                    Vendor.Validate(Status, Vendor.Status::"Pending Approval");
                    Vendor.Modify;
                    //Variant := Vendor;
                end;
            Database::"Cashier Transactions":
                begin
                    RecRef.SetTable(ctrans);
                    ctrans.Validate(Status, ctrans.Status::"Pending Approval");
                    ctrans.Modify;
                    //Variant := ctrans;
                end;
            Database::"Cheque Clearence":
                begin
                    RecRef.SetTable(ChequeClearence);
                    ChequeClearence.Validate(Status, ChequeClearence.Status::"Pending Approval");
                    ChequeClearence.Modify;
                    //Variant := ChequeClearence;
                end;
            Database::"Document Exemptions Auth.":
                begin
                    RecRef.SetTable(DocExempts);
                    DocExempts.Validate(Status, DocExempts.Status::"Pending Approval");
                    DocExempts.Modify;
                    //Variant := DocExempts;
                end;
            Database::"Salary Header":
                begin
                    RecRef.SetTable(Sal);
                    Sal.Validate(Status, Sal.Status::Pending);
                    Sal.Modify;
                    //Variant := Sal;
                end;
            Database::"Bankers Cheque Application":
                begin
                    RecRef.SetTable(BankersC);
                    BankersC.Validate(Status, BankersC.Status::"Pending Approval");
                    BankersC.Modify;
                    //Variant := BankersC;
                end;
            Database::"Cheque Book Application":
                begin
                    RecRef.SetTable(BankC);
                    BankC.Validate(Status, BankC.Status::"Pending Approval");
                    BankC.Modify;
                    //Variant := BankC;
                end;
            Database::"Over Draft Authorisation":
                begin
                    RecRef.SetTable(OD);
                    OD.Validate(Status, OD.Status::Pending);
                    OD.Modify;
                    //Variant := OD;
                end;
            Database::"Account Transfer Header":
                begin
                    RecRef.SetTable(ACT);
                    ACT.Validate(Status, ACT.Status::"Pending Approval");
                    ACT.Modify;
                    //Variant := ACT;
                end;
            Database::"Treasury Cashier Transactions":
                begin
                    RecRef.SetTable(TREAS);
                    TREAS.Validate(Status, TREAS.Status::Pending);
                    TREAS.Modify;
                    //Variant := TREAS;
                end;
            Database::"Investment Header":
                begin
                    RecRef.SetTable(INV);
                    INV.Validate(Status, INV.Status::"Pending Approval");
                    INV.Modify;
                    //Variant := INV;
                end;
            Database::"Cheque Receipts":
                begin
                    RecRef.SetTable(CHQ);
                    CHQ.Validate(Status, INV.Status::"Pending Approval");
                    CHQ.Modify;
                    //Variant := CHQ;
                end;
            Database::"Member Application":
                begin
                    RecRef.SetTable(MemberAppl);
                    MemberAppl.Validate(Status, MemberAppl.Status::Pending);
                    MemberAppl.Modify;
                    //Variant := MemberAppl;
                end;
            Database::"Savings Account Application":
                begin
                    RecRef.SetTable(SAccountAppl);
                    SAccountAppl.Validate(Status, SAccountAppl.Status::Pending);
                    SAccountAppl.Modify;
                    //Variant := SAccountAppl;
                end;
            Database::"EFT Transfer Header":
                begin
                    RecRef.SetTable(EFTAppl);
                    EFTAppl.Validate(Status, EFTAppl.Status::Pending);
                    EFTAppl.Modify;
                    //Variant := EFTAppl;
                end;
            Database::"Standing Order Header":
                begin
                    RecRef.SetTable(STOAppl);
                    STOAppl.Validate(Status, STOAppl.Status::Pending);
                    STOAppl.Modify;
                    //Variant := STOAppl;
                end;
            Database::"Standing Order Control":
                begin
                    RecRef.SetTable(StandingOrderControl);
                    StandingOrderControl.Validate(Status, StandingOrderControl.Status::Pending);
                    StandingOrderControl.Modify;
                    //Variant := StandingOrderControl;
                end;
            Database::"Dividend Simulation Header":
                begin
                    RecRef.SetTable(DividendsSimulationHeader);
                    DividendsSimulationHeader.Validate(Status, DividendsSimulationHeader.Status::Pending);
                    DividendsSimulationHeader.Modify;
                    //Variant := DividendsSimulationHeader;
                end;
            Database::"Reactivate/Deactivate Header":
                begin
                    RecRef.SetTable(DeactivateReactivateHeader);
                    DeactivateReactivateHeader.Validate(Status, DeactivateReactivateHeader.Status::Pending);
                    DeactivateReactivateHeader.Modify;
                    //Variant := DeactivateReactivateHeader;
                end;
            Database::Loans:
                begin
                    RecRef.SetTable(Loans);
                    Loans.Validate(Status, Loans.Status::Pending);
                    Loans."Loan Appraised By" := UserId;
                    Loans.Modify;
                    //Variant := Loans;
                end;
            Database::"Reversal Entry":
                begin
                    RecRef.SetTable(ReversalEntry);
                    ReversalEntry."Reversal Appraised By" := UserId;
                    ReversalEntry.Modify;
                    //Variant := ReversalEntry;
                end;
            Database::"Securities Register":
                begin
                    RecRef.SetTable(SecuritiesRegister);
                    SecuritiesRegister.Validate(Status, SecuritiesRegister.Status::Pending);
                    SecuritiesRegister.Modify;
                    //Variant := SecuritiesRegister;
                end;
            // Database::"Securities Collection Register":

            else
                Error(UnsupportedRecordTypeErr, RecRef.Caption);
        end
    end;
}

