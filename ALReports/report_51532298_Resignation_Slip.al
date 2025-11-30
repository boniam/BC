// #pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
// Report 51532298 "Resignation Slip"
// {
//     DefaultLayout = RDLC;
//     RDLCLayout = './Layouts/Resignation Slip.rdlc';

//     dataset
//     {
//         dataitem("Membership closure";"Membership closure")
//         {
//             DataItemTableView = sorting("No.");
//             RequestFilterFields = "No.";
//             column(ReportForNavId_7301; 7301)
//             {
//             }
//             column(FORMAT_TODAY_0_4_;Format(Today,0,4))
//             {
//             }
//             column(CurrReport_PAGENO;CurrReport.PageNo)
//             {
//             }
//             column(USERID;UserId)
//             {
//             }
//             column(CompanyInfo__Address_2_;Company."Address 2")
//             {
//             }
//             column(CompanyInfo_Address;Company.Address)
//             {
//             }
//             column(Company_Name;Company.Name)
//             {
//             }
//             column(Company_Picture;Company.Picture)
//             {
//             }
//             column(Members__No__;"No.")
//             {
//             }
//             column(Members_Name;"Membership closure"."Member Name")
//             {
//             }
//             column(Members_ID;"Membership closure"."ID No.")
//             {
//             }
//             column(Amount;Amount)
//             {
//             }
//             column(product;Product)
//             {
//             }
//             column(Interests;"Membership closure"."Total Interest")
//             {
//             }
//             column(Loan;"Membership closure"."Total Loan")
//             {
//             }
//             column(Refund;Refund)
//             {
//             }
//             column(WithdrawalFee;FWithdrawal)
//             {
//             }
//             column(ChargeAmount;ChargeAmount)
//             {
//             }
//             dataitem("Account Closure Line";"Account Closure Line")
//             {
//                 DataItemLink = "Member No."=field("Member No.");
//                 column(ReportForNavId_3; 3)
//                 {
//                 }
//                 column(No_AccountClosureLine;"Account Closure Line"."No.")
//                 {
//                 }
//                 column(AccountNo_AccountClosureLine;"Account Closure Line"."Account No.")
//                 {
//                 }
//                 column(Name_AccountClosureLine;"Account Closure Line".Name)
//                 {
//                 }
//                 column(ProductType_AccountClosureLine;"Account Closure Line"."Product Type")
//                 {
//                 }
//                 column(Balance_AccountClosureLine;"Account Closure Line".Balance)
//                 {
//                 }
//                 column(Close_AccountClosureLine;"Account Closure Line".Close)
//                 {
//                 }
//                 column(MemberNo_AccountClosureLine;"Account Closure Line"."Member No.")
//                 {
//                 }
//             }

//             trigger OnAfterGetRecord()
//             begin
//                 WithdrawalFee:=0;
//                 NetPayable:=0;
//                 FWithdrawal:=0;
//                 UBFRefund:=0;


//                 FWithdrawal:=GenSetUp."Withdrawal Fee";
//                 AccountClosure.Reset;
//                 AccountClosure.SetRange(AccountClosure."Member No.","Membership closure"."Member No.");
//                 if AccountClosure.Find('-') then begin
//                   repeat
//                   NetPayable:=NetPayable+(AccountClosure.Balance*-1);
//                   Product:=AccountClosure."Product Type";
//                   Amount:=AccountClosure.Balance;
//                   until AccountClosure.Next=0;
//                   end;

//                 //*********************Premature Withdrawal
//                       MemberwithdrawalNotice.Reset;
//                       MemberwithdrawalNotice.SetRange(MemberwithdrawalNotice."Member No.","Member No.");
//                       MemberwithdrawalNotice.SetRange(MemberwithdrawalNotice.Status,MemberwithdrawalNotice.Status::Approved);
//                       if MemberwithdrawalNotice.Find('+') then begin
//                         if MemberwithdrawalNotice."Maturity Date">"Closing Date" then begin
//                           TransactionTypes.Reset;
//                           TransactionTypes.SetRange(TransactionTypes.Type,TransactionTypes.Type::"Member Withdrawal");
//                           if TransactionTypes.Find('-') then begin
//                             end;

//                           //Charges
//                           TCharges:=0;

//                           TransactionCharges.Reset;
//                           TransactionCharges.SetRange(TransactionCharges."Transaction Type",TransactionTypes.Code);
//                           if TransactionCharges.Find('-') then begin
//                           repeat

//                           ChargeAmount:=0;
//                           if TransactionCharges."Charge Type"=TransactionCharges."charge type"::"% of Amount" = true then
//                           ChargeAmount:=("Member Savings"*TransactionCharges."Percentage of Amount")*0.01
//                           else ChargeAmount:=TransactionCharges."Charge Amount";

//                           if TransactionCharges."Charge Type" = TransactionCharges."charge type"::Staggered then begin

//                           TransactionCharges.TestField(TransactionCharges."Staggered Charge Code");

//                           TariffDetails.Reset;
//                           TariffDetails.SetRange(TariffDetails.Code,TransactionCharges."Staggered Charge Code");
//                           if TariffDetails.Find('-') then begin
//                           repeat
//                           if ("Member Savings" >= TariffDetails."Lower Limit") and ("Member Savings" <= TariffDetails."Upper Limit") then begin
//                           if TariffDetails."Use Percentage"=true then begin
//                             ChargeAmount:="Membership closure"."Member Savings"*TariffDetails.Percentage*0.01;
//                           end else begin
//                           ChargeAmount := TariffDetails."Charge Amount"
//                           end;
//                           end;
//                           until TariffDetails.Next =0;
//                           end;
//                           end;

