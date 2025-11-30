#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532399 "Main Cash Journal2"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Main Cash Journal2.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem(BanksAcc; "Bank Account Ledger Entry")
        {
            DataItemTableView = where("Document No." = const('CTRANS109'));
            RequestFilterFields = "Bank Acc. Posting Group";
            column(ReportForNavId_1; 1)
            {
            }
            column(bddeposits; bddeposits)
            {
            }
            column(branhname; branhname)
            {
            }
            column(BRANHTREASURY; BRANHTREASURY)
            {
            }
            column(PostingDate_BanksAcc; BanksAcc."Posting Date")
            {
            }
            column(GlobalDimension1Code_BanksAcc; BanksAcc."Global Dimension 1 Code")
            {
            }
            column(BRANHTREASURYNEG; BRANHTREASURYNEG)
            {
            }
            column(RECIEVEFROMB; RECIEVEFROMB)
            {
            }
            column(intertelle; intertelle)
            {
            }
            column(coopcrd; coopcrd)
            {
            }
            column(coopdbt; coopdbt)
            {
            }
            column(closcoop; closcoop)
            {
            }
            column(opencoop; opencoop)
            {
            }
            column(mobilecrd; mobilecrd)
            {
            }
            column(mobiledbt; mobiledbt)
            {
            }
            column(closmobile; closmobile)
            {
            }
            column(openmobile; openmobile)
            {
            }
            column(openPAYBILL; openPAYBILL)
            {
            }
            column(closPAYBILL; closPAYBILL)
            {
            }
            column(PAYBILLDbt; PAYBILLDbt)
            {
            }
            column(PAYBILLcrd; PAYBILLcrd)
            {
            }
            column(openPAYBILLWD; openPAYBILLWD)
            {
            }
            column(closPAYBILLWD; closPAYBILLWD)
            {
            }
            column(PAYBILLWDdbt; PAYBILLWDdbt)
            {
            }
            column(PAYBILLWDcrd; PAYBILLWDcrd)
            {
            }
            column(openATMSETTLE; openATMSETTLE)
            {
            }
            column(closATMSETTLE; closATMSETTLEe)
            {
            }
            column(ATMSETTLEdbt; ATMSETTLEdbt)
            {
            }
            column(ATMSETTLEcrd; ATMSETTLEcrd)
            {
            }
            column(openTELLER; openTELLER)
            {
            }
            column(closTELLER; closTELLER)
            {
            }
            column(TELLERdbt; TELLERdbt)
            {
            }
            column(TELLERcrd; TELLERcrd)
            {
            }
            column(Mpesafloat; Mpesafloat)
            {
            }
            column(Pettycashimprest; Pettycashimprest)
            {
            }
            column(Mobilebanking; Mobilebanking)
            {
            }
            column(CopCurrDbt; CopCurrDbt)
            {
            }
            column(CopCurrCrd; CopCurrCrd)
            {
            }
            column(KCBCurrDbt; KCBCurrDbt)
            {
            }
            column(KCBCurrCrd; KCBCurrCrd)
            {
            }
            column(EquityCurrDbt; EquityCurrDbt)
            {
            }
            column(EquityCurrCrd; EquityCurrCrd)
            {
            }
            column(MFloatDbt; MFloatDbt)
            {
            }
            column(MFloatCrd; MFloatCrd)
            {
            }
            column(EquityFloatDbt; EquityFloatDbt)
            {
            }
            column(EquityFloatCrds; EquityFloatCrd)
            {
            }
            column(CoopFLoatDbt; CoopFLoatDbt)
            {
            }
            column(CoopFLoatCrd; CoopFLoatCrd)
            {
            }
            column(UniTrustFLoatDbts; UniTrustFLoatDbt)
            {
            }
            column(UniTrustFLoatCrd; UniTrustFLoatCrd)
            {
            }
            column(MImprestDbt; MImprestDbt)
            {
            }
            column(MImprestCrd; MImprestCrd)
            {
            }
            column(EquityImprestDbt; EquityImprestDbt)
            {
            }
            column(EquityImprestCrd; EquityImprestCrd)
            {
            }
            column(CoopImprestDbt; CoopImprestDbt)
            {
            }
            column(CoopImprestCrd; CoopImprestCrd)
            {
            }
            column(PettyImprestDbt; PettyImprestDbt)
            {
            }
            column(PettyImprestCrd; PettyImprestCrd)
            {
            }
            column(CloBalEqty; CloBalEqty)
            {
            }
            column(CloBalCoop; CloBalCoop)
            {
            }
            column(CloBalKcb; CloBalKcb)
            {
            }
            column(CloBalEqtyFloat; CloBalEqtyFloat)
            {
            }
            column(CloBalMpFloat; CloBalMpFloat)
            {
            }
            column(CloBalCoopFloat; CloBalCoopFloat)
            {
            }
            column(CloBalKcbFloat; CloBalKcbFloat)
            {
            }
            column(CloBalEqtyImpre; CloBalEqtyImpre)
            {
            }
            column(CloBalCoopImpre; CloBalCoopImpre)
            {
            }
            column(CloBalPettyImpre; CloBalPettyImpre)
            {
            }
            column(ClosBalMImprest; ClosBalMImprest)
            {
            }
            column(ClosBalUniTrustFLoat; ClosBalUniTrustFLoat)
            {
            }
            column(MemDepoAmt; MemDepoAmt)
            {
            }
            column(SaccoSharesAmt; SaccoSharesAmt)
            {
            }
            column(UnWithDepoAmt; UnWithDepoAmt)
            {
            }
            column(openTREASURY; openTREASURY)
            {
            }
            column(OpenBalEqty; OpenBalEqty)
            {
            }
            column(OpenBalCoop; OpenBalCoop)
            {
            }
            column(OpenBalKcb; OpenBalKcb)
            {
            }
            column(OpenBalMpFloat; OpenBalMpFloat)
            {
            }
            column(OpenBalEqtyFloat; OpenBalEqtyFloat)
            {
            }
            column(OpenBalKcbFloat; OpenBalKcbFloat)
            {
            }
            column(OpenBalCoopFloat; OpenBalCoopFloat)
            {
            }
            column(OpenBalUniTrustFLoat; OpenBalUniTrustFLoat)
            {
            }
            column(OpenBalEqtyImpre; OpenBalEqtyImpre)
            {
            }
            column(OpenBalCoopImpre; OpenBalCoopImpre)
            {
            }
            column(OpenBalPettyImpre; OpenBalPettyImpre)
            {
            }
            column(OpenBalMImprest; OpenBalMImprest)
            {
            }
            column(OpenBalUniTrustFLoat1; OpenBalUniTrustFLoat)
            {
            }
            column(ChequeDep; ChequeDep)
            {
            }
            column(CreditRec; CreditRec)
            {
            }
            column(CashWith; CashWith)
            {
            }
            column(FieldCashCollAmt; FieldCashCollAmt)
            {
            }
            column(Equityimprestrec; Equityimprestrec)
            {
            }
            column(Mlainshaimprestrec; Mlainshaimprestrec)
            {
            }
            column(Mpesaimprestrec; Mpesaimprestrec)
            {
            }
            column(RentPaymentrec; RentPaymentrec)
            {
            }
            column(salesofairtimerec; salesofairtimerec)
            {
            }
            column(salesofphotocopyrec; salesofphotocopyrec)
            {
            }
            column(Fieldcashcollectionrec; Fieldcashcollectionrec)
            {
            }
            column(Generalreceiptsrec; Generalreceiptsrec)
            {
            }
            column(Coopimprestrec; Coopimprestrec)
            {
            }
            column(Itemsdisposalrec; Itemsdisposalrec)
            {
            }
            column(MarketingPublicrelationrec; MarketingPublicrelationrec)
            {
            }
            column(Contigencyrec; Contigencyrec)
            {
            }
            column(EquityImprestpay; EquityImprestpay)
            {
            }
            column(Mpesaimprestpay; Mpesaimprestpay)
            {
            }
            column(EquityFloatDepositpay; EquityFloatDepositpay)
            {
            }
            column(Coopimpresestpay; Coopimpresestpay)
            {
            }
            column(Mlainshaimprestpay; Mlainshaimprestpay)
            {
            }
            column(DepositCoopFloatpay; DepositCoopFloatpay)
            {
            }
            column(EquityFloatpay; EquityFloatpay)
            {
            }
            column(Waterbillpay; Waterbillpay)
            {
            }
            column(electricitybillpay; electricitybillpay)
            {
            }
            column(PaddyTransporterpay; PaddyTransporterpay)
            {
            }
            column(wimaxpay; wimaxpay)
            {
            }
            column(Directorsexpensespay; Directorsexpensespay)
            {
            }
            column(staffexpensespay; staffexpensespay)
            {
            }
            column(GeneralEXPENSESpay; GeneralEXPENSESpay)
            {
            }
            column(Bankedchequepay; Bankedchequepay)
            {
            }
            column(Repairsmainteinancepay; Repairsmainteinancepay)
            {
            }
            column(Incomewitholdingtaxpay; Incomewitholdingtaxpay)
            {
            }
            column(MarketingPublicrelationpay; MarketingPublicrelationpay)
            {
            }
            column(ATMFloatpay; ATMFloatpay)
            {
            }
            column(Contigencypay; Contigencypay)
            {
            }
            column(totrec; totrec)
            {
            }
            column(totpay; totpay)
            {
            }
            column(loanfee; loanfee)
            {
            }
            column(Amount_BanksAcc; BanksAcc.Amount)
            {
            }

            trigger OnAfterGetRecord()
            begin
                //Paybilldepo
                DateFilter := '..' + Format(CalcDate('-1D', PDate));
                Paybillwithdrawal.Reset;

                Paybillwithdrawal.SetFilter("No.", '400-000-410');
                Paybillwithdrawal.SetFilter("Date Filter", DateFilter);
                if Paybillwithdrawal.Find('-') then begin
                    Paybillwithdrawal.CalcFields("Net Change");
                    OpenBalPaybillwithdrawal := Paybillwithdrawal."Net Change";
                end;
                DateFilter := '..' + Format(CalcDate('-1D', PDate));
                Paybillwithdrawal.Reset;
                Paybillwithdrawal.SetFilter("No.", '400-000-418');

                Paybillwithdrawal.SetFilter("Date Filter", DateFilter);
                if Paybillwithdrawal.Find('-') then begin
                    Paybillwithdrawal.CalcFields("Net Change");
                    openPAYBILLWD := OpenBalPaybillwithdrawal + Paybillwithdrawal."Net Change";
                end;
                DateFilter := '';
                DateFilter := '..' + Format(PDate);
                Paybillwithdrawal.Reset;
                Paybillwithdrawal.SetFilter("No.", '400-000-410');
                Paybillwithdrawal.SetFilter("Date Filter", DateFilter);
                if Paybillwithdrawal.Find('-') then begin
                    Paybillwithdrawal.CalcFields("Net Change");
                    ClosBalPaybillwithdrawal := Paybillwithdrawal."Net Change";
                end;
                DateFilter := '';
                DateFilter := '..' + Format(PDate);
                Paybillwithdrawal.Reset;
                Paybillwithdrawal.SetFilter("No.", '400-000-418');
                Paybillwithdrawal.SetFilter("Date Filter", DateFilter);
                if Paybillwithdrawal.Find('-') then begin
                    Paybillwithdrawal.CalcFields("Net Change");
                    closPAYBILLWD := ClosBalPaybillwithdrawal + Paybillwithdrawal."Net Change";
                end;

                DateFilter := '';
                DateFilter := Format(PDate) + '..' + Format(PDate);
                Paybillwithdrawal.Reset;
                Paybillwithdrawal.SetRange("No.", '400-000-410');
                Paybillwithdrawal.SetFilter("Date Filter", DateFilter);
                if Paybillwithdrawal.Find('-') then begin
                    Paybillwithdrawal.CalcFields("Debit Amount", "Credit Amount");
                    PaybillwithdrawalDbt := Paybillwithdrawal."Debit Amount";
                    Paybillwithdrawalcrd := Paybillwithdrawal."Credit Amount";
                end;
                DateFilter := '';
                DateFilter := Format(PDate) + '..' + Format(PDate);
                Paybillwithdrawal.Reset;
                Paybillwithdrawal.SetRange("No.", '400-000-418');
                Paybillwithdrawal.SetFilter("Date Filter", DateFilter);
                if Paybillwithdrawal.Find('-') then begin
                    Paybillwithdrawal.CalcFields("Debit Amount", "Credit Amount");
                    PAYBILLWDdbt := PaybillwithdrawalDbt + Paybillwithdrawal."Debit Amount";
                    PAYBILLWDcrd := Paybillwithdrawalcrd + Paybillwithdrawal."Credit Amount";
                end;
                //paybilldepo
                //unitrust
                DateFilter := '..' + Format(CalcDate('-1D', PDate));
                UnitTrust.Reset;
                UnitTrust.SetRange("No.", '400-000-501');
                UnitTrust.SetFilter("Date Filter", DateFilter);
                if UnitTrust.Find('-') then begin
                    UnitTrust.CalcFields("Net Change");
                    OpenBalUniTrustFLoat := UnitTrust."Net Change";
                end;

                DateFilter := '';
                DateFilter := '..' + Format(PDate);
                UnitTrust.Reset;
                UnitTrust.SetRange("No.", '400-000-501');
                UnitTrust.SetFilter("Date Filter", DateFilter);
                if UnitTrust.Find('-') then begin
                    UnitTrust.CalcFields("Net Change");
                    ClosBalUniTrustFLoat := UnitTrust."Net Change";
                end;

                DateFilter := '';
                DateFilter := Format(PDate) + '..' + Format(PDate);
                UnitTrust.Reset;
                UnitTrust.SetRange("No.", '400-000-501');
                UnitTrust.SetFilter("Date Filter", DateFilter);
                if UnitTrust.Find('-') then begin
                    UnitTrust.CalcFields("Debit Amount", "Credit Amount");
                    UniTrustFLoatDbt += UnitTrust."Debit Amount";
                    UniTrustFLoatCrd += UnitTrust."Credit Amount";
                end;
                //unitrust
                //inter teller
                TreasuryCashierTransactions.Reset;
                TreasuryCashierTransactions.SetFilter("Date Posted", DateFilter);
                TreasuryCashierTransactions.SetRange("Global Dimension 1 Code", DimensionValue.Code);
                TreasuryCashierTransactions.SetRange(Posted, true);
                //TreasuryCashierTransactions.SETFILTER(No,'TREAS9790');

                if TreasuryCashierTransactions.FindSet then
                    repeat
                        case TreasuryCashierTransactions."Transaction Type" of
                            TreasuryCashierTransactions."transaction type"::"Inter Teller Transfers":
                                intertelle += TreasuryCashierTransactions.Amount;
                            TreasuryCashierTransactions."transaction type"::"Receive From Bank":
                                RECIEVEFROMB += TreasuryCashierTransactions.Amount;
                        end;
                    until TreasuryCashierTransactions.Next = 0;
                //inter teller
                //coo mtk
                DateFilter := '..' + Format(CalcDate('-1D', PDate));
                UnitTrust.Reset;
                UnitTrust.SetRange("No.", '400-000-502');
                UnitTrust.SetFilter("Date Filter", DateFilter);
                if UnitTrust.Find('-') then begin
                    UnitTrust.CalcFields("Net Change");
                    opencoop := UnitTrust."Net Change";
                end;

                DateFilter := '';
                DateFilter := '..' + Format(PDate);
                UnitTrust.Reset;
                UnitTrust.SetRange("No.", '400-000-502');
                UnitTrust.SetFilter("Date Filter", DateFilter);
                if UnitTrust.Find('-') then begin
                    UnitTrust.CalcFields("Net Change");
                    closcoop := UnitTrust."Net Change";
                end;

                DateFilter := '';
                DateFilter := Format(PDate) + '..' + Format(PDate);
                UnitTrust.Reset;
                UnitTrust.SetRange("No.", '400-000-502');
                UnitTrust.SetFilter("Date Filter", DateFilter);
                if UnitTrust.Find('-') then begin
                    UnitTrust.CalcFields("Debit Amount", "Credit Amount");
                    coopdbt += UnitTrust."Debit Amount";
                    coopcrd += UnitTrust."Credit Amount";
                end;
                //coop mtk
                //teller
                DateFilter := '..' + Format(CalcDate('-1D', PDate));
                UnitTrust.Reset;
                UnitTrust.SetRange("No.", '400-000-402');
                UnitTrust.SetFilter("Date Filter", DateFilter);
                if UnitTrust.Find('-') then begin
                    UnitTrust.CalcFields("Net Change");
                    openTELLER := UnitTrust."Net Change";
                end;

                DateFilter := '';
                DateFilter := '..' + Format(PDate);
                UnitTrust.Reset;
                UnitTrust.SetRange("No.", '400-000-402');
                UnitTrust.SetFilter("Date Filter", DateFilter);
                if UnitTrust.Find('-') then begin
                    UnitTrust.CalcFields("Net Change");
                    closTELLER := UnitTrust."Net Change";
                end;
                //teller
                //atm
                DateFilter := '..' + Format(CalcDate('-1D', PDate));
                UnitTrust.Reset;
                UnitTrust.SetRange("No.", '400-000-416');
                UnitTrust.SetFilter("Date Filter", DateFilter);
                if UnitTrust.Find('-') then begin
                    UnitTrust.CalcFields("Net Change");
                    openATMSETTLE := UnitTrust."Net Change";
                end;

                DateFilter := '';
                DateFilter := '..' + Format(PDate);
                UnitTrust.Reset;
                UnitTrust.SetRange("No.", '400-000-416');
                UnitTrust.SetFilter("Date Filter", DateFilter);
                if UnitTrust.Find('-') then begin
                    UnitTrust.CalcFields("Net Change");
                    closATMSETTLEe := UnitTrust."Net Change";
                end;

                DateFilter := '';
                DateFilter := Format(PDate) + '..' + Format(PDate);
                UnitTrust.Reset;
                UnitTrust.SetRange("No.", '400-000-416');
                UnitTrust.SetFilter("Date Filter", DateFilter);
                if UnitTrust.Find('-') then begin
                    UnitTrust.CalcFields("Debit Amount", "Credit Amount");
                    ATMSETTLEdbt := UnitTrust."Debit Amount";
                    ATMSETTLEcrd := UnitTrust."Credit Amount";
                end;
                //atm
                //Paybillwithdrawal
                DateFilter := '..' + Format(CalcDate('-1D', PDate));
                Paybillwithdrawal.Reset;
                Paybillwithdrawal.SetRange("No.", '400-000-412');
                Paybillwithdrawal.SetFilter("Date Filter", DateFilter);
                if Paybillwithdrawal.Find('-') then begin
                    Paybillwithdrawal.CalcFields("Net Change");
                    openPAYBILL := Paybillwithdrawal."Net Change";
                end;

                DateFilter := '';
                DateFilter := '..' + Format(PDate);
                Paybillwithdrawal.Reset;
                Paybillwithdrawal.SetRange("No.", '400-000-412');
                Paybillwithdrawal.SetFilter("Date Filter", DateFilter);
                if Paybillwithdrawal.Find('-') then begin
                    Paybillwithdrawal.CalcFields("Net Change");
                    closPAYBILL := Paybillwithdrawal."Net Change";
                end;

                DateFilter := '';
                DateFilter := Format(PDate) + '..' + Format(PDate);
                Paybillwithdrawal.Reset;
                Paybillwithdrawal.SetRange("No.", '400-000-412');
                Paybillwithdrawal.SetFilter("Date Filter", DateFilter);
                if Paybillwithdrawal.Find('-') then begin
                    Paybillwithdrawal.CalcFields("Debit Amount", "Credit Amount");
                    PAYBILLDbt += Paybillwithdrawal."Debit Amount";
                    PAYBILLcrd += Paybillwithdrawal."Credit Amount";
                end;

                //paybill withr
                //paybildepo


                OpeningBanks.Reset;

                //OpeningBanks.SETFILTER("Bank Acc. Posting Group",'%1|%2|%3|%4|%5|%6|%7|%8|%9|%10|%11|%12','COOPBANK','EQUITYBANK','KCBBANK','EQTYFLOAT','COOPFLOAT','MPESAFLOAT','MPSAIMPRST','EQTYIMPRST','COOPIMPRST','PETTY CASH','TREASURY');
                ClosingBanks.SetFilter("Bank Acc. Posting Group", 'COOPBANK|EQUITYBANK|KCBBANK|EQTYFLOAT|COOPFLOAT|PAYBILL|PAYBILLWD|ATMSETTLE|TELLER');
                ClosingBanks.SetFilter("Bank Acc. Posting Group", 'MPESAFLOAT|MPSAIMPRST|EQTYIMPRST|COOPIMPRST|PETTY CASH|TREASURY|CO-OP C2B');
                OpeningBanks.SetFilter(OpeningBanks."Date Filter", '..%1', CalcDate('-1D', PDate));
                if OpeningBanks.FindSet then
                    repeat
                        OpeningBanks.CalcFields("Net Change");
                        case OpeningBanks."Bank Acc. Posting Group" of
                            'COOPBANK':
                                begin
                                    OpenBalCoop := OpeningBanks."Net Change";
                                end;

                            'EQUITYBANK':
                                begin
                                    OpenBalEqty += OpeningBanks."Net Change";
                                end;
                            'KCBBANK':
                                begin
                                    OpenBalKcb += OpeningBanks."Net Change";
                                end;
                            'COOPFLOAT':
                                begin
                                    OpenBalCoopFloat += OpeningBanks."Net Change";
                                end;
                            'EQTYFLOAT':
                                begin
                                    OpenBalEqtyFloat += OpeningBanks."Net Change";
                                end;
                            'MPESAFLOAT':
                                begin
                                    OpenBalMpFloat += OpeningBanks."Net Change";
                                end;
                            'MPSAIMPRST':
                                begin
                                    OpenBalMImprest += OpeningBanks."Net Change";
                                end;
                            'EQTYIMPRST':
                                begin
                                    OpenBalEqtyImpre += OpeningBanks."Net Change";
                                end;
                            'COOPIMPRST':
                                begin
                                    OpenBalCoopImpre += OpeningBanks."Net Change";
                                end;
                            'PETTY CASH':
                                begin
                                    OpenBalPettyImpre += OpeningBanks."Net Change";
                                end;
                            'PAYBILL|CO-OP C2B':
                                begin
                                    //openPAYBILL+=OpeningBanks."Net Change";
                                end;
                            'PAYBILLWD':
                                begin
                                    // openPAYBILLWD+=OpeningBanks."Net Change";
                                end;
                            'ATMSETTLE':
                                begin
                                    //openATMSETTLE+=OpeningBanks."Net Change";
                                end;
                        end;
                    until OpeningBanks.Next = 0;

                BankAccountBRA.Reset;
                BankAccountBRA.SetFilter("Bank Acc. Posting Group", 'TREASURY');
                BankAccountBRA.SetFilter(BankAccountBRA."Date Filter", '..%1', CalcDate('-1D', PDate));
                //BankAccountBRA.SETRANGE("Global Dimension 2 Filter",DimensionValue.Code);
                if BankAccountBRA.FindSet then
                    repeat
                        BankAccountBRA.CalcFields("Net Change");
                        if BankAccountBRA."Bank Acc. Posting Group" = 'TREASURY' then begin
                            if DimensionValue.Code = 'HQ' then begin
                                BankAccountBRA.SetFilter(Name, 'Main Cash');
                                openTREASURY := BankAccountBRA."Net Change"
                            end else if DimensionValue.Code = 'CIAGIINI' then begin
                                BankAccountBRA.SetFilter(Name, 'Main Cash-Ciagiini Branch');
                                //IF OpeningBanks.Name='Main Cash' THEN BEGIN
                                openTREASURY := BankAccountBRA."Net Change";
                            end;
                        end;
                    // END;
                    until BankAccountBRA.Next = 0;
                ClosingBanks.Reset;
                //ClosingBanks.SETRANGE("Global Dimension 2 Code",DimensionValue.Code);
                //ClosingBanks.SETFILTER("Bank Acc. Posting Group",'%1|%2|%3|%4|%5|%6|%7|%8|%9|%10','COOPBANK','EQUITYBANK','KCBBANK','EQTYFLOAT','COOPFLOAT','MPESAFLOAT','MPSAIMPRST','EQTYIMPRST','COOPIMPRST','PETTY CASH');
                OpeningBanks.SetFilter("Bank Acc. Posting Group", 'COOPBANK|EQUITYBANK|KCBBANK|EQTYFLOAT|COOPFLOAT|PAYBILL|PAYBILLWD|ATMSETTLE|TELLER');
                OpeningBanks.SetFilter("Bank Acc. Posting Group", 'MPESAFLOAT|MPSAIMPRST|EQTYIMPRST|COOPIMPRST|PETTY CASH|TREASURY|CO-OP C2B');
                ClosingBanks.SetFilter(ClosingBanks."Date Filter", '..%1', PDate);
                if ClosingBanks.Find('-') then begin
                    repeat
                        ClosingBanks.CalcFields("Net Change");
                        case ClosingBanks."Bank Acc. Posting Group" of
                            'COOPBANK':
                                begin
                                    CloBalCoop := ClosingBanks."Net Change";
                                end;
                            'EQUITYBANK':
                                begin
                                    CloBalEqty := ClosingBanks."Net Change";
                                end;
                            'KCBBANK':
                                begin
                                    CloBalKcb := ClosingBanks."Net Change";
                                end;
                            'COOPFLOAT':
                                begin
                                    CloBalCoopFloat += ClosingBanks."Net Change";
                                end;
                            'EQTYFLOAT':
                                begin
                                    CloBalEqtyFloat += ClosingBanks."Net Change";
                                end;
                            'MPESAFLOAT':
                                begin
                                    CloBalMpFloat += ClosingBanks."Net Change";
                                end;
                            'MPSAIMPRST':
                                begin
                                    ClosBalMImprest += ClosingBanks."Net Change";
                                end;
                            'EQTYIMPRST':
                                begin
                                    CloBalEqtyImpre += ClosingBanks."Net Change";
                                end;
                            'COOPIMPRST':
                                begin
                                    CloBalCoopImpre += ClosingBanks."Net Change";
                                end;
                            'PETTY CASH':
                                begin
                                    CloBalPettyImpre += Abs(ClosingBanks."Net Change");
                                end;
                            'PAYBILL|CO-OP C2B':
                                begin
                                    // closPAYBILL+=ABS(ClosingBanks."Net Change");
                                end;
                            'PAYBILLWD':
                                begin
                                    //closPAYBILLWD+=ABS(ClosingBanks."Net Change");
                                end;
                            'ATMSETTLE':
                                begin
                                    // closATMSETTLEe+=ABS(ClosingBanks."Net Change");
                                end;
                            'TELLER':
                                begin
                                    if (OpeningBanks."No." = 'TELL0005') or (OpeningBanks."No." = 'TELL0006') or (OpeningBanks."No." = 'TELL0007') or (OpeningBanks."No." = 'TELL0008') then
                                        if (OpeningBanks."No." = 'TELL0009') or (OpeningBanks."No." = 'TELL0010') or (OpeningBanks."No." = 'TELL0011') or (OpeningBanks."No." = 'TELL0012') then
                                            if (OpeningBanks."No." = 'TELL0013') or (OpeningBanks."No." = 'TELL0014') or (OpeningBanks."No." = 'TELL0015') or (OpeningBanks."No." = 'TELL0016') then
                                                if (OpeningBanks."No." = 'TELL0017') or (OpeningBanks."No." = 'TELL0018') or (OpeningBanks."No." = 'TELL0019') then
                                                    if (OpeningBanks."No." = 'TELL0021') or (OpeningBanks."No." = 'TELL0020') or (OpeningBanks."No." = 'TELL0021') then begin

                                                        //closTELLER+=OpeningBanks."Net Change";
                                                    end;

                                end;
                        end;
                    until ClosingBanks.Next = 0;
                end;

                DateFilter := '';
                DateFilter := Format(PDate) + '..' + Format(PDate);
                ClosingBanks.Reset;
                //ClosingBanks.SETFILTER("Bank Acc. Posting Group",'%1|%2|%3|%4|%5|%6|%7|%8|%9|%10','COOPBANK','EQUITYBANK','KCBBANK','EQTYFLOAT','COOPFLOAT','MPESAFLOAT','MPSAIMPRST','EQTYIMPRST','COOPIMPRST','PETTY CASH');
                OpeningBanks.SetFilter("Bank Acc. Posting Group", 'COOPBANK|EQUITYBANK|KCBBANK|EQTYFLOAT|COOPFLOAT|PAYBILL|PAYBILLWD|ATMSETTLE|TELLER');
                OpeningBanks.SetFilter("Bank Acc. Posting Group", 'MPESAFLOAT|MPSAIMPRST|EQTYIMPRST|COOPIMPRST|PETTY CASH|TREASURY|CO-OP C2B');
                ClosingBanks.SetFilter(ClosingBanks."Date Filter", DateFilter);
                if ClosingBanks.Find('-') then begin
                    repeat
                        ClosingBanks.CalcFields("Debit Amount", "Credit Amount");
                        case ClosingBanks."Bank Acc. Posting Group" of
                            'COOPBANK':
                                begin
                                    CopCurrDbt := ClosingBanks."Debit Amount";
                                    CopCurrCrd := ClosingBanks."Credit Amount";
                                end;
                            'EQUITYBANK':
                                begin
                                    EquityCurrDbt := ClosingBanks."Debit Amount";
                                    EquityCurrCrd := ClosingBanks."Credit Amount";
                                end;
                            'KCBBANK':
                                begin
                                    KCBCurrDbt += ClosingBanks."Debit Amount";
                                    KCBCurrCrd += ClosingBanks."Credit Amount";
                                end;
                            'COOPFLOAT':
                                begin
                                    CoopFLoatDbt += ClosingBanks."Debit Amount";
                                    CoopFLoatCrd += ClosingBanks."Credit Amount";
                                end;
                            'EQTYFLOAT':
                                begin
                                    EquityFloatDbt += ClosingBanks."Debit Amount";
                                    EquityFloatCrd += ClosingBanks."Credit Amount";
                                end;
                            'MPESAFLOAT':
                                begin
                                    MFloatDbt := ClosingBanks."Debit Amount";
                                    MFloatCrd := ClosingBanks."Credit Amount";
                                end;
                            'MPSAIMPRST':
                                begin
                                    MImprestDbt += Abs(ClosingBanks."Debit Amount");
                                    MImprestCrd += Abs(ClosingBanks."Credit Amount");
                                end;
                            'EQTYIMPRST':
                                begin
                                    EquityImprestDbt += ClosingBanks."Debit Amount";
                                    EquityImprestCrd += ClosingBanks."Credit Amount";
                                end;
                            'COOPIMPRST':
                                begin
                                    CoopImprestDbt += ClosingBanks."Debit Amount";
                                    CoopImprestCrd += ClosingBanks."Credit Amount";
                                end;
                            'PETTY CASH':
                                begin
                                    PettyImprestDbt += ClosingBanks."Debit Amount";
                                    PettyImprestCrd += ClosingBanks."Credit Amount";
                                end;
                            'PAYBILL|CO-OP C2B':
                                begin
                                    //PAYBILLDbt+=ClosingBanks."Debit Amount";
                                    //PAYBILLcrd+=ClosingBanks."Credit Amount";
                                end;
                            'PAYBILLWD':
                                begin
                                    //PAYBILLWDdbt+=ClosingBanks."Debit Amount";
                                    //PAYBILLWDcrd+=ClosingBanks."Credit Amount";
                                end;
                            'ATMSETTLE':
                                begin
                                    //  ATMSETTLEdbt+=ClosingBanks."Debit Amount";
                                    //  ATMSETTLEcrd+=ClosingBanks."Credit Amount";
                                end;
                            'TELLER':
                                begin
                                    ClosingBanks.SetFilter(Amount, '<0');
                                    if (ClosingBanks."No." = 'TELL0005') or (ClosingBanks."No." = 'TELL0006') or (ClosingBanks."No." = 'TELL0007') or (ClosingBanks."No." = 'TELL0008') then
                                        if (ClosingBanks."No." = 'TELL0009') or (ClosingBanks."No." = 'TELL0010') or (ClosingBanks."No." = 'TELL0011') or (ClosingBanks."No." = 'TELL0012') then
                                            if (ClosingBanks."No." = 'TELL0013') or (ClosingBanks."No." = 'TELL0014') or (ClosingBanks."No." = 'TELL0015') or (ClosingBanks."No." = 'TELL0016') then
                                                if (ClosingBanks."No." = 'TELL0017') or (ClosingBanks."No." = 'TELL0018') or (ClosingBanks."No." = 'TELL0019') or (ClosingBanks."No." = 'TELL0020') or (ClosingBanks."No." = 'TELL0021') then
                                                    //ClosingBanks.CALCFIELDS(Amount);
                                                    // IF ClosingBanks.Amount>0 THEN BEGIN
                                                    tryyy += ClosingBanks."Debit Amount";
                                    // END ELSE IF ClosingBanks.Amount<0  THEN BEGIN
                                    tryyy += ClosingBanks."Credit Amount";
                                    // END;

                                end;
                        end;
                    until ClosingBanks.Next = 0;
                end;
                ///mobile
                DateFilter := '..' + Format(CalcDate('-1D', PDate));
                UnitTrust.Reset;
                UnitTrust.SetRange("No.", '400-000-411');
                UnitTrust.SetFilter("Date Filter", DateFilter);
                if UnitTrust.Find('-') then begin
                    UnitTrust.CalcFields("Net Change");
                    openmobile := UnitTrust."Net Change";
                end;

                DateFilter := '';
                DateFilter := '..' + Format(PDate);
                UnitTrust.Reset;
                UnitTrust.SetRange("No.", '400-000-411');
                UnitTrust.SetFilter("Date Filter", DateFilter);
                if UnitTrust.Find('-') then begin
                    UnitTrust.CalcFields("Net Change");
                    closmobile := UnitTrust."Net Change";
                end;

                DateFilter := '';
                DateFilter := Format(PDate) + '..' + Format(PDate);
                UnitTrust.Reset;
                UnitTrust.SetRange("No.", '400-000-411');
                UnitTrust.SetFilter("Date Filter", DateFilter);
                if UnitTrust.Find('-') then begin
                    UnitTrust.CalcFields("Debit Amount", "Credit Amount");
                    mobiledbt += UnitTrust."Debit Amount";
                    mobilecrd += UnitTrust."Credit Amount";
                end;
                ///mobile
                //branch
                BankAccountleger.Reset;
                BankAccountleger.SetFilter("Posting Date", DateFilter);
                BankAccountleger.SetFilter("Bank Acc. Posting Group", 'TREASURY');
                //BanksAcc.SETRANGE("Global Dimension 1 Code",DimensionValue.Code);
                BankAccountleger.SetFilter(Description, 'BRANCH TREASURY TRANSACTIONS');

                BankAccountleger.SetFilter("Bank Account No.", 'BIMP0013|BIMP0016');
                //BanksAcc.SETFILTER("Bank Account No.",'TELL0017|TELL0018|TELL0019|TELL0020|TELL0021');
                if BankAccountleger.Find('-') then begin
                    repeat
                        //BankAccountLedgerEntry.CALCFIELDS(Amount);
                        if BankAccountleger.Amount > 0 then begin
                            //BanksAcc.CALCFIELDS(Amount);
                            if DimensionValue.Code = 'HQ' then begin
                                BRANHTREASURY := 0;
                            end else
                                BRANHTREASURY += BankAccountleger.Amount;
                        end else if BankAccountleger.Amount < 0 then begin
                            if DimensionValue.Code = 'CIAGIINI' then begin
                                // BanksAcc.CALCFIELDS(Amount);
                                BRANHTREASURYNEG := 0;
                            end else
                                BRANHTREASURYNEG += BankAccountleger.Amount * -1;
                        end;
                    until BankAccountleger.Next = 0;
                end;
                //branch tr
                BanksAcc.Reset;
                BanksAcc.SetFilter("Posting Date", DateFilter);
                BanksAcc.SetFilter("Bank Acc. Posting Group", 'TELLER');
                BanksAcc.SetFilter("Bank Account No.", 'TELL0005|TELL0006|TELL0008|TELL0009|TELL0010|TELL0011|TELL0012|TELL0013|TELL0014|TELL0015|TELL0016|TELL0017|TELL0019|TELL0020|TELL0021');
                //BanksAcc.SETFILTER("Bank Account No.",'TELL0017|TELL0018|TELL0019|TELL0020|TELL0021');
                if BanksAcc.Find('-') then begin
                    repeat
                        //BankAccountLedgerEntry.CALCFIELDS(Amount);
                        if BanksAcc.Amount > 0 then begin
                            //BanksAcc.CALCFIELDS(Amount);
                            TELLERdbt += BanksAcc.Amount;
                        end else if BanksAcc.Amount < 0 then begin
                            // BanksAcc.CALCFIELDS(Amount);
                            TELLERcrd += BanksAcc.Amount * -1;
                        end;
                    until BanksAcc.Next = 0;
                end;
                //BankAccountLedgerEntry.
                PaymentsHeader.Reset;
                PaymentsHeader.SetFilter("Date Posted", DateFilter);
                PaymentsHeader.SetRange("Global Dimension 1 Code", DimensionValue.Code);
                //PaymentsHeader.SETFILTER("Global Dimension 1 Code",'hq');
                PaymentsHeader.SetRange(Posted, true);
                //PaymentsHeader.SETRANGE("Shortcut Dimension 2 Code",Section);
                if PaymentsHeader.FindSet then
                    repeat
                        if PaymentsHeader.Type = 'Equity Imprest' then begin
                            PaymentsHeader.CalcFields("Total Net Amount");
                            EquityImprestpay += PaymentsHeader."Total Net Amount";
                        end;
                        if PaymentsHeader.Type = 'Mpesa Imprest ' then begin
                            PaymentsHeader.CalcFields("Total Net Amount");
                            Mpesaimprestpay += PaymentsHeader."Total Net Amount";
                        end;
                        if PaymentsHeader.Type = 'Equity Float' then begin
                            PaymentsHeader.CalcFields("Total Net Amount");
                            EquityFloatDepositpay := PaymentsHeader."Total Net Amount";
                        end;
                        if PaymentsHeader.Type = 'Coop impresest' then begin
                            PaymentsHeader.CalcFields("Total Net Amount");
                            Coopimpresestpay += PaymentsHeader."Total Net Amount";
                        end;
                        if PaymentsHeader.Type = 'M-Lainsha Imprest' then begin//M-Lainsha Imprest
                            PaymentsHeader.CalcFields("Total Net Amount");
                            Mlainshaimprestpay += PaymentsHeader."Total Net Amount";
                        end;
                        if PaymentsHeader.Type = 'Deposit-Coop Float' then begin
                            PaymentsHeader.CalcFields("Total Net Amount");
                            DepositCoopFloatpay += PaymentsHeader."Total Net Amount";
                        end;
                        if PaymentsHeader.Type = 'Equity Float' then begin
                            PaymentsHeader.CalcFields("Total Net Amount");
                            EquityFloatpay += PaymentsHeader."Total Net Amount";
                        end;
                        if PaymentsHeader.Type = 'M-pesa Float' then begin
                            PaymentsHeader.CalcFields("Total Net Amount");
                            Mpesafloat += PaymentsHeader."Total Net Amount";
                        end;
                        if PaymentsHeader.Type = 'Mobile Banking' then begin
                            PaymentsHeader.CalcFields("Total Net Amount");
                            Mobilebanking += PaymentsHeader."Total Net Amount";
                        end;
                        if PaymentsHeader.Type = 'Water bill' then begin
                            PaymentsHeader.CalcFields("Total Net Amount");
                            Waterbillpay := PaymentsHeader."Total Net Amount";
                        end;
                        if PaymentsHeader.Type = 'electricity bill' then begin
                            PaymentsHeader.CalcFields("Total Net Amount");
                            electricitybillpay += PaymentsHeader."Total Net Amount";
                        end;
                        if PaymentsHeader.Type = 'Paddy Transporter' then begin
                            PaymentsHeader.CalcFields("Total Net Amount");
                            PaddyTransporterpay += PaymentsHeader."Total Net Amount";
                        end;
                        if PaymentsHeader.Type = 'Wimax/Airtime & Postage' then begin
                            PaymentsHeader.CalcFields("Total Net Amount");
                            wimaxpay += PaymentsHeader."Total Net Amount";
                        end;
                        if PaymentsHeader.Type = 'Directors Expenses' then begin
                            PaymentsHeader.CalcFields("Total Net Amount");
                            Directorsexpensespay += PaymentsHeader."Total Net Amount";
                        end;
                        if PaymentsHeader.Type = 'Staff Expenses' then begin
                            PaymentsHeader.CalcFields("Total Net Amount");
                            staffexpensespay += PaymentsHeader."Total Net Amount";
                        end;
                        if PaymentsHeader.Type = 'General Expenses' then begin
                            PaymentsHeader.CalcFields("Total Net Amount");
                            GeneralEXPENSESpay += PaymentsHeader."Total Net Amount";
                        end;
                        if PaymentsHeader.Type = 'Petty cash imprest' then begin
                            PaymentsHeader.CalcFields("Total Net Amount");
                            Pettycashimprest += PaymentsHeader."Total Net Amount";
                        end;
                        if PaymentsHeader.Type = 'Banked Cheque' then begin
                            PaymentsHeader.CalcFields("Total Net Amount");
                            Bankedchequepay += PaymentsHeader."Total Net Amount";
                        end;
                        PaymentsHeader.CalcFields("Total Net Amount");
                        //PaymentAmounts[18]:=PaymentsHeader."Total Net Amount";
                        if PaymentsHeader.Type = 'Marketing/Public Relation' then begin
                            PaymentsHeader.CalcFields("Total Net Amount");
                            MarketingPublicrelationpay += PaymentsHeader."Total Net Amount";
                        end;
                        if PaymentsHeader.Type = 'ATM Float' then begin
                            PaymentsHeader.CalcFields("Total Net Amount");
                            ATMFloatpay += PaymentsHeader."Total Net Amount";
                        end;
                        if PaymentsHeader.Type = 'Repairs & Maintenance' then begin
                            PaymentsHeader.CalcFields("Total Net Amount");
                            Repairsmainteinancepay += PaymentsHeader."Total Net Amount";
                        end;
                        if PaymentsHeader.Type = 'Income/Withholding Tax' then begin
                            PaymentsHeader.CalcFields("Total Net Amount");
                            Incomewitholdingtaxpay += PaymentsHeader."Total Net Amount";
                        end;
                        if PaymentsHeader.Type = 'Contigency' then begin
                            PaymentsHeader.CalcFields("Total Net Amount");
                            Contigencypay += PaymentsHeader."Total Net Amount";
                        end;
                        if (PaymentsHeader.Type = 'ATM Float') or
                          (PaymentsHeader.Type = 'Marketing/Public Relation') or
                          (PaymentsHeader.Type = 'Banked Cheque') or
                          (PaymentsHeader.Type = 'Petty cash imprest') or
                          (PaymentsHeader.Type = 'Equity Imprest') or
                          (PaymentsHeader.Type = 'General Expenses') or
                          (PaymentsHeader.Type = 'Staff Expenses') or
                          (PaymentsHeader.Type = 'Directors Expenses') or
                          (PaymentsHeader.Type = 'Wimax/Airtime & Postage') or
                          (PaymentsHeader.Type = 'Paddy Transporter') or
                          (PaymentsHeader.Type = 'Electricity Bill') or
                          (PaymentsHeader.Type = 'Water Bill') or
                          (PaymentsHeader.Type = 'Mobile Banking') or
                          (PaymentsHeader.Type = 'M-pesa Float') or
                          (PaymentsHeader.Type = 'Equity Float') or
                          (PaymentsHeader.Type = 'Deposit-Coop Float') or
                          (PaymentsHeader.Type = 'M-Lainsha Imprest') or
                          (PaymentsHeader.Type = 'M-pesa Imprest ') or
                          (PaymentsHeader.Type = 'Coop Imprest') or
                          (PaymentsHeader.Type = 'Income/Withholding Tax') or
                          (PaymentsHeader.Type = 'Repairs & Maintenance') or
                          (PaymentsHeader.Type = 'Equity Float Deposit') or
                          (PaymentsHeader.Type = 'Contigency') then begin
                            totpay += PaymentsHeader."Total Net Amount";
                        end;
                    until PaymentsHeader.Next = 0;
                ReceiptsHeader.Reset;
                ReceiptsHeader.SetRange("Date Posted", PDate/*PaymentsHeader."Date Posted"*/);
                ReceiptsHeader.SetRange("Shortcut Dimension 2 Code", DimensionValue.Code);
                ReceiptsHeader.SetRange(Posted, true);
                //ReceiptsHeader.SETRANGE("Shortcut Dimension 2 Code",DimensionValue.Code);
                ReceiptsHeader.SetFilter("Amount Recieved", '>0');
                if ReceiptsHeader.FindSet then
                    repeat
                        case ReceiptsHeader.Type of
                            'Equity Refund':
                                Equityimprestrec += ReceiptsHeader."Amount Recieved";
                            'M-Lainisha Refund':
                                Mlainshaimprestrec += ReceiptsHeader."Amount Recieved";
                            'M-Pesa Refund':
                                Mpesaimprestrec += ReceiptsHeader."Amount Recieved";
                            'Rent Payment':
                                RentPaymentrec += ReceiptsHeader."Amount Recieved";
                            'Sales of airtime':
                                salesofairtimerec += ReceiptsHeader."Amount Recieved";
                            'Sales of Photocopy':
                                salesofphotocopyrec += ReceiptsHeader."Amount Recieved";
                            'Field cash collection':
                                Fieldcashcollectionrec += ReceiptsHeader."Amount Recieved";
                            'General receipts':
                                Generalreceiptsrec += ReceiptsHeader."Amount Recieved";
                            'Co-op Refund':
                                Coopimprestrec += ReceiptsHeader."Amount Recieved";
                            'Items disposal':
                                Itemsdisposalrec += ReceiptsHeader."Amount Recieved";
                            'Marketing/Public Relation':
                                MarketingPublicrelationrec += ReceiptsHeader."Amount Recieved";//Marketing/Public Relation
                            'Contigency Refund':
                                Contigencyrec += ReceiptsHeader."Amount Recieved";

                        end;
                        if (ReceiptsHeader.Type = 'Equity Refund') or
                             (ReceiptsHeader.Type = 'M-Lainisha Refund') or
                             (ReceiptsHeader.Type = 'M-pesa Refund') or
                             (ReceiptsHeader.Type = 'Rent Payment') or
                             (ReceiptsHeader.Type = 'Sales of airtime') or
                             (ReceiptsHeader.Type = 'Sales of Photocopy') or
                             (ReceiptsHeader.Type = 'Field cash collection') or
                             (ReceiptsHeader.Type = 'General receipts') or
                             (ReceiptsHeader.Type = 'Co-op Refund') or
                             (ReceiptsHeader.Type = 'Items disposal') or
                             (ReceiptsHeader.Type = 'Marketing/Public Relation') or

                             (ReceiptsHeader.Type = 'Contigency Refund') then begin
                            totrec += ReceiptsHeader."Amount Recieved";
                        end;

                    //totrec+=ReceiptsHeader."Amount Recieved";
                    until ReceiptsHeader.Next = 0;

                CashierTransactions.Reset;
                CashierTransactions.SetRange(Posted, true);
                CashierTransactions.SetRange("Global Dimension 1 Code", DimensionValue.Code);
                CashierTransactions.SetRange("Date Posted", PDate);
                if CashierTransactions.Find('-') then
                    repeat




                        case CashierTransactions.Type of
                            // CashierTransactions.Type::"Cash Deposit":
                            //     begin


                            //         SavingsLedgerEntry.Reset;
                            //         SavingsLedgerEntry.SetRange("Document No.", CashierTransactions.No);
                            //         SavingsLedgerEntry.SetRange(Reversed, false);
                            //         if SavingsLedgerEntry.Find('-') then
                            //             if CashierTransactions."Transaction Type" = 'BD' then begin
                            //                 bddeposits += CashierTransactions.Amount;
                            //             end else
                            //                 if (CashierTransactions."Transaction Type" = 'CD') or
                            //                    (CashierTransactions."Transaction Type" = 'GCD') or
                            //                    (CashierTransactions."Transaction Type" = 'BCD') or
                            //                    (CashierTransactions."Transaction Type" = 'CDBUS') or
                            //                    (CashierTransactions."Transaction Type" = 'CDJD') or
                            //                    (CashierTransactions."Transaction Type" = 'MCD') or

                            //                    //       CDBUS
                            //                    // CDJD
                            //                    // GCD-TUNAONGEZA WAPI HII? IKO
                            //                    // MCD
                            //                    // SCGP
                            //                    // SDGP
                            //                    (CashierTransactions."Transaction Type" = 'ACD') then begin
                            //                     MemDepoAmt += CashierTransactions.Amount;
                            //                 end else if (CashierTransactions."Transaction Type" = 'SD') or
                            //                   (CashierTransactions."Transaction Type" = 'SCGP') or
                            //                   (CashierTransactions."Transaction Type" = 'SDGP') or
                            //                  (CashierTransactions."Transaction Type" = 'SC') //mmmm
                            //                 then
                            //                         UnWithDepoAmt += CashierTransactions.Amount;

                            //     end;

                            CashierTransactions.Type::"Cash Deposit":
                                begin
                                    if (CashierTransactions."Transaction Type" = 'SD') or
                                    (CashierTransactions."Transaction Type" = 'SC') //mmmm
                                    then
                                        CashierTransactions.CalcFields(Amount);
                                    //TreaAmounts[2]+= CashierTransactions.Amount;
                                end;
                            CashierTransactions.Type::"Credit Receipt":
                                CreditRec += CashierTransactions.Amount;
                            CashierTransactions.Type::"Cheque Deposit":
                                ChequeDep += CashierTransactions.Amount;

                            CashierTransactions.Type::"Cash Withdrawal":
                                begin
                                    if (CashierTransactions."Transaction Type" = 'CW') or
                                       (CashierTransactions."Transaction Type" = 'BCW') or
                                       (CashierTransactions."Transaction Type" = 'GCW')
                                       or
                                       (CashierTransactions."Transaction Type" = 'BW')

                                       or
                                       (CashierTransactions."Transaction Type" = 'CWG')
                                       or
                                       (CashierTransactions."Transaction Type" = 'MCW')
                                        or
                                       (CashierTransactions."Transaction Type" = 'ACW')
                                       or
                                       (CashierTransactions."Transaction Type" = 'CWITHJD')
                                       or
                                       (CashierTransactions."Transaction Type" = 'CWITHBUS')
                                       then
                                        CashWith += CashierTransactions.Amount;
                                end;
                            CashierTransactions.Type::Other:
                                loanfee += CashierTransactions.Amount;
                        end;
                    until CashierTransactions.Next = 0;
                //END;


                AgentTrans.Reset;
                AgentTrans.SetRange("Transaction Date", PDate);
                AgentTrans.SetRange(Posted, true);
                AgentTrans.SetFilter("Agent Code", '%1|%2|%3|%4|%5|%6|%7', 'LN0002', 'LN0003', 'LN0004', 'LN0007', 'LN0009', 'LN0011', 'LN0012');
                if AgentTrans.FindSet then begin
                    repeat

                        FieldCashCollAmt += AgentTrans.Amount;

                    until AgentTrans.Next = 0;
                end;

            end;

            trigger OnPreDataItem()
            begin
                //BanksAcc.SETRANGE("Posting Date",PDate);
                branhname := DimensionValue.Code;
                //now
                FieldCashCollAmt := 0;
                UnWithDepoAmt := 0;
                SaccoSharesAmt := 0;
                LoanRepAmt := 0;
                LoanRecAmt := 0;
                LoanAppAmt := 0;
                BankCheckAmt := 0;
                PettyCashAmt := 0;
                MSavWithAmt := 0;
                MpesaFloatAmt := 0;
                MBankingFloaAmt := 0;
                DownPayAmt := 0;
                ChequeDep := 0;
                CreditRec := 0;
                CashWith := 0;
                Mpesafloat := 0;
                Pettycashimprest := 0;
                Mobilebanking := 0;
                bddeposits := 0;



                MFloatDbt := 0;
                MFloatCrd := 0;
                EquityFloatDbt := 0;
                EquityFloatCrd := 0;
                CoopFLoatDbt := 0;
                CoopFLoatCrd := 0;
                UniTrustFLoatDbt := 0;
                UniTrustFLoatCrd := 0;

                CopCurrDbt := 0;
                KCBCurrDbt := 0;
                EquityCurrDbt := 0;
                CopCurrCrd := 0;
                KCBCurrCrd := 0;
                EquityCurrCrd := 0;

                MImprestDbt := 0;
                MImprestCrd := 0;
                EquityImprestDbt := 0;
                EquityImprestCrd := 0;
                CoopImprestDbt := 0;
                CoopImprestCrd := 0;
                PettyImprestDbt := 0;
                PettyImprestCrd := 0;

                CloBalEqty := 0;
                CloBalCoop := 0;
                CloBalKcb := 0;
                CloBalMpFloat := 0;
                CloBalEqtyFloat := 0;
                CloBalKcbFloat := 0;
                CloBalCoopFloat := 0;
                ClosBalUniTrustFLoat := 0;

                CloBalEqtyImpre := 0;
                CloBalCoopImpre := 0;
                CloBalPettyImpre := 0;
                ClosBalMImprest := 0;

                OpenBalEqty := 0;
                OpenBalCoop := 0;
                OpenBalKcb := 0;
                OpenBalMpFloat := 0;
                OpenBalEqtyFloat := 0;
                OpenBalKcbFloat := 0;
                OpenBalCoopFloat := 0;
                OpenBalUniTrustFLoat := 0;
                openTREASURY := 0;

                OpenBalEqtyImpre := 0;
                OpenBalCoopImpre := 0;
                OpenBalPettyImpre := 0;
                OpenBalMImprest := 0;
                openTELLER := 0;
                openATMSETTLE := 0;
                openPAYBILLWD := 0;
                openPAYBILL := 0;
                OpenBalUniTrustFLoat := 0;

                Equityimprestrec := 0;

            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(PDate; PDate)
                {
                    ApplicationArea = All;
                    Caption = 'Posting Date';
                }
                field("Branch "; DimensionValue.Code)
                {
                    ApplicationArea = All;
                    TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2),
                                                                  "Dimension Value Type" = const(Standard));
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

    trigger OnInitReport()
    begin
        //closATMSETTLE
    end;

    var
        branhname: Code[50];
        RECIEVEFROMB: Decimal;
        BRANHTREASURYNEG: Decimal;
        BRANHTREASURY: Decimal;
        CompanyInfo: Record "Company Information";
        PDate: Date;
        GD2: Code[20];
        GD2Name: Text;
        ClosingBanks: Record "Bank Account";
        OpeningBanks: Record "Bank Account";
        Sno: Integer;
        BankAccountLedgerEntry: Record "Bank Account Ledger Entry";
        UnitTrust: Record "G/L Account";
        AgentTrans: Record "Agent Transactions Two";
        AgentApp: Record "Agent Applications Two";
        CashierTransactions: Record "Cashier Transactions";
        MemDepoAmt: Decimal;
        FieldCashCollAmt: Decimal;
        UnWithDepoAmt: Decimal;
        SaccoSharesAmt: Decimal;
        LoanRepAmt: Decimal;
        LoanRecAmt: Decimal;
        LoanAppAmt: Decimal;
        DateFilter: Text;
        "*****************************************Receipts*************************************************": Integer;
        BankCheckAmt: Decimal;
        PettyCashAmt: Decimal;
        MSavWithAmt: Decimal;
        MpesaFloatAmt: Decimal;
        MBankingFloaAmt: Decimal;
        DownPayAmt: Decimal;
        ChequeDep: Decimal;
        CreditRec: Decimal;
        CashWith: Decimal;
        "*******************************************banks*********************************************": Integer;
        CopCurrDbt: Decimal;
        KCBCurrDbt: Decimal;
        EquityCurrDbt: Decimal;
        CopCurrCrd: Decimal;
        KCBCurrCrd: Decimal;
        EquityCurrCrd: Decimal;
        "*******************************************Floats*********************************************": Integer;
        MFloatDbt: Decimal;
        MFloatCrd: Decimal;
        EquityFloatDbt: Decimal;
        EquityFloatCrd: Decimal;
        CoopFLoatDbt: Decimal;
        CoopFLoatCrd: Decimal;
        UniTrustFLoatDbt: Decimal;
        UniTrustFLoatCrd: Decimal;
        "*******************************************Imprest*********************************************": Integer;
        MImprestDbt: Decimal;
        MImprestCrd: Decimal;
        EquityImprestDbt: Decimal;
        EquityImprestCrd: Decimal;
        CoopImprestDbt: Decimal;
        CoopImprestCrd: Decimal;
        PettyImprestDbt: Decimal;
        PettyImprestCrd: Decimal;
        "***************************************Closing Bal*************************************************": Integer;
        CloBalEqty: Decimal;
        CloBalCoop: Decimal;
        CloBalKcb: Decimal;
        CloBalEqtyFloat: Decimal;
        CloBalMpFloat: Decimal;
        CloBalCoopFloat: Decimal;
        CloBalKcbFloat: Decimal;
        ClosBalUniTrustFLoat: Decimal;
        CloBalEqtyImpre: Decimal;
        CloBalCoopImpre: Decimal;
        CloBalPettyImpre: Decimal;
        ClosBalPaybillwithdrawal: Decimal;
        ClosBalPaybillwdepo: Decimal;
        OpenBalPaybillwdepo: Decimal;
        ClosBalMImprest: Decimal;
        "****************************************Opening Bal**************************************************": Integer;
        OpenBalEqty: Decimal;
        OpenBalCoop: Decimal;
        OpenBalKcb: Decimal;
        OpenBalMpFloat: Decimal;
        OpenBalEqtyFloat: Decimal;
        OpenBalKcbFloat: Decimal;
        OpenBalPaybillwithdrawal: Decimal;
        OpenBalCoopFloat: Decimal;
        OpenBalUniTrustFLoat: Decimal;
        OpenBalEqtyImpre: Decimal;
        OpenBalCoopImpre: Decimal;
        OpenBalPettyImpre: Decimal;
        OpenBalMImprest: Decimal;
        OpenDateFilter: Text;
        openTREASURY: Decimal;
        PaymentsHeader: Record "Payments Header";
        Pettycashimprest: Decimal;
        Mpesafloat: Decimal;
        Mobilebanking: Decimal;
        ReceiptsHeader: Record "Receipts Header";
        Equityimprestrec: Decimal;
        Mlainshaimprestrec: Decimal;
        Mpesaimprestrec: Decimal;
        RentPaymentrec: Decimal;
        salesofairtimerec: Decimal;
        salesofphotocopyrec: Decimal;
        Fieldcashcollectionrec: Decimal;
        Generalreceiptsrec: Decimal;
        Coopimprestrec: Decimal;
        Itemsdisposalrec: Decimal;
        MarketingPublicrelationrec: Decimal;
        Contigencyrec: Decimal;
        EquityImprestpay: Decimal;
        Mpesaimprestpay: Decimal;
        EquityFloatDepositpay: Decimal;
        Coopimpresestpay: Decimal;
        Mlainshaimprestpay: Decimal;
        DepositCoopFloatpay: Decimal;
        EquityFloatpay: Decimal;
        Waterbillpay: Decimal;
        electricitybillpay: Decimal;
        PaddyTransporterpay: Decimal;
        wimaxpay: Decimal;
        Directorsexpensespay: Decimal;
        staffexpensespay: Decimal;
        GeneralEXPENSESpay: Decimal;
        Bankedchequepay: Decimal;
        MarketingPublicrelationpay: Decimal;
        Repairsmainteinancepay: Decimal;
        Incomewitholdingtaxpay: Decimal;
        ATMFloatpay: Decimal;
        Contigencypay: Decimal;
        totrec: Decimal;
        totpay: Decimal;
        DimensionValue: Record "Dimension Value";
        loanfee: Decimal;
        openPAYBILL: Decimal;
        closPAYBILL: Decimal;
        PAYBILLDbt: Decimal;
        PAYBILLcrd: Decimal;
        openPAYBILLWD: Decimal;
        closPAYBILLWD: Decimal;
        PAYBILLWDdbt: Decimal;
        PAYBILLWDcrd: Decimal;
        openATMSETTLE: Decimal;
        closATMSETTLEe: Decimal;
        ATMSETTLEdbt: Decimal;
        ATMSETTLEcrd: Decimal;
        openTELLER: Decimal;
        closTELLER: Decimal;
        TELLERdbt: Decimal;
        TELLERcrd: Decimal;
        Paybillwithdrawal: Record "G/L Account";
        PaybillwithdrawalDbt: Decimal;
        Paybillwithdrawalcrd: Decimal;
        PaybillwdepoDbt: Decimal;
        PaybillwdepoCrd: Decimal;
        openmobile: Decimal;
        closmobile: Decimal;
        mobiledbt: Decimal;
        mobilecrd: Decimal;
        opencoop: Decimal;
        closcoop: Decimal;
        coopdbt: Decimal;
        coopcrd: Decimal;
        tryyy: Decimal;
        TreasuryCashierTransactions: Record "Treasury Cashier Transactions";
        intertelle: Decimal;
        SavingsLedgerEntry: Record "Savings Ledger Entry";
        BankAccountBRA: Record "Bank Account";
        BankAccountleger: Record "Bank Account Ledger Entry";
        bddeposits: Decimal;
}
