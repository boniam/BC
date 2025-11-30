#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532404 "Tellers Cash Report-TCR"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Tellers Cash Report-TCR.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem("Integer"; "Integer")
        {
            DataItemTableView = where(Number = const(1));
            column(ReportForNavId_1; 1)
            {
            }
            column(Picture; CompanyInfo.Picture)
            {
            }
            column(namez; namez)
            {
            }
            column(CHEQUE1; CHEQUE1)
            {
            }
            column(EquityImprec; ReceiptAmounts[1])
            {
            }
            column(MlainishaImpRec; ReceiptAmounts[2])
            {
            }
            column(MpesaRec; ReceiptAmounts[3])
            {
            }
            column(RentPayRec; ReceiptAmounts[4])
            {
            }
            column(SalesAirRec; ReceiptAmounts[5])
            {
            }
            column(SaleCopyRec; ReceiptAmounts[6])
            {
            }
            column(FieldCashColRec; ReceiptAmounts[7])
            {
            }
            column(GenRec; ReceiptAmounts[8])
            {
            }
            column(CoopImpRec; ReceiptAmounts[9])
            {
            }
            column(totalreciepts; ReceiptAmounts[11])
            {
            }
            column(marketingrec; CashierAmounts[11])
            {
            }
            column(contigenrec; CashierAmounts[12])
            {
            }
            column(ItemDispRec; ReceiptAmounts[10])
            {
            }
            column(EquityImpPay; PaymentAmounts[1])
            {
            }
            column(MpesaImpPay; PaymentAmounts[2])
            {
            }
            column(EquityFloatDepPay; PaymentAmounts[3])
            {
            }
            column(CoopImpPay; PaymentAmounts[4])
            {
            }
            column(MlainishaImpPay; PaymentAmounts[5])
            {
            }
            column(DepCoopFloatPay; PaymentAmounts[6])
            {
            }
            column(EquityFloatPay; PaymentAmounts[7])
            {
            }
            column(MPesaFloayPay; PaymentAmounts[8])
            {
            }
            column(MobilebankPay; PaymentAmounts[9])
            {
            }
            column(WaterBillPay; PaymentAmounts[10])
            {
            }
            column(ElectBillPay; PaymentAmounts[11])
            {
            }
            column(PaddyTransPay; PaymentAmounts[12])
            {
            }
            column(WimaxPay; PaymentAmounts[13])
            {
            }
            column(DirectorExpPay; PaymentAmounts[14])
            {
            }
            column(StaffExpPay; PaymentAmounts[15])
            {
            }
            column(tGenEpxPay; PaymentAmounts[20])
            {
            }
            column(GenEpxPay; PaymentAmounts[16])
            {
            }
            column(contipay; CashierAmounts[10])
            {
            }
            column(PettyCashImpPay; PaymentAmounts[17])
            {
            }
            column(maketingpay; CashierAmounts[9])
            {
            }
            column(BankedChequePay; PaymentAmounts[19])
            {
            }
            column(MemberSavdepo; CashierAmounts[1])
            {
            }
            column(CreditReceipt; CashierAmounts[2])
            {
            }
            column(ChequeDepo; CashierAmounts[3])
            {
            }
            column(UnwDeposits; CashierAmounts[4])
            {
            }
            column(ShareDeposits; CashierAmounts[5])
            {
            }
            column(MemSavWith; CashierAmounts[6])
            {
            }
            column(kabikideposits; CashierAmounts[4])
            {
            }
            column(socialorgandepo; CashierAmounts[9])
            {
            }
            column(ContigencyPay; CashierAmounts[10])
            {
            }
            column(THIBADEPOSIT; CashierAmounts[11])
            {
            }
            column(WAMUMUDEPOSIT; CashierAmounts[12])
            {
            }
            column(ATMFLoatPay; CashierAmounts[13])
            {
            }
            column(IncomeWitholdingtaxpay; CashierAmounts[14])
            {
            }
            column(RepairsMaintpay; CashierAmounts[15])
            {
            }
            column(sociadepo; PaymentAmounts[18])
            {
            }
            column(kidakidepo; PaymentAmounts[19])
            {
            }
            column(urumandidepo; ReceiptAmounts[12])
            {
            }
            column(gg; PaymentAmounts[20])
            {
            }
            column(ciiginidepo; ciiginidepo)
            {
            }
            column(KabikidepoC; KabikidepoC)
            {
            }
            column(Issueeller; TreaAmounts[1])
            {
            }
            column(TOTALL; PaymentAmounts[13] + PaymentAmounts[14] + PaymentAmounts[15] + PaymentAmounts[16] + PaymentAmounts[17] + CashierAmounts[15] + CashierAmounts[14] + PaymentAmounts[19] + CashierAmounts[9] + CashierAmounts[10] + TreaAmounts[4])
            {
            }
            column(totallll; PaymentAmounts[13] + PaymentAmounts[14] + PaymentAmounts[15] + PaymentAmounts[16] + PaymentAmounts[17] + PaymentAmounts[19] + CashierAmounts[9] + CashierAmounts[10] + TreaAmounts[4])
            {
            }
            column(EndofDay; TreaAmounts[2])
            {
            }
            column(endoftheday; (CashierAmounts[15] + CashierAmounts[14] + PaymentAmounts[19] + CashierAmounts[9] + CashierAmounts[10] + TreaAmounts[4]))
            {
            }
            column(sociaorganisan; CashierAmounts[9])
            {
            }
            column(Receipttotal; TreaAmounts[1] + CashierAmounts[1] + CashierAmounts[7] + CashierAmounts[2] + CashierAmounts[3] + ReceiptAmounts[11] + CashierAmounts[8] + TreaAmounts[2] + CashierAmounts[4])
            {
            }
            column(totalreciept; ReceiptAmounts[11])
            {
            }
            column(returntotreasury; TreaAmounts[4])
            {
            }
            column(LoanFee; CashierAmounts[7])
            {
            }

            trigger OnAfterGetRecord()
            begin
                CHEQUE1 := 0;
                UserSetup.Reset;
                UserSetup.SetRange("User Name", UserId);
                if UserSetup.Find('-') then begin
                    namez := UserSetup."Full Name";
                end;
                if CompanyInfo.Get then namez := CompanyInfo.Name;
                CompanyInfo.CalcFields(Picture);
                /*FOR x:=1 DOWNTO 100 DO BEGIN
                withdrawalamounts[i]:= 0;
                depositamounts[x]:= 0;
                END;*/
                //DimensionValue.RESET;
                //DimensionValue.SETRANGE(Code,DimensionValue.Code);
                for i := 1 downto 100 do begin
                    ReceiptAmounts[i] := 0;
                    PaymentAmounts[i] := 0;
                    CashierAmounts[i] := 0;
                end;
                KabikidepoC := 0;
                for i := 1 downto 100 do begin
                    TreaAmounts[i] := 0;
                end;
                TOTAL := 0;
                //DimensionValue.RESET;
                //DimensionValue.SETRANGE(Code,"Cashier Transactions"."Global Dimension 2 Code");
                "Payments Header".Reset;
                "Payments Header".SetFilter("Date Posted", '%1..%2', AsAt, AsAt1);
                "Payments Header".SetRange("Shortcut Dimension 2 Code", DimensionValue.Code);
                //"Payments Header".SETFILTER("Global Dimension 1 Code",'hq');
                "Payments Header".SetRange(Posted, true);
                //"Payments Header".SETRANGE("Shortcut Dimension 2 Code",Section);
                if "Payments Header".FindSet then
                    repeat
                        if "Payments Header".Type = 'Equity Imprest' then begin
                            "Payments Header".CalcFields("Total Net Amount");
                            PaymentAmounts[1] += "Payments Header"."Total Net Amount";
                        end;
                        if "Payments Header".Type = 'Mpesa Imprest ' then begin
                            "Payments Header".CalcFields("Total Net Amount");
                            PaymentAmounts[2] += "Payments Header"."Total Net Amount";
                        end;
                        if "Payments Header".Type = 'Equity Float Deposit' then begin
                            "Payments Header".CalcFields("Total Net Amount");
                            PaymentAmounts[3] += "Payments Header"."Total Net Amount";
                        end;
                        if "Payments Header".Type = 'Coop impresest' then begin
                            "Payments Header".CalcFields("Total Net Amount");
                            PaymentAmounts[4] += "Payments Header"."Total Net Amount";
                        end;
                        if "Payments Header".Type = 'M-lainsha imperest' then begin
                            "Payments Header".CalcFields("Total Net Amount");
                            PaymentAmounts[5] += "Payments Header"."Total Net Amount";
                        end;
                        if "Payments Header".Type = 'Deposit-Coop Float' then begin
                            "Payments Header".CalcFields("Total Net Amount");
                            PaymentAmounts[6] += "Payments Header"."Total Net Amount";
                        end;
                        if "Payments Header".Type = 'Equity Float' then begin
                            "Payments Header".CalcFields("Total Net Amount");
                            PaymentAmounts[7] += "Payments Header"."Total Net Amount";
                        end;
                        if "Payments Header".Type = 'M-pesa Float' then begin
                            "Payments Header".CalcFields("Total Net Amount");
                            PaymentAmounts[8] += "Payments Header"."Total Net Amount";
                        end;
                        if "Payments Header".Type = 'Mobile banking' then begin
                            "Payments Header".CalcFields("Total Net Amount");
                            PaymentAmounts[9] += "Payments Header"."Total Net Amount";
                        end;
                        if "Payments Header".Type = 'Water bill' then begin
                            "Payments Header".CalcFields("Total Net Amount");
                            PaymentAmounts[10] += "Payments Header"."Total Net Amount";
                        end;
                        if "Payments Header".Type = 'electricity bill' then begin
                            "Payments Header".CalcFields("Total Net Amount");
                            PaymentAmounts[11] += "Payments Header"."Total Net Amount";
                        end;
                        if "Payments Header".Type = 'Paddy Transporter' then begin
                            "Payments Header".CalcFields("Total Net Amount");
                            PaymentAmounts[12] += "Payments Header"."Total Net Amount";
                        end;
                        if "Payments Header".Type = 'Wimax/Airtime & Postage' then begin
                            "Payments Header".CalcFields("Total Net Amount");
                            PaymentAmounts[13] += "Payments Header"."Total Net Amount";
                        end;
                        if "Payments Header".Type = 'Directors expenses' then begin
                            "Payments Header".CalcFields("Total Net Amount");
                            PaymentAmounts[14] += "Payments Header"."Total Net Amount";
                        end;
                        if "Payments Header".Type = 'staff expenses' then begin
                            "Payments Header".CalcFields("Total Net Amount");
                            PaymentAmounts[15] += "Payments Header"."Total Net Amount";
                        end;
                        if "Payments Header".Type = 'General EXPENSES' then begin
                            "Payments Header".CalcFields("Total Net Amount");
                            //PaymentAmounts[16]:=+"Payments Header"."Total Net Amount";
                            PaymentAmounts[16] += "Payments Header"."Total Net Amount";
                        end;
                        if "Payments Header".Type = 'Petty cash imprest' then begin
                            "Payments Header".CalcFields("Total Net Amount");
                            PaymentAmounts[17] += "Payments Header"."Total Net Amount";
                        end;
                        if "Payments Header".Type = 'Banked cheque' then begin
                            //CashierTransactions.Type::"Cheque Deposit": CashierAmounts[3]+= CashierTransactions.Amount;
                            PaymentAmounts[19] += "Payments Header"."Total Net Amount";
                        end;
                        "Payments Header".CalcFields("Total Net Amount");
                        PaymentAmounts[18] += "Payments Header"."Total Net Amount";
                        if "Payments Header".Type = 'Marketing/Public relation' then begin
                            "Payments Header".CalcFields("Total Net Amount");
                            CashierAmounts[9] += "Payments Header"."Total Net Amount";
                        end;
                        if "Payments Header".Type = 'ATM Float' then begin
                            "Payments Header".CalcFields("Total Net Amount");
                            CashierAmounts[13] += "Payments Header"."Total Net Amount";
                        end;
                        if "Payments Header".Type = 'Contigency' then begin
                            "Payments Header".CalcFields("Total Net Amount");
                            CashierAmounts[10] += "Payments Header"."Total Net Amount";
                        end;
                        if "Payments Header".Type = 'Income/Withholding Tax' then begin
                            "Payments Header".CalcFields("Total Net Amount");
                            CashierAmounts[14] += "Payments Header"."Total Net Amount";
                        end;
                        if "Payments Header".Type = 'Repairs & Maintenance' then begin
                            "Payments Header".CalcFields("Total Net Amount");
                            CashierAmounts[15] += "Payments Header"."Total Net Amount";
                        end;

                        TreaAmounts[3] += "Payments Header"."Total Net Amount";

                    //CASE PaymentsHeader.Type OF
                    //'Equity Imprest': PaymentAmounts[1]+=PaymentsHeader."Total Net Amount";
                    /*'Mpesa imprest': PaymentAmounts[2]+=PaymentsHeader."Total Net Amount";
                    'Equity Float Deposit': PaymentAmounts[3]+=PaymentsHeader."Total Net Amount";
                    'Coop impresest': PaymentAmounts[4]+=PaymentsHeader."Total Net Amount";
                    'M-lainsha imprest': PaymentAmounts[5]+=PaymentsHeader."Total Net Amount";
                    'Deposit-Coop Float': PaymentAmounts[6]+=PaymentsHeader."Total Net Amount";
                    'Equity Float': PaymentAmounts[7]+=PaymentsHeader."Total Net Amount";
                    'M-pesa Float': PaymentAmounts[8]+=PaymentsHeader."Total Net Amount";
                    'Mobile banking': PaymentAmounts[9]+=PaymentsHeader."Total Net Amount";
                    'Water bill': PaymentAmounts[10]+=PaymentsHeader."Total Net Amount";
                    'electricity bill': PaymentAmounts[11]+=PaymentsHeader."Total Net Amount";
                    'Paddy Transporter': PaymentAmounts[12]+=PaymentsHeader."Total Net Amount";
                    'wimax': PaymentAmounts[13]+=PaymentsHeader."Total Net Amount";
                    'Directors expenses': PaymentAmounts[14]+=PaymentsHeader."Total Net Amount";
                    'staff expenses': PaymentAmounts[15]+=PaymentsHeader."Total Net Amount";
                    'General EXPENSES': PaymentAmounts[16]+=PaymentsHeader."Total Net Amount";
                    'Petty cash imprest': PaymentAmounts[17]+=PaymentsHeader."Total Net Amount";
                    'Banked cheque': PaymentAmounts[18]+=PaymentsHeader."Total Net Amount";
                    ELSE
                   MESSAGE('No type found');
                   MESSAGE('%1',PaymentAmounts[1]);*/
                    /*'sales of photocopy': PaymentAmounts[6]+=PaymentsHeader."Total Net Amount";
                    //'Items disposal': ReceiptAmounts[1]+=ReceiptsHeader."Amount Recieved";
                    'Field cash collection': PaymentAmounts[7]+=PaymentsHeader."Total Net Amount";
                    'General receipts': PaymentAmounts[8]+=PaymentsHeader."Total Net Amount";*/
                    //END;
                    until "Payments Header".Next = 0;
                //END;
                ReceiptsHeader.Reset;
                ReceiptsHeader.SetFilter("Date Posted", '%1..%2', AsAt, AsAt1);
                ReceiptsHeader.SetFilter("Responsibility Center", 'TELLER');
                ReceiptsHeader.SetRange("Shortcut Dimension 2 Code", DimensionValue.Code);
                ReceiptsHeader.SetRange(Posted, true);
                //ReceiptsHeader.SETRANGE("Shortcut Dimension 2 Code",DimensionValue.Code);
                ReceiptsHeader.SetFilter("Amount Recieved", '>0');
                if ReceiptsHeader.FindSet then
                    repeat
                        case ReceiptsHeader.Type of
                            'Equity Refund':
                                ReceiptAmounts[1] += ReceiptsHeader."Amount Recieved";
                            'M-lainsha Refund':
                                ReceiptAmounts[2] += ReceiptsHeader."Amount Recieved";
                            'Mpesa Refund':
                                ReceiptAmounts[3] += ReceiptsHeader."Amount Recieved";
                            'Rent Payment':
                                ReceiptAmounts[4] += ReceiptsHeader."Amount Recieved";
                            'sales of airtime':
                                ReceiptAmounts[5] += ReceiptsHeader."Amount Recieved";
                            'sales of photocopy':
                                ReceiptAmounts[6] += ReceiptsHeader."Amount Recieved";
                            'Field cash collection':
                                ReceiptAmounts[7] += ReceiptsHeader."Amount Recieved";
                            'General receipts':
                                ReceiptAmounts[8] += ReceiptsHeader."Amount Recieved";
                            'Coop Refund':
                                ReceiptAmounts[9] += ReceiptsHeader."Amount Recieved";
                            'Items disposal':
                                ReceiptAmounts[10] += ReceiptsHeader."Amount Recieved";
                            'Marketing/Public relation':
                                CashierAmounts[11] += ReceiptsHeader."Amount Recieved";
                            'Contigency Refund':
                                CashierAmounts[12] += ReceiptsHeader."Amount Recieved";

                        end;
                        if (ReceiptsHeader.Type = 'Equity Refund') or
                        (ReceiptsHeader.Type = 'M-lainsha Refund') or
                        (ReceiptsHeader.Type = 'Mpesa Refund') or
                        (ReceiptsHeader.Type = 'Rent Payment') or
                        (ReceiptsHeader.Type = 'sales of photocopy') or
                        (ReceiptsHeader.Type = 'Field cash collection') or
                        (ReceiptsHeader.Type = 'Coop Refund') or
                        (ReceiptsHeader.Type = 'Items disposal') or
                        (ReceiptsHeader.Type = 'sales of airtime') or
                        (ReceiptsHeader.Type = 'Contigency Refund') or
                        (ReceiptsHeader.Type = 'General receipts') then begin
                            ReceiptAmounts[11] += ReceiptsHeader."Amount Recieved";
                        end;
                    until ReceiptsHeader.Next = 0;

                CashierTransactions.Reset;
                CashierTransactions.SetRange(Posted, true);
                CashierTransactions.SetRange("Global Dimension 1 Code", DimensionValue.Code);
                CashierTransactions.SetFilter("Date Posted", '%1..%2', AsAt, AsAt1);
                if CashierTransactions.FindSet then begin
                    repeat
                        case CashierTransactions.Type of
                            CashierTransactions.Type::"Cash Deposit":
                                begin
                                    if (CashierTransactions."Transaction Type" = 'ACD') or
                                       (CashierTransactions."Transaction Type" = 'BCD') or
                                       (CashierTransactions."Transaction Type" = 'GCD') or
                                       (CashierTransactions."Transaction Type" = 'MCD') or
                                       (CashierTransactions."Transaction Type" = 'BD') or
                                       (CashierTransactions."Transaction Type" = 'CD') or
                                       (CashierTransactions."Transaction Type" = 'CDBUS') or
                                       (CashierTransactions."Transaction Type" = 'CDEPJD') or
                                       (CashierTransactions."Transaction Type" = 'CDOS') then begin
                                        CashierAmounts[1] += CashierTransactions.Amount;
                                    end else if (CashierTransactions."Transaction Type" = 'SD') or
                                     (CashierTransactions."Transaction Type" = 'SC') //mmmm
                                                                                     /*CashierTransactions."Product Category"::"Deposit Contribution" */then
                                            // CashierTransactions.CALCFIELDS(Amount);
                                            //CashierTransactions.CALCFIELDS(Amount);
                                            CashierAmounts[4] += CashierTransactions.Amount;

                                end;
                            /*CashierTransactions.Type::"Cash Deposit": BEGIN
                            IF (CashierTransactions."Transaction Type" = 'CD') OR
                               (CashierTransactions."Transaction Type" = 'GCD') OR
                               (CashierTransactions."Transaction Type" = 'BCD') OR
                               (CashierTransactions."Transaction Type" = 'ACD') THEN
                              CashierAmounts[8]+= CashierTransactions.Amount;
                            END;*/
                            // CashierTransactions.Type::"Cash Deposit":
                            //     begin
                            //         if (CashierTransactions."Transaction Type" = 'SD') or
                            //         (CashierTransactions."Transaction Type" = 'SC') //mmmm
                            //                                                         /*CashierTransactions."Product Category"::"Deposit Contribution" */then
                            //             // CashierTransactions.CALCFIELDS(Amount);
                            //             CashierTransactions.CalcFields(Amount);
                            //         TreaAmounts[2] += CashierTransactions.Amount;
                            //     end;
                            CashierTransactions.Type::"Credit Receipt":
                                CashierAmounts[2] += CashierTransactions.Amount;
                            CashierTransactions.Type::"Cheque Deposit":
                                begin

                                    CashierAmounts[3] += CashierTransactions.Amount;
                                    if CashierTransactions."Bank Status" = CashierTransactions."bank status"::"Not Banked" then
                                        CHEQUE1 += CashierTransactions.Amount;
                                end;

                            /*CashierTransactions.Type::"Cash Deposit":    BEGIN
                              IF (CashierTransactions."Transaction Type" = 'SD') OR
                              (CashierTransactions."Transaction Type" = 'SC')
                              {CashierTransactions."Product Category"::"Deposit Contribution" }THEN
                                PaymentAmounts[18]+= CashierTransactions.Amount;
                            END;
                            CashierTransactions.Type::"Cash Deposit":
                            BEGIN
                              IF (CashierTransactions."Transaction Type" = 'SC') or
                              (CashierTransactions."Transaction Type" = 'SD')
                              {CashierTransactions."Product Category"::"Deposit Contribution" }THEN
                                CashierAmounts[5]+= CashierTransactions.Amount;
                            END;*/
                            /*CashierTransactions."Product Category"::"Deposit Contribution":CashierAmounts[8]+= CashierTransactions.Amount;
                            CashierTransactions."Product Category"::"Deposit Contribution":CashierAmounts[9]+= CashierTransactions.Amount;
                            CashierTransactions."Product Category"::"Deposit Contribution":CashierAmounts[10]+= CashierTransactions.Amount;
                            CashierTransactions."Product Category"::"Deposit Contribution":CashierAmounts[11]+= CashierTransactions.Amount;
                            CashierTransactions."Product Category"::"Deposit Contribution":CashierAmounts[12]+= CashierTransactions.Amount;
                            CashierTransactions."Product Category"::"Deposit Contribution":CashierAmounts[13]+= CashierTransactions.Amount;
                            CashierTransactions."Product Category"::"Deposit Contribution":CashierAmounts[14]+= CashierTransactions.Amount;
                            CashierTransactions."Product Category"::"Deposit Contribution":CashierAmounts[15]+= CashierTransactions.Amount;*/
                            CashierTransactions.Type::"Cash Withdrawal":
                                begin
                                    if (CashierTransactions."Transaction Type" = 'CW') or
                                       (CashierTransactions."Transaction Type" = 'BCW') or
                                       (CashierTransactions."Transaction Type" = 'GCW') or
                                       (CashierTransactions."Transaction Type" = 'BW') or
                                       (CashierTransactions."Transaction Type" = 'CWITHJD') or
                                       (CashierTransactions."Transaction Type" = 'CWITHBUS') or
                                       (CashierTransactions."Transaction Type" = 'CWG') or
                                       (CashierTransactions."Transaction Type" = 'MCW') or
                                       (CashierTransactions."Transaction Type" = 'ACW') then
                                        CashierAmounts[6] += CashierTransactions.Amount;
                                end;
                            CashierTransactions.Type::Other:
                                CashierAmounts[7] += CashierTransactions.Amount;
                        end;
                    until CashierTransactions.Next = 0;
                end;
                /*PaymentsHeader.RESET;
                PaymentsHeader.SETRANGE(Posted,TRUE);
                PaymentsHeader.SETRANGE("Date Posted",AsAt);
                IF PaymentsHeader.FINDSET THEN REPEAT
                
                 IF (PaymentsHeader.Type='Equity Imprest') THEN BEGIN
                 PaymentAmounts[1]+=PaymentsHeader."Total Net Amount";
                END;
                UNTIL PaymentsHeader.NEXT=0;
                */

                /*CashierTransactions.RESET;
                CashierTransactions.SETRANGE(Posted,TRUE);
                CashierTransactions.SETRANGE("Date Posted",AsAt);
                //CashierTransactions.SETRANGE("Global Dimension 2 Code",Section);
                //CashierTransactions.SETFILTER(Amount,'>0');
                IF CashierTransactions.FINDSET THEN REPEAT
                  CASE CashierTransactions.Type OF
                    CashierTransactions.Type::"Cash Deposit": BEGIN
                    IF (CashierTransactions."Transaction Type" = 'CD') OR
                       (CashierTransactions."Transaction Type" = 'GCD') OR
                       (CashierTransactions."Transaction Type" = 'BCD') OR
                       (CashierTransactions."Transaction Type" = 'ACD') AND
                       (CashierTransactions."Global Dimension 2 Code"='6679-06')
                        THEN
                      CashierAmounts[1]+= CashierTransactions.Amount
                    END;
                    CashierTransactions.Type::"Cash Deposit": BEGIN
                     IF (CashierTransactions."Transaction Type" = 'CD') OR
                       (CashierTransactions."Transaction Type" = 'GCD') OR
                       (CashierTransactions."Transaction Type" = 'BCD') OR
                       (CashierTransactions."Transaction Type" = 'ACD') AND
                       (CashierTransactions."Global Dimension 2 Code"='3911-01') THEN
                      CashierAmounts[8]+= CashierTransactions.Amount
                    END;
                    CashierTransactions.Type::"Cash Deposit": BEGIN
                     IF (CashierTransactions."Transaction Type" = 'CD') OR
                       (CashierTransactions."Transaction Type" = 'GCD') OR
                       (CashierTransactions."Transaction Type" = 'BCD') OR
                       (CashierTransactions."Transaction Type" = 'ACD') AND
                       (CashierTransactions."Global Dimension 2 Code"='6679-03') THEN
                      CashierAmounts[9]+= CashierTransactions.Amount
                    END;
                    //3911-02
                    CashierTransactions.Type::"Cash Deposit": BEGIN
                     IF (CashierTransactions."Transaction Type" = 'CD') OR
                       (CashierTransactions."Transaction Type" = 'GCD') OR
                       (CashierTransactions."Transaction Type" = 'BCD') OR
                       (CashierTransactions."Transaction Type" = 'ACD') AND
                       (CashierTransactions."Global Dimension 2 Code"='3911-02') THEN
                      CashierAmounts[10]+= CashierTransactions.Amount
                    END;
                    //3911-03
                     CashierTransactions.Type::"Cash Deposit": BEGIN
                     IF (CashierTransactions."Transaction Type" = 'CD') OR
                       (CashierTransactions."Transaction Type" = 'GCD') OR
                       (CashierTransactions."Transaction Type" = 'BCD') OR
                       (CashierTransactions."Transaction Type" = 'ACD') AND
                       (CashierTransactions."Global Dimension 2 Code"='3911-03') THEN
                      CashierAmounts[11]+= CashierTransactions.Amount
                    END;
                    //3911-04
                     CashierTransactions.Type::"Cash Deposit": BEGIN
                     IF (CashierTransactions."Transaction Type" = 'CD') OR
                       (CashierTransactions."Transaction Type" = 'GCD') OR
                       (CashierTransactions."Transaction Type" = 'BCD') OR
                       (CashierTransactions."Transaction Type" = 'ACD') AND
                       (CashierTransactions."Global Dimension 2 Code"='3911-04') THEN
                      CashierAmounts[12]+= CashierTransactions.Amount
                    END;
                    CashierTransactions.Type::"Cash Deposit": BEGIN
                     IF (CashierTransactions."Transaction Type" = 'CD') OR
                       (CashierTransactions."Transaction Type" = 'GCD') OR
                       (CashierTransactions."Transaction Type" = 'BCD') OR
                       (CashierTransactions."Transaction Type" = 'ACD') AND
                       (CashierTransactions."Global Dimension 2 Code"='3911-05') THEN
                      CashierAmounts[13]+= CashierTransactions.Amount
                    END;
                    CashierTransactions.Type::"Cash Deposit": BEGIN
                     IF (CashierTransactions."Transaction Type" = 'CD') OR
                       (CashierTransactions."Transaction Type" = 'GCD') OR
                       (CashierTransactions."Transaction Type" = 'BCD') OR
                       (CashierTransactions."Transaction Type" = 'ACD') AND
                       (CashierTransactions."Global Dimension 2 Code"='6679-01') THEN
                      CashierAmounts[14]+= CashierTransactions.Amount
                    END;
                    CashierTransactions.Type::"Cash Deposit": BEGIN
                     IF (CashierTransactions."Transaction Type" = 'CD') OR
                       (CashierTransactions."Transaction Type" = 'GCD') OR
                       (CashierTransactions."Transaction Type" = 'BCD') OR
                       (CashierTransactions."Transaction Type" = 'ACD') AND
                       (CashierTransactions."Global Dimension 2 Code"='6679-02') THEN
                      CashierAmounts[15]+= CashierTransactions.Amount
                    END;
                     CashierTransactions.Type::"Cash Deposit": BEGIN
                     IF (CashierTransactions."Transaction Type" = 'CD') OR
                       (CashierTransactions."Transaction Type" = 'GCD') OR
                       (CashierTransactions."Transaction Type" = 'BCD') OR
                       (CashierTransactions."Transaction Type" = 'ACD') AND
                       (CashierTransactions."Global Dimension 2 Code"='6679-03') THEN
                      PaymentAmounts[17]+= CashierTransactions.Amount
                    END;
                     CashierTransactions.Type::"Cash Deposit": BEGIN
                     IF (CashierTransactions."Transaction Type" = 'CD') OR
                       (CashierTransactions."Transaction Type" = 'GCD') OR
                       (CashierTransactions."Transaction Type" = 'BCD') OR
                       (CashierTransactions."Transaction Type" = 'ACD') AND
                       (CashierTransactions."Global Dimension 2 Code"='6679-04') THEN
                      PaymentAmounts[18]+= CashierTransactions.Amount;
                    END;
                     CashierTransactions.Type::"Cash Deposit": BEGIN
                     IF (CashierTransactions."Transaction Type" = 'CD') OR
                       (CashierTransactions."Transaction Type" = 'GCD') OR
                       (CashierTransactions."Transaction Type" = 'BCD') OR
                       (CashierTransactions."Transaction Type" = 'ACD') AND
                       (CashierTransactions."Global Dimension 2 Code"='6679-05') THEN
                      PaymentAmounts[19]+= CashierTransactions.Amount
                    END;
                    CashierTransactions.Type::"Cash Deposit": BEGIN
                     IF (CashierTransactions."Transaction Type" = 'CD') OR
                       (CashierTransactions."Transaction Type" = 'GCD') OR
                       (CashierTransactions."Transaction Type" = 'BCD') OR
                       (CashierTransactions."Transaction Type" = 'ACD') AND
                       (CashierTransactions."Global Dimension 2 Code"='6679-06') THEN
                      PaymentAmounts[20]+= CashierTransactions.Amount
                    END;
                    //
                    CashierTransactions.Type::"Cash Deposit": BEGIN
                     IF (CashierTransactions."Transaction Type" = 'CD') OR
                       (CashierTransactions."Transaction Type" = 'GCD') OR
                       (CashierTransactions."Transaction Type" = 'BCD') OR
                       (CashierTransactions."Transaction Type" = 'ACD') AND
                       (CashierTransactions."Global Dimension 2 Code"='CIAGIINI') THEN
                      PaymentAmounts[21]+= CashierTransactions.Amount
                    END;
                     CashierTransactions.Type::"Cash Deposit": BEGIN
                     IF (CashierTransactions."Transaction Type" = 'CD') OR
                       (CashierTransactions."Transaction Type" = 'GCD') OR
                       (CashierTransactions."Transaction Type" = 'BCD') OR
                       (CashierTransactions."Transaction Type" = 'ACD') AND
                       (CashierTransactions."Global Dimension 2 Code"='credit') THEN
                      ciiginidepo:= CashierTransactions.Amount;
                    END;
                    CashierTransactions.Type::"Cash Deposit": BEGIN
                     IF (CashierTransactions."Transaction Type" = 'CD') OR
                       (CashierTransactions."Transaction Type" = 'GCD') OR
                       (CashierTransactions."Transaction Type" = 'BCD') OR
                       (CashierTransactions."Transaction Type" = 'ACD') AND
                       (CashierTransactions."Global Dimension 2 Code"='credit') THEN
                     KabikidepoC:=CashierTransactions.Amount;
                    END;
                     CashierTransactions.Type::"Cash Deposit": BEGIN
                     IF (CashierTransactions."Transaction Type" = 'CD') OR
                       (CashierTransactions."Transaction Type" = 'GCD') OR
                       (CashierTransactions."Transaction Type" = 'BCD') OR
                       (CashierTransactions."Transaction Type" = 'ACD') AND
                       (CashierTransactions."Global Dimension 2 Code"='hq') THEN
                      PaymentAmounts[24]+= CashierTransactions.Amount;
                    END;
                     CashierTransactions.Type::"Cash Deposit": BEGIN
                     IF (CashierTransactions."Transaction Type" = 'CD') OR
                       (CashierTransactions."Transaction Type" = 'GCD') OR
                       (CashierTransactions."Transaction Type" = 'BCD') OR
                       (CashierTransactions."Transaction Type" = 'ACD') AND
                       (CashierTransactions."Global Dimension 2 Code"='JUNIOR DIGITAL') THEN
                      PaymentAmounts[25]+= CashierTransactions.Amount;
                    END;
                     CashierTransactions.Type::"Cash Deposit": BEGIN
                     IF (CashierTransactions."Transaction Type" = 'CD') OR
                       (CashierTransactions."Transaction Type" = 'GCD') OR
                       (CashierTransactions."Transaction Type" = 'BCD') OR
                       (CashierTransactions."Transaction Type" = 'ACD') AND
                       (CashierTransactions."Global Dimension 2 Code"='KIRINYAGA COTTON A') THEN
                      PaymentAmounts[26]+= CashierTransactions.Amount;
                    END;
                 CashierTransactions.Type::"Cash Deposit": BEGIN
                     IF (CashierTransactions."Transaction Type" = 'CD') OR
                       (CashierTransactions."Transaction Type" = 'GCD') OR
                       (CashierTransactions."Transaction Type" = 'BCD') OR
                       (CashierTransactions."Transaction Type" = 'ACD') AND
                       (CashierTransactions."Global Dimension 2 Code"='KIRINYAGA COTTON B') THEN
                      PaymentAmounts[27]+= CashierTransactions.Amount;
                    END;
                 CashierTransactions.Type::"Cash Deposit": BEGIN
                     IF (CashierTransactions."Transaction Type" = 'CD') OR
                       (CashierTransactions."Transaction Type" = 'GCD') OR
                       (CashierTransactions."Transaction Type" = 'BCD') OR
                       (CashierTransactions."Transaction Type" = 'ACD') AND
                       (CashierTransactions."Global Dimension 2 Code"='KIRINYAGA COTTON C') THEN
                      PaymentAmounts[28]+= CashierTransactions.Amount
                    END;
                 CashierTransactions.Type::"Cash Deposit": BEGIN
                     IF (CashierTransactions."Transaction Type" = 'CD') OR
                       (CashierTransactions."Transaction Type" = 'GCD') OR
                       (CashierTransactions."Transaction Type" = 'BCD') OR
                       (CashierTransactions."Transaction Type" = 'ACD') AND
                       (CashierTransactions."Global Dimension 2 Code"='URUMANDI') THEN
                      PaymentAmounts[29]+= CashierTransactions.Amount
                    END;
                    //Credit Receipt
                    CashierTransactions.Type::"Credit Receipt": BEGIN
                    IF (CashierTransactions."Global Dimension 2 Code"='3911-01')THEN
                     CashierAmounts[2]+= CashierTransactions.Amount;
                     END;
                     CashierTransactions.Type::"Credit Receipt": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='3911-02') THEN
                      CashierAmounts[47]+= CashierTransactions.Amount
                    END;
                    //3911-03
                    CashierTransactions.Type::"Credit Receipt": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='3911-03') THEN
                      CashierAmounts[48]+= CashierTransactions.Amount
                    END;
                    //3911-04
                    CashierTransactions.Type::"Credit Receipt": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='3911-04') THEN
                      CashierAmounts[49]+= CashierTransactions.Amount
                    END;
                CashierTransactions.Type::"Credit Receipt": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='3911-05') THEN
                      CashierAmounts[50]+= CashierTransactions.Amount
                    END;
                    CashierTransactions.Type::"Credit Receipt": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='6679-01') THEN
                      CashierAmounts[51]+= CashierTransactions.Amount
                    END;
                   CashierTransactions.Type::"Credit Receipt": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='6679-02') THEN
                      CashierAmounts[52]+= CashierTransactions.Amount
                    END;
                     CashierTransactions.Type::"Credit Receipt": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='6679-03') THEN
                      CashierAmounts[53]+= CashierTransactions.Amount
                    END;
                     CashierTransactions.Type::"Credit Receipt": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='6679-04') THEN
                      CashierAmounts[54]+= CashierTransactions.Amount
                    END;
                    CashierTransactions.Type::"Credit Receipt": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='6679-05') THEN
                      CashierAmounts[55]+= CashierTransactions.Amount
                    END;
                   CashierTransactions.Type::"Credit Receipt": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='6679-06') THEN
                      CashierAmounts[56]+= CashierTransactions.Amount
                    END;
                    //
                    CashierTransactions.Type::"Credit Receipt": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='CIAGIINI') THEN
                      CashierAmounts[57]+= CashierTransactions.Amount
                    END;
                     CashierTransactions.Type::"Credit Receipt": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='credit') THEN
                      CashierAmounts[58]+= CashierTransactions.Amount
                    END;
                  CashierTransactions.Type::"Credit Receipt": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='credit') THEN
                      CashierAmounts[59]+= CashierTransactions.Amount
                    END;
                     CashierTransactions.Type::"Credit Receipt": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='hq') THEN
                      CashierAmounts[60]+= CashierTransactions.Amount
                    END;
                     CashierTransactions.Type::"Credit Receipt": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='JUNIOR DIGITAL') THEN
                      CashierAmounts[61]+= CashierTransactions.Amount
                    END;
                    CashierTransactions.Type::"Credit Receipt": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='KIRINYAGA COTTON A') THEN
                      CashierAmounts[62]+= CashierTransactions.Amount
                    END;
                 CashierTransactions.Type::"Credit Receipt": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='KIRINYAGA COTTON B') THEN
                      CashierAmounts[63]+= CashierTransactions.Amount
                    END;
                 CashierTransactions.Type::"Credit Receipt": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='KIRINYAGA COTTON C') THEN
                      CashierAmounts[64]+= CashierTransactions.Amount
                    END;
                 CashierTransactions.Type::"Credit Receipt": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='URUMANDI') THEN
                      CashierAmounts[65]+= CashierTransactions.Amount
                    END;
                    //now
                    //CHECKLICENSEFILE//
                
                    CashierTransactions.Type::"Cheque Deposit": BEGIN
                     IF (CashierTransactions."Global Dimension 2 Code"='3911-01')THEN
                    CashierAmounts[3]+= CashierTransactions.Amount;
                    END;
                    CashierTransactions.Type::"Cheque Deposit": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='3911-02') THEN
                      CashierAmounts[66]+= CashierTransactions.Amount
                    END;
                    //3911-03
                   CashierTransactions.Type::"Cheque Deposit": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='3911-03') THEN
                      CashierAmounts[67]+= CashierTransactions.Amount
                    END;
                    //3911-04
                   CashierTransactions.Type::"Cheque Deposit": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='3911-04') THEN
                      CashierAmounts[68]+= CashierTransactions.Amount
                    END;
                CashierTransactions.Type::"Credit Receipt": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='3911-05') THEN
                      CashierAmounts[69]+= CashierTransactions.Amount
                    END;
                   CashierTransactions.Type::"Cheque Deposit": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='6679-01') THEN
                      CashierAmounts[70]+= CashierTransactions.Amount
                    END;
                  CashierTransactions.Type::"Cheque Deposit": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='6679-02') THEN
                      CashierAmounts[71]+= CashierTransactions.Amount
                    END;
                    CashierTransactions.Type::"Cheque Deposit": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='6679-03') THEN
                      CashierAmounts[72]+= CashierTransactions.Amount
                    END;
                     CashierTransactions.Type::"Cheque Deposit": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='6679-04') THEN
                      CashierAmounts[73]+= CashierTransactions.Amount
                    END;
                   CashierTransactions.Type::"Cheque Deposit": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='6679-05') THEN
                      CashierAmounts[74]+= CashierTransactions.Amount
                    END;
                  CashierTransactions.Type::"Cheque Deposit": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='6679-06') THEN
                      CashierAmounts[75]+= CashierTransactions.Amount
                    END;
                    //
                   CashierTransactions.Type::"Cheque Deposit": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='CIAGIINI') THEN
                      CashierAmounts[76]+= CashierTransactions.Amount
                    END;
                    CashierTransactions.Type::"Cheque Deposit": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='credit') THEN
                      CashierAmounts[77]+= CashierTransactions.Amount
                    END;
                 CashierTransactions.Type::"Cheque Deposit": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='credit') THEN
                      CashierAmounts[78]+= CashierTransactions.Amount
                    END;
                    CashierTransactions.Type::"Cheque Deposit": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='hq') THEN
                      CashierAmounts[79]+= CashierTransactions.Amount
                    END;
                    CashierTransactions.Type::"Cheque Deposit": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='JUNIOR DIGITAL') THEN
                      CashierAmounts[80]+= CashierTransactions.Amount
                    END;
                   CashierTransactions.Type::"Cheque Deposit": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='KIRINYAGA COTTON A') THEN
                      CashierAmounts[81]+= CashierTransactions.Amount
                    END;
                CashierTransactions.Type::"Cheque Deposit": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='KIRINYAGA COTTON B') THEN
                      CashierAmounts[82]+= CashierTransactions.Amount
                    END;
                CashierTransactions.Type::"Cheque Deposit": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='KIRINYAGA COTTON C') THEN
                      CashierAmounts[83]+= CashierTransactions.Amount
                    END;
                CashierTransactions.Type::"Cheque Deposit": BEGIN
                      IF
                       (CashierTransactions."Global Dimension 2 Code"='URUMANDI') THEN
                      CashierAmounts[84]+= CashierTransactions.Amount
                    END;
                //endcheck
                    CashierTransactions.Type::"Cash Deposit": BEGIN
                      IF CashierTransactions."Transaction Type" = 'SD' THEN
                        CashierAmounts[4]+= CashierTransactions.Amount;
                    END;
                    CashierTransactions.Type::"Cash Deposit": BEGIN
                      IF CashierTransactions."Transaction Type" = 'SC' THEN
                        CashierAmounts[5]+= CashierTransactions.Amount;
                    END;
                    CashierTransactions.Type::"Cash Withdrawal": BEGIN
                      IF (CashierTransactions."Transaction Type" = 'CW') OR
                         (CashierTransactions."Transaction Type" = 'BCW') OR
                         (CashierTransactions."Transaction Type" = 'GCW') AND
                       (CashierTransactions."Global Dimension 2 Code"='3911-01')THEN
                          CashierAmounts[6]+= CashierTransactions.Amount;
                    END;
                    CashierTransactions.Type::"Cash Withdrawal": BEGIN
                      IF (CashierTransactions."Transaction Type" = 'CW') OR
                         (CashierTransactions."Transaction Type" = 'BCW') OR
                         (CashierTransactions."Transaction Type" = 'GCW') AND
                       (CashierTransactions."Global Dimension 2 Code"='3911-02') THEN
                      CashierAmounts[28]+= CashierTransactions.Amount
                    END;
                    //3911-03
                    CashierTransactions.Type::"Cash Withdrawal": BEGIN
                      IF (CashierTransactions."Transaction Type" = 'CW') OR
                         (CashierTransactions."Transaction Type" = 'BCW') OR
                         (CashierTransactions."Transaction Type" = 'GCW') AND
                       (CashierTransactions."Global Dimension 2 Code"='3911-03') THEN
                      CashierAmounts[29]+= CashierTransactions.Amount
                    END;
                    //3911-04
                     CashierTransactions.Type::"Cash Withdrawal": BEGIN
                      IF (CashierTransactions."Transaction Type" = 'CW') OR
                         (CashierTransactions."Transaction Type" = 'BCW') OR
                         (CashierTransactions."Transaction Type" = 'GCW') AND
                       (CashierTransactions."Global Dimension 2 Code"='3911-04') THEN
                      CashierAmounts[30]+= CashierTransactions.Amount
                    END;
                    CashierTransactions.Type::"Cash Withdrawal": BEGIN
                      IF (CashierTransactions."Transaction Type" = 'CW') OR
                         (CashierTransactions."Transaction Type" = 'BCW') OR
                         (CashierTransactions."Transaction Type" = 'GCW') AND
                       (CashierTransactions."Global Dimension 2 Code"='3911-05') THEN
                      CashierAmounts[31]+= CashierTransactions.Amount
                    END;
                    CashierTransactions.Type::"Cash Withdrawal": BEGIN
                      IF (CashierTransactions."Transaction Type" = 'CW') OR
                         (CashierTransactions."Transaction Type" = 'BCW') OR
                         (CashierTransactions."Transaction Type" = 'GCW') AND
                       (CashierTransactions."Global Dimension 2 Code"='6679-01') THEN
                      CashierAmounts[32]+= CashierTransactions.Amount
                    END;
                    CashierTransactions.Type::"Cash Withdrawal": BEGIN
                      IF (CashierTransactions."Transaction Type" = 'CW') OR
                         (CashierTransactions."Transaction Type" = 'BCW') OR
                         (CashierTransactions."Transaction Type" = 'GCW') AND
                       (CashierTransactions."Global Dimension 2 Code"='6679-02') THEN
                      CashierAmounts[33]+= CashierTransactions.Amount
                    END;
                     CashierTransactions.Type::"Cash Withdrawal": BEGIN
                      IF (CashierTransactions."Transaction Type" = 'CW') OR
                         (CashierTransactions."Transaction Type" = 'BCW') OR
                         (CashierTransactions."Transaction Type" = 'GCW') AND
                       (CashierTransactions."Global Dimension 2 Code"='6679-03') THEN
                      CashierAmounts[34]+= CashierTransactions.Amount
                    END;
                     CashierTransactions.Type::"Cash Withdrawal": BEGIN
                      IF (CashierTransactions."Transaction Type" = 'CW') OR
                         (CashierTransactions."Transaction Type" = 'BCW') OR
                         (CashierTransactions."Transaction Type" = 'GCW') AND
                       (CashierTransactions."Global Dimension 2 Code"='6679-04') THEN
                      CashierAmounts[35]+= CashierTransactions.Amount
                    END;
                    CashierTransactions.Type::"Cash Withdrawal": BEGIN
                      IF (CashierTransactions."Transaction Type" = 'CW') OR
                         (CashierTransactions."Transaction Type" = 'BCW') OR
                         (CashierTransactions."Transaction Type" = 'GCW') AND
                       (CashierTransactions."Global Dimension 2 Code"='6679-05') THEN
                      CashierAmounts[36]+= CashierTransactions.Amount
                    END;
                    CashierTransactions.Type::"Cash Withdrawal": BEGIN
                      IF (CashierTransactions."Transaction Type" = 'CW') OR
                         (CashierTransactions."Transaction Type" = 'BCW') OR
                         (CashierTransactions."Transaction Type" = 'GCW') AND
                       (CashierTransactions."Global Dimension 2 Code"='6679-06') THEN
                      CashierAmounts[37]+= CashierTransactions.Amount
                    END;
                    //
                    CashierTransactions.Type::"Cash Withdrawal": BEGIN
                      IF (CashierTransactions."Transaction Type" = 'CW') OR
                         (CashierTransactions."Transaction Type" = 'BCW') OR
                         (CashierTransactions."Transaction Type" = 'GCW') AND
                       (CashierTransactions."Global Dimension 2 Code"='CIAGIINI') THEN
                      CashierAmounts[38]+= CashierTransactions.Amount
                    END;
                     CashierTransactions.Type::"Cash Withdrawal": BEGIN
                      IF (CashierTransactions."Transaction Type" = 'CW') OR
                         (CashierTransactions."Transaction Type" = 'BCW') OR
                         (CashierTransactions."Transaction Type" = 'GCW') AND
                       (CashierTransactions."Global Dimension 2 Code"='credit') THEN
                      CashierAmounts[39]+= CashierTransactions.Amount
                    END;
                   CashierTransactions.Type::"Cash Withdrawal": BEGIN
                      IF (CashierTransactions."Transaction Type" = 'CW') OR
                         (CashierTransactions."Transaction Type" = 'BCW') OR
                         (CashierTransactions."Transaction Type" = 'GCW') AND
                       (CashierTransactions."Global Dimension 2 Code"='credit') THEN
                      CashierAmounts[40]+= CashierTransactions.Amount
                    END;
                     CashierTransactions.Type::"Cash Withdrawal": BEGIN
                      IF (CashierTransactions."Transaction Type" = 'CW') OR
                         (CashierTransactions."Transaction Type" = 'BCW') OR
                         (CashierTransactions."Transaction Type" = 'GCW') AND
                       (CashierTransactions."Global Dimension 2 Code"='hq') THEN
                      CashierAmounts[41]+= CashierTransactions.Amount
                    END;
                     CashierTransactions.Type::"Cash Withdrawal": BEGIN
                      IF (CashierTransactions."Transaction Type" = 'CW') OR
                         (CashierTransactions."Transaction Type" = 'BCW') OR
                         (CashierTransactions."Transaction Type" = 'GCW') AND
                       (CashierTransactions."Global Dimension 2 Code"='JUNIOR DIGITAL') THEN
                      CashierAmounts[42]+= CashierTransactions.Amount
                    END;
                    CashierTransactions.Type::"Cash Withdrawal": BEGIN
                      IF (CashierTransactions."Transaction Type" = 'CW') OR
                         (CashierTransactions."Transaction Type" = 'BCW') OR
                         (CashierTransactions."Transaction Type" = 'GCW') AND
                       (CashierTransactions."Global Dimension 2 Code"='KIRINYAGA COTTON A') THEN
                      CashierAmounts[43]+= CashierTransactions.Amount
                    END;
                 CashierTransactions.Type::"Cash Withdrawal": BEGIN
                      IF (CashierTransactions."Transaction Type" = 'CW') OR
                         (CashierTransactions."Transaction Type" = 'BCW') OR
                         (CashierTransactions."Transaction Type" = 'GCW') AND
                       (CashierTransactions."Global Dimension 2 Code"='KIRINYAGA COTTON B') THEN
                      CashierAmounts[44]+= CashierTransactions.Amount
                    END;
                 CashierTransactions.Type::"Cash Withdrawal": BEGIN
                      IF (CashierTransactions."Transaction Type" = 'CW') OR
                         (CashierTransactions."Transaction Type" = 'BCW') OR
                         (CashierTransactions."Transaction Type" = 'GCW') AND
                       (CashierTransactions."Global Dimension 2 Code"='KIRINYAGA COTTON C') THEN
                      CashierAmounts[45]+= CashierTransactions.Amount
                    END;
                 CashierTransactions.Type::"Cash Withdrawal": BEGIN
                      IF (CashierTransactions."Transaction Type" = 'CW') OR
                         (CashierTransactions."Transaction Type" = 'BCW') OR
                         (CashierTransactions."Transaction Type" = 'GCW') AND
                       (CashierTransactions."Global Dimension 2 Code"='URUMANDI') THEN
                      CashierAmounts[46]+= CashierTransactions.Amount
                    END;
                    CashierTransactions.Type::Other: CashierAmounts[7]+= CashierTransactions.Amount;
                  END;
                UNTIL CashierTransactions.NEXT = 0;
                */
                TreasuryCashierTransactions.Reset;
                TreasuryCashierTransactions.SetFilter("Date Posted", '%1..%2', AsAt, AsAt1);
                TreasuryCashierTransactions.SetRange("Global Dimension 1 Code", DimensionValue.Code);
                TreasuryCashierTransactions.SetRange(Posted, true);
                //TreasuryCashierTransactions.SETFILTER(No,'TREAS9790');

                if TreasuryCashierTransactions.FindSet then
                    repeat
                        case TreasuryCashierTransactions."Transaction Type" of
                            TreasuryCashierTransactions."transaction type"::"Issue To Teller":
                                TreaAmounts[1] += TreasuryCashierTransactions.Amount;
                            TreasuryCashierTransactions."transaction type"::"Return To Treasury":
                                TreaAmounts[4] += TreasuryCashierTransactions.Amount;
                            TreasuryCashierTransactions."transaction type"::"End of Day Return to Treasury":
                                TreaAmounts[4] := TreaAmounts[4] + TreasuryCashierTransactions.Amount;
                        end;
                    until TreasuryCashierTransactions.Next = 0;
                // Mpesa Imprest
                // Equity Imprest
                // Equity Float Deposit
                // Coop impresest
                // M-lainsha imperest
                // Deposit-Coop Float
                // Equity Float
                // M-pesa Float
                // Mobile banking
                // Water bill
                // electricity bill
                // Paddy Transporter
                // wimax
                // Directors expenses
                // staff expenses
                // General EXPENSES

            end;

            trigger OnPreDataItem()
            begin
                if AsAt = 0D then
                    //  IF Section='' THEN
                    Error('Date and section Filter Is Required');
            end;
        }
        dataitem("Payments Header"; "Payments Header")
        {
            column(ReportForNavId_40; 40)
            {
            }
        }
        dataitem("Cashier Transactions"; "Cashier Transactions")
        {
            DataItemTableView = where(Amount = filter(> 0));
            column(ReportForNavId_81; 81)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PageNo)
            {
            }
            column(us; UserId)
            {
            }
            column(date; Format(Today, 0, 4))
            {
            }
            column(CompName; COMPANYNAME)
            {
            }
            column(No; "Cashier Transactions".No)
            {
            }
            column(Acount; "Cashier Transactions"."Account No")
            {
            }
            column(TransType; "Cashier Transactions"."Transaction Type")
            {
            }
            column(TransDate; "Cashier Transactions"."Transaction Date")
            {
            }
            column(Amount; "Cashier Transactions".Amount)
            {
            }
            column(Cashier; "Cashier Transactions".Cashier)
            {
            }
            column(CheDate; "Cashier Transactions"."Cheque Date")
            {
            }
            column(CheqNo; "Cashier Transactions"."Cheque No")
            {
            }
            column(ExpectedMaturity; "Cashier Transactions"."Expected Maturity Date")
            {
            }
            column(BankerCheqNo; "Cashier Transactions"."Bankers Cheque No")
            {
            }
            column(Dim2; "Cashier Transactions"."Global Dimension 2 Code")
            {
            }
            column(r; "Cashier Transactions".Posted)
            {
            }
            column(GlobalDimension1Code_CashierTransactions; "Cashier Transactions"."Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_CashierTransactions; "Cashier Transactions"."Global Dimension 2 Code")
            {
            }
            column(GD1Name; GD1Name)
            {
            }
            column(GD2Name; GD2Name)
            {
            }
            column(TransactionType_CashierTransactions; "Cashier Transactions"."Transaction Type")
            {
            }
            column(TransTypes; "Cashier Transactions".Type)
            {
            }
            column(rxto; rxto)
            {
            }
            column(sno; Sno)
            {
            }

            trigger OnAfterGetRecord()
            begin
                DimensionValue.Reset;
                DimensionValue.SetRange(Code, "Cashier Transactions"."Global Dimension 1 Code");
                if DimensionValue.Find('-') then begin
                    GD2Name := DimensionValue.Name;
                end;
                DimensionValue.Reset;
                DimensionValue.SetRange(Code, "Cashier Transactions"."Global Dimension 2 Code");
                if DimensionValue.Find('-') then begin
                    GD1Name := DimensionValue.Name;
                end;
                Sno += 1;
                BankAccountLedgerEntry.Reset;
                BankAccountLedgerEntry.SetRange("Document No.", "Cashier Transactions".No);
                BankAccountLedgerEntry.SetRange(Reversed, false);
                if not BankAccountLedgerEntry.Find('-') then
                    CurrReport.Skip;

                if "Cashier Transactions".Type = "Cashier Transactions".Type::Other then begin
                    GLEntry.Reset;
                    GLEntry.SetRange("Document No.", "Cashier Transactions".No);
                    if GLEntry.FindFirst then begin
                        GLEntry.CalcSums("Credit Amount");
                        Amt := GLEntry."Credit Amount";
                        CashierTransactions.Reset;
                        CashierTransactions.SetRange(Posted, true);
                        CashierTransactions.SetFilter("Date Posted", '%1..%2', AsAt, AsAt1);
                        CashierTransactions.SetRange("Global Dimension 1 Code", DimensionValue.Code);
                        if CashierTransactions.FindSet then
                            repeat
                                case CashierTransactions.Type of
                                    CashierTransactions.Type::"Cash Deposit":
                                        begin
                                            if (CashierTransactions."Transaction Type" = 'CD') /*OR
                       (CashierTransactions."Transaction Type" = 'GCD') OR
                       (CashierTransactions."Transaction Type" = 'BCD') OR
                       (CashierTransactions."Transaction Type" = 'ACD')*/ then
                                                CashierAmounts[1] += CashierTransactions.Amount;
                                        end;
                                    /* CashierTransactions.Type::"Cheque Deposit":BEGIN
                                     IF (CashierTransactions."Transaction Type" = 'CHEQUE') {OR
                                        (CashierTransactions."Transaction Type" = 'GCD') OR
                                        (CashierTransactions."Transaction Type" = 'BCD') OR
                                        (CashierTransactions."Transaction Type" = 'ACD')} THEN
                                       CHEQUE1+= CashierTransactions.Amount;
                                     END;*/
                                    CashierTransactions.Type::"Credit Receipt":
                                        CashierAmounts[2] += CashierTransactions.Amount;
                                    //CashierTransactions.Type::"Cheque Deposit": CashierAmounts[3]+= CashierTransactions.Amount;
                                    /*CashierTransactions.Type::"Cash Deposit": BEGIN
                                      IF (CashierTransactions."Transaction Type" = 'SD') OR
                                        (CashierTransactions."Transaction Type" = 'SC') THEN
                                        CashierAmounts[4]+= CashierTransactions.Amount;
                                    END;
                                    CashierTransactions.Type::"Cash Deposit": BEGIN
                                      IF (CashierTransactions."Transaction Type" = 'SC') or
                                      (CashierTransactions."Transaction Type" = 'SD') THEN
                                        CashierAmounts[5]+= CashierTransactions.Amount;
                                    END;*/
                                    CashierTransactions.Type::"Cash Withdrawal":
                                        begin
                                            if (CashierTransactions."Transaction Type" = 'CW') or
                                               (CashierTransactions."Transaction Type" = 'BCW') or
                                               (CashierTransactions."Transaction Type" = 'GCW') then
                                                CashierAmounts[6] += CashierTransactions.Amount;
                                        end;
                                    CashierTransactions.Type::Other:
                                        CashierAmounts[7] += CashierTransactions.Amount;
                                end;

                                "Cashier Transactions".Amount := Amt;

                                //END;
                                if "Cashier Transactions".Type = "Cashier Transactions".Type::"Cash Deposit" then begin

                                    if ("Cashier Transactions"."Transaction Type" = 'CD') or
                                       ("Cashier Transactions"."Transaction Type" = 'GCD') or
                                       ("Cashier Transactions"."Transaction Type" = 'BCD') or
                                       ("Cashier Transactions"."Transaction Type" = 'ACD') then
                                        CashierAmounts[1] += "Cashier Transactions".Amount
                                end;
                                if "Cashier Transactions".Type = "Cashier Transactions".Type::"Credit Receipt" then begin
                                    CashierAmounts[2] += "Cashier Transactions".Amount;
                                end;
                                if "Cashier Transactions".Type = "Cashier Transactions".Type::"Cheque Deposit" then begin
                                    CashierAmounts[3] += "Cashier Transactions".Amount;
                                    if "Cashier Transactions"."Bank Status" = "Cashier Transactions"."bank status"::Banked then CHEQUE1 += "Cashier Transactions".Amount;
                                end;
                                /*IF "Cashier Transactions".Type ="Cashier Transactions".Type::"Cash Deposit" THEN BEGIN
                                   IF ("Cashier Transactions"."Transaction Type" = 'SD') OR
                                   ("Cashier Transactions"."Transaction Type" = 'SC') THEN
                                     CashierAmounts[4]+= "Cashier Transactions".Amount;
                                 END;*/
                                /*IF "Cashier Transactions".Type ="Cashier Transactions".Type::"Cash Deposit" THEN BEGIN
                                  IF "Cashier Transactions"."Transaction Type" = 'SC' THEN
                                    CashierAmounts[5]+= "Cashier Transactions".Amount;
                                END;*/
                                if "Cashier Transactions".Type = "Cashier Transactions".Type::"Cash Withdrawal" then begin
                                    /* IF ("Cashier Transactions"."Transaction Type" = 'CW') OR
                                        ("Cashier Transactions"."Transaction Type" = 'BCW') OR
                                        ("Cashier Transactions"."Transaction Type" = 'GCW') THEN*/
                                    CashierAmounts[6] += "Cashier Transactions".Amount;
                                end;

                                if "Cashier Transactions".Type = "Cashier Transactions".Type::"Cash Deposit" then begin
                                    if (CashierTransactions."Transaction Type" = 'SD') or
                                    (CashierTransactions."Transaction Type" = 'SC')
                                    /*CashierTransactions."Product Category"::"Deposit Contribution" */then
                                        ///CashierTransactions.CALCFIELDS(Amount);
                                        CashierAmounts[8] += CashierTransactions.Amount;
                                end;
                            //rxto+="Cashier Transactions".Amount;

                            until CashierTransactions.Next = 0;
                    end;
                end;

                UserSetup.Reset;
                UserSetup.SetRange("User Name", UserId);
                if UserSetup.Find('-') then begin
                    namez := UserSetup."Full Name";
                end;

            end;

            trigger OnPreDataItem()
            begin
                CompanyInfo.Get;
                CompanyInfo.CalcFields(CompanyInfo.Picture);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Date From"; AsAt)
                {
                    ApplicationArea = All;
                    Caption = 'Date From';
                }
                field("Date To"; AsAt1)
                {
                    ApplicationArea = All;
                    Caption = 'Date To';
                }
                field(Branch; DimensionValue.Code)
                {
                    ApplicationArea = All;
                    Caption = 'Branch';
                    Enabled = true;
                    TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        ReceiptsHeader: Record "Receipts Header";
        ReceiptAmounts: array[20] of Decimal;
        PaymentAmounts: array[20] of Decimal;
        i: Integer;
        AsAt: Date;
        CashierAmounts: array[15] of Decimal;
        TreasuryCashierTransactions: Record "Treasury Cashier Transactions";
        TreaAmounts: array[5] of Decimal;
        TOTAL: Decimal;
        depositamounts: Decimal;
        withdrawalamounts: Decimal;
        x: Integer;
        KabikidepoC: Decimal;
        ciiginidepo: Decimal;
        CompanyInfo: Record "Company Information";
        GD2: Code[20];
        GD2Name: Text;
        DimensionValue: Record "Dimension Value";
        Sno: Integer;
        BankAccountLedgerEntry: Record "Bank Account Ledger Entry";
        Amt: Decimal;
        GLEntry: Record "G/L Entry";
        CashierTransactions: Record "Cashier Transactions";
        rxto: Decimal;
        section: Code[10];
        GD1Name: Text;
        Receipttotal: Decimal;
        UserSetup: Record User;
        namez: Text[100];
        AsAt1: Date;
        CHEQUE1: Decimal;
}