//                         until TransactionCharges.Next=0;
//                       end;
//                     end;
//                   end else begin
//                           TransactionTypes.Reset;
//                           TransactionTypes.SetRange(TransactionTypes.Type,TransactionTypes.Type::"Member Withdrawal");
//                           if TransactionTypes.Find('-') then begin
//                             end;

//                           //Charges
//                           TCharges:=0;

//                           TransactionCharges.Reset;
//                           TransactionCharges.SetRange(TransactionCharges."Transaction Type",TransactionTypes.Code);
//                           if TransactionCharges.Find('-') then begin
//                           repeat

//                           ChargeAmount:=0;
//                           if TransactionCharges."Charge Type"=TransactionCharges."charge type"::"% of Amount" = true then
//                           ChargeAmount:=("Member Savings"*TransactionCharges."Percentage of Amount")*0.01
//                           else ChargeAmount:=TransactionCharges."Charge Amount";

//                           if TransactionCharges."Charge Type" = TransactionCharges."charge type"::Staggered then begin

//                           TransactionCharges.TestField(TransactionCharges."Staggered Charge Code");

//                           TariffDetails.Reset;
//                           TariffDetails.SetRange(TariffDetails.Code,TransactionCharges."Staggered Charge Code");
//                           if TariffDetails.Find('-') then begin
//                           repeat
//                           if ("Member Savings" >= TariffDetails."Lower Limit") and ("Member Savings" <= TariffDetails."Upper Limit") then begin
//                           if TariffDetails."Use Percentage"=true then begin
//                             ChargeAmount:="Membership closure"."Member Savings"*TariffDetails.Percentage*0.01;
//                           end else begin
//                           ChargeAmount := TariffDetails."Charge Amount"
//                           end;
//                           end;
//                           until TariffDetails.Next =0;
//                           end;
//                           end;
//                          until TransactionCharges.Next=0;
//                          end;
//                     end;
//                 Refund:="Deposit Refundable"-WithdrawalFee-ChargeAmount;
//                 if Refund<0 then
//                   Refund:=0;
//             end;

//             trigger OnPreDataItem()
//             begin
//                 if Company.Get() then
//                 Company.CalcFields(Company.Picture);

//                   GenSetUp.Get();
//             end;
//         }
//     }

//     requestpage
//     {

//         layout
//         {
//         }

//         actions
//         {
//         }
//     }

//     labels
//     {
//     }

//     var
//         WithdrawalFee: Decimal;
//         NetRefund: Decimal;
//         FWithdrawal: Decimal;
//         NetPayable: Decimal;
//         FOSAInterest: Decimal;
//         FExpenses: Decimal;
//         CICLoan: Decimal;
//         InsFund: Decimal;
//         UnpaidDividends: Decimal;
//         Account: Record "Savings Accounts";
//         Company: Record "Company Information";
//         UBFRefund: Decimal;
//         GenSetUp: Record "General Set-Up";
//         Vend: Record Vendor;
//         CurrReport_PAGENOCaptionLbl: label 'Page';
//         ACCOUNT_CLOSURE_SLIPCaptionLbl: label 'ACCOUNT CLOSURE SLIP';
//         Member_No_CaptionLbl: label 'Member No.';
//         Current_Oustanding_LoanCaptionLbl: label 'Current Oustanding Loan';
//         Deposit_ContributionCaptionLbl: label 'Deposit Contribution';
//         Other_DeductionsCaptionLbl: label 'Other Deductions';
//         Insurance_Fund_CaptionLbl: label 'Insurance Fund ';
//         ADD__Unpaid_DividendsCaptionLbl: label 'ADD: Unpaid Dividends';
//         LESS_CaptionLbl: label 'LESS:';
//         ADD_CaptionLbl: label 'ADD:';
//         Net_RefundCaptionLbl: label 'Net Refund';
//         Withdrawal_FeesCaptionLbl: label 'Withdrawal Fees';
//         Batch_No_CaptionLbl: label 'Batch No.';
//         Prepared_By__________________________________________________________________________________________________________________Lbl: label 'Prepared By: ....................................................................................................................................................................';
//         Approved_By__________________________________________________________________________________________________________________Lbl: label 'Approved By: ....................................................................................................................................................................';
//         Signature_Date_______________________________________________________________________________________________________________Lbl: label 'Signature/Date: ....................................................................................................................................................................';
//         Signature_Date____________________________________________________________________________________________________________000Lbl: label 'Signature/Date: ....................................................................................................................................................................';
//         Member_StatusCaptionLbl: label 'Member Status';
//         FOSA_Accrued_InterestCaptionLbl: label 'FOSA Accrued Interest';
//         FOSA_Current_Oustanding_LoanCaptionLbl: label 'FOSA Current Oustanding Loan';
//         Shares_CapitalCaptionLbl: label 'Shares Capital';
//         Funeral_ExpensesCaptionLbl: label 'Funeral Expenses';
//         Under_Excess_InsuranceCaptionLbl: label 'Under/Excess Insurance';
//         Capital_ReserveCaptionLbl: label 'Capital Reserve';
//         Insurance__CIC_CaptionLbl: label 'Insurance (CIC)';
//         TotalCaptionLbl: label 'Total';
//         TotalCaption_Control1102760055Lbl: label 'Total';
//         UBF_Refund_CaptionLbl: label 'UBF Refund ';
//         AccountClosure: Record "Account Closure Line";
//         Product: Code[20];
//         Amount: Decimal;
//         MemberwithdrawalNotice: Record "Member withdrawal Notice";
//         TransactionTypes: Record "Transaction Types";
//         TransactionCharges: Record "Transaction Charges";
//         TCharges: Decimal;
//         ChargeAmount: Decimal;
//         TariffDetails: Record "Tiered Charges Lines";
//         Refund: Decimal;
// }

//TODO