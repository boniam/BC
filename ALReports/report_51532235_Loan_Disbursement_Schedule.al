#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532235 "Loan Disbursement Schedule"
{
    // show the following: member no, employer code, applied and approved amount,external clearnce, top up and place to sign
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Loan Disbursement Schedule.rdlc';


    dataset
    {
        dataitem("Loan Disbursement Header";"Loan Disbursement Header")
        {
            column(ReportForNavId_1; 1)
            {
            }
            column(CompName;CompanyCode.Name)
            {
            }
            column(CompPicture;CompanyCode.Picture)
            {
            }
            column(CompAddress;CompanyCode.Address)
            {
            }
            column(HeaderNo;"Loan Disbursement Header"."No.")
            {
            }
            column(DisDate;"Loan Disbursement Header"."Date Posted")
            {
            }
            column(TotalAmount_LoanDisbursementHeader;"Loan Disbursement Header"."Total Amount")
            {
            }
            column(GlobalDimension1Code_LoanDisbursementHeader;"Loan Disbursement Header"."Global Dimension 1 Code")
            {
            }
            column(Status_LoanDisbursementHeader;"Loan Disbursement Header".Status)
            {
            }
            column(PaymentType_LoanDisbursementHeader;"Loan Disbursement Header"."Payment Type")
            {
            }
            column(GlobalDimension2Code_LoanDisbursementHeader;"Loan Disbursement Header"."Global Dimension 2 Code")
            {
            }
            column(ResponsibilityCenter_LoanDisbursementHeader;"Loan Disbursement Header"."Responsibility Center")
            {
            }
            column(NoofLoans_LoanDisbursementHeader;"Loan Disbursement Header"."No of Loans")
            {
            }
            column(DateCreated_LoanDisbursementHeader;"Loan Disbursement Header"."Date Created")
            {
            }
            column(PreparedBy_LoanDisbursementHeader;"Loan Disbursement Header"."Prepared By")
            {
            }
            dataitem("Loan Disbursement Lines";"Loan Disbursement Lines")
            {
                DataItemLink = No=field("No.");
                column(ReportForNavId_12; 12)
                {
                }
                column(PayMode_LoanDisbursementLines;"Loan Disbursement Lines"."Pay Mode")
                {
                }
                column(ChequeNo_LoanDisbursementLines;"Loan Disbursement Lines"."Cheque No")
                {
                }
                column(ChequeDate_LoanDisbursementLines;"Loan Disbursement Lines"."Cheque Date")
                {
                }
                column(BankCode_LoanDisbursementLines;"Loan Disbursement Lines"."Bank Code")
                {
                }
                column(AccountNo_LoanDisbursementLines;"Loan Disbursement Lines"."Account No.")
                {
                }
                column(NoSeries_LoanDisbursementLines;"Loan Disbursement Lines"."No. Series")
                {
                }
                column(AccountName_LoanDisbursementLines;"Loan Disbursement Lines"."Account Name")
                {
                }
                column(Posted_LoanDisbursementLines;"Loan Disbursement Lines".Posted)
                {
                }
                column(DatePosted_LoanDisbursementLines;"Loan Disbursement Lines"."Date Posted")
                {
                }
                column(TimePosted_LoanDisbursementLines;"Loan Disbursement Lines"."Time Posted")
                {
                }
                column(PostedBy_LoanDisbursementLines;"Loan Disbursement Lines"."Posted By")
                {
                }
                column(Amount_LoanDisbursementLines;"Loan Disbursement Lines"."Disbursement Amount")
                {
                }
                column(GlobalDimension1Code_LoanDisbursementLines;"Loan Disbursement Lines"."Global Dimension 1 Code")
                {
                }
                column(LoanNo_LoanDisbursementLines;"Loan Disbursement Lines"."Loan No.")
                {
                }
                column(GlobalDimension2Code_LoanDisbursementLines;"Loan Disbursement Lines"."Global Dimension 2 Code")
                {
                }

                trigger OnPreDataItem()
                begin
                    /*
                    IF loanapps.GET("Loan Disbursement Lines"."Loan No.") THEN begin
                    TotalComputedCharges:=0;
                    ChargeExtraComms:=FALSE;
                          TopUp.RESET;
                          TopUp.SETRANGE(TopUp."Loan No.",LoanNo);
                          IF TopUp.FIND('-') THEN BEGIN
                            REPEAT
                              IF TopUp."Additional Top Up Commission"=TRUE THEN
                                ChargeExtraComms:=TRUE;
                            UNTIL TopUp.NEXT=0;
                          END;
                    PCharges.RESET;
                    PCharges.SETRANGE(PCharges."Product Code",ProdType);
                    PCharges.SETRANGE(PCharges."Charge Type",PCharges."Charge Type"::General);
                    IF PCharges.FIND('-') THEN BEGIN
                       REPEAT
                        IF (PCharges."Charge Method"=PCharges."Charge Method"::"% of Amount") THEN
                           TotalComputedCharges:=TotalComputedCharges+(ApprovedAmt *PCharges.Percentage/100)
                        ELSE IF PCharges."Charge Method"=PCharges."Charge Method"::"Flat Amount" THEN
                           TotalComputedCharges:=TotalComputedCharges+PCharges."Charge Amount"
                        ELSE IF PCharges."Charge Method"=PCharges."Charge Method"::Staggered THEN BEGIN
                    
                          PCharges.TESTFIELD(PCharges."Staggered Charge Code");
                    
                          TariffDetails.RESET;
                          TariffDetails.SETRANGE(TariffDetails.Code,PCharges."Staggered Charge Code");
                          IF TariffDetails.FIND('-') THEN BEGIN
                            REPEAT
                            IF (ApprovedAmt >= TariffDetails."Lower Limit") AND (ApprovedAmt <= TariffDetails."Upper Limit") THEN BEGIN
                            IF TariffDetails."Use Percentage"=TRUE THEN BEGIN
                              TotalComputedCharges:=TotalComputedCharges+ApprovedAmt*TariffDetails.Percentage*0.01;
                            END ELSE BEGIN
                            TotalComputedCharges := TotalComputedCharges+TariffDetails."Charge Amount";
                            END;
                            END;
                            UNTIL TariffDetails.NEXT =0;
                          END;
                          END;
                       UNTIL PCharges.NEXT = 0;
                    END;
                    
                    
                    
                    
                      //End of general charges
                    
                    TotalCleared:=0;
                    //Pass loan clearance principle and interest
                       TopUp.RESET;
                       TopUp.SETRANGE(TopUp."Loan No.",LoanNo);
                       IF TopUp.FIND('-') THEN BEGIN
                          REPEAT
                            //TopUp.CALCSUMS(TopUp."Principle Top Up",TopUp."Interest Top Up");
                            TotalCleared:=TotalCleared+TopUp."Principle Top Up"+TopUp."Interest Top Up";
                    
                            PCharges.RESET;
                            PCharges.SETRANGE(PCharges."Product Code",ProdType);
                            PCharges.SETRANGE(PCharges."Charge Type",PCharges."Charge Type"::"Top up");
                            IF PCharges.FIND('-') THEN BEGIN
                              REPEAT
                    
                               IF (PCharges."Use Percentage" =TRUE) AND (PCharges."Charging Option"=PCharges."Charging Option"::"On Approved Amount") THEN BEGIN
                                IF ChargeExtraComms=TRUE THEN
                                  TotalComputedCharges:=TotalComputedCharges+(ApprovedAmt * ((PCharges.Percentage+PCharges."Additional Charge %")/100))
                                ELSE
                                  TotalComputedCharges:=TotalComputedCharges+( ApprovedAmt* (PCharges.Percentage/100))
                               END ELSE IF (PCharges."Use Percentage" =TRUE) AND (PCharges."Charging Option"=PCharges."Charging Option"::"On Net Amount") THEN BEGIN
                                 IF ChargeExtraComms=TRUE THEN
                                   TotalComputedCharges:=TotalComputedCharges+((TopUp."Principle Top Up"+TopUp."Interest Top Up") * ((PCharges.Percentage+PCharges."Additional Charge %")/100))
                                 ELSE
                                   TotalComputedCharges:=TotalComputedCharges+((TopUp."Principle Top Up"+TopUp."Interest Top Up") * (PCharges.Percentage/100))
                               END ELSE
                                TotalComputedCharges:=TotalComputedCharges+PCharges."Charge Amount";
                    
                       UNTIL PCharges.NEXT = 0;
                       END;
                    UNTIL TopUp.NEXT=0;
                    END;
                    
                    
                    
                    OtherComms:=0;
                    //Clearing external debts
                    OtherCommitments.RESET;
                    OtherCommitments.SETRANGE(OtherCommitments."Loan No.",LoanNo);
                    IF OtherCommitments.FIND('-') THEN BEGIN
                    REPEAT
                      TotalCleared:=TotalCleared+OtherCommitments.Amount;
                    //OtherCommitments.CALCSUMS(OtherCommitments.Amount);
                    OtherComms:=OtherCommitments.Amount;
                    
                    
                    PCharges.RESET;
                    PCharges.SETRANGE(PCharges."Product Code",ProdType);
                    PCharges.SETRANGE(PCharges."Charge Type",PCharges."Charge Type"::"External Loan");
                    IF PCharges.FIND('-') THEN BEGIN
                       REPEAT
                       IF (PCharges."Use Percentage"=TRUE) THEN BEGIN
                         IF ChargeExtraComms=TRUE THEN
                          TotalComputedCharges :=TotalComputedCharges+(OtherCommitments.Amount * ((PCharges.Percentage+PCharges."Additional Charge %")/100))
                         ELSE
                           TotalComputedCharges :=TotalComputedCharges+(OtherCommitments.Amount * (PCharges.Percentage/100))
                       END ELSE
                           TotalComputedCharges:=TotalComputedCharges+OtherCommitments.Amount;
                    
                       UNTIL PCharges.NEXT = 0;
                    
                       END;
                    UNTIL OtherCommitments.NEXT=0;
                    END;
                    
                    LoanApps.RESET;
                    LoanApps.SETRANGE("Loan No.",LoanNo);
                    IF LoanApps.FIND('-') THEN BEGIN
                      LoanApps."Total Charges and Commissions":=TotalComputedCharges;
                    
                      IF (LoanApps."Appraisal Parameter Type"=LoanApps."Appraisal Parameter Type"::"Check Off") OR (LoanApps."Appraisal Parameter Type"=LoanApps."Appraisal Parameter Type"::"Corporate or Business") THEN
                         TotalComputedCharges:=TotalComputedCharges+LoanApps."Share Boosted Amount";
                    //LoanApps.MODIFY;
                    END;
                    PaySched.RESET;
                    PaySched.SETRANGE(PaySched."Loan No.",LoanNo);
                    IF PaySched.FIND('-') THEN BEGIN
                      PaySched.CALCSUMS(PaySched.Amount);
                      TotalSched:=PaySched.Amount;
                    END;
                    
                    END;
                    */

                end;
            }

            trigger OnAfterGetRecord()
            begin
                CompanyCode.Get;
                CompanyCode.CalcFields(CompanyCode.Picture);
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        CompanyCode: Record "Company Information";
        LoanApps: Record Loans;
}
