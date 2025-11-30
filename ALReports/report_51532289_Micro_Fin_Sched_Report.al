#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532289 "Micro_Fin_Sched Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Micro_Fin_Sched Report.rdlc';

    dataset
    {
        dataitem(Micro_Fin_Schedule;Micro_Fin_Schedules)
        {
            column(ReportForNavId_1102755000; 1102755000)
            {
            }
            column(Account_No;Micro_Fin_Schedule."Account Number")
            {
            }
            column(Account_Name;Micro_Fin_Schedule."Account Name")
            {
            }
            column(Loan_No;Micro_Fin_Schedule."Loan No.")
            {
            }
            column(Expected_Principle;Micro_Fin_Schedule."Expected Principle Amount")
            {
            }
            column(Expected_Interest;Micro_Fin_Schedule."Expected Interest")
            {
            }
            column(Savings;Micro_Fin_Schedule.Savings)
            {
            }
            column(WithdrawableSavings_MicroFinSchedule;Micro_Fin_Schedule."Withdrawable Savings")
            {
            }
            column(Loan_Balance;ToustLoan)
            {
            }
            column(Group_Name;GrpName)
            {
            }
            column(Group_Code;Micro_Fin_Schedule."Group Code")
            {
            }
            column(Company_Name;CompanyInfo.Name)
            {
            }
            column(Company_Picture;CompanyInfo.Picture)
            {
            }
            column(FORMAT_TODAY_0_4_;Format(Today,0,4))
            {
            }
            column(CurrReport_PAGENO;CurrReport.PageNo)
            {
            }
            column(USERID;UserId)
            {
            }
            column(SharesCapital_MicroFinSchedule;Micro_Fin_Schedule."Shares Capital")
            {
            }
            column(DepositSavings_MicroFinSchedule;Micro_Fin_Schedule."Deposit Savings")
            {
            }
            column(RegistrationFee_MicroFinSchedule;Micro_Fin_Schedule."Registration Fee")
            {
            }
            column(GroupName_MicroFinSchedule;Micro_Fin_Schedule."Group Name")
            {
            }
            column(Amount_MicroFinSchedule;Micro_Fin_Schedule.Amount)
            {
            }
            column(DateBanked_MicroFinSchedule;Micro_Fin_Schedule."Date Banked")
            {
            }
            column(BranchAgent_MicroFinSchedule;Micro_Fin_Schedule."Branch/Agent")
            {
            }
            column(No_MicroFinSchedule;Micro_Fin_Schedule."No.")
            {
            }
            column(DocumentDate_MicroFinSchedule;Micro_Fin_Schedule."Document Date")
            {
            }

            trigger OnAfterGetRecord()
            begin


                // GroupMembers.RESET;
                // GroupMembers.SETRANGE(GroupMembers."Group Code","Group Code");
                // IF GroupMembers.FIND('-') THEN BEGIN
                //
                // GroupMembers.CALCFIELDS(GroupMembers."Balance (LCY)");
                // SAVINGS2:=GroupMembers."Balance (LCY)";
                //
                // END;
                //
                //
                // "Outstanding Loan" :=0;
                // ToustLoan :=0;
                //
                // vend.RESET;
                // vend.SETRANGE(vend."No.",Micro_Fin_Schedule."Account Number");
                // IF vend.FIND('-') THEN BEGIN
                //
                // IF vend.Blocked=vend.Blocked::All THEN BEGIN
                // CurrReport.SKIP;
                // END;
                //
                // vend.CALCFIELDS(vend."Balance (LCY)");
                // Saving:=vend."Balance (LCY)";
                // Tsavings:=Tsavings+Saving;
                // END;
                //
                //
                // LoanApplic.RESET;
                // LoanApplic.SETRANGE(LoanApplic."Client Code",Micro_Fin_Schedule."Account Number");
                // LoanApplic.SETRANGE(LoanApplic.Source,LoanApplic.Source::MICRO);
                // IF LoanApplic.FIND('-') THEN BEGIN
                // REPEAT
                // LoanApplic.CALCFIELDS(LoanApplic."Outstanding Balance",LoanApplic."Oustanding Interest");
                // IF LoanApplic."Outstanding Balance"<> 0 THEN BEGIN
                // "Outstanding Loan":=LoanApplic."Outstanding Balance";//+LoanApplic."Oustanding Interest";
                // ToustLoan:=ToustLoan+"Outstanding Loan";
                // END;
                // UNTIL LoanApplic.NEXT =0;
                // END;
                // Tsaving:=Tsaving+Saving;
                //
                //
                //
                 //Get group name
                 Grps.Reset;
                 if Grps.Get(Micro_Fin_Schedule."Group Code") then begin
                 GrpName:=Grps.Name;
                 end;
            end;

            trigger OnPreDataItem()
            begin
                 LastFieldNo := Micro_Fin_Schedule.FieldNo(Micro_Fin_Schedule."No.");

                 CompanyInfo.Get();
                 CompanyInfo.CalcFields(CompanyInfo.Picture);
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
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        "Outstanding Loan": Decimal;
        Saving: Decimal;
        LoanApplic: Record Loans;
        vend: Record "Savings Accounts";
        Tsaving: Decimal;
        ToustLoan: Decimal;
        Tsavings: Decimal;
        GrpName: Text[100];
        Grps: Record Members;
        Loans: Record Loans;
        Outbal: Decimal;
        OutInt: Decimal;
        MicroSubform: Record "Collateral Types Ratings";
        GroupMembers: Record Members;
        SAVINGS2: Decimal;
        CompanyInfo: Record "Company Information";
        Micro_Trans: Record "Loan Product Parameters";
}
