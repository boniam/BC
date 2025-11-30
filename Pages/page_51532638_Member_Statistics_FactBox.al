#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532638 "Member Statistics FactBox"
{
    PageType = CardPart;
    SourceTable = Members;

    layout
    {
        area(content)
        {
            group("All Member Savings")
            {
                field("Non-Withdrawable"; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field(Withdrawable; Withdrawable)
                {
                    ApplicationArea = All;
                }
                //TODO field("Monthly Savings Due"; Rec.MonthlySavingsDue)
                // {
                //     ApplicationArea = All;
                // }
                // field("Share Capital"; Rec.MainShares)
                // {
                //     ApplicationArea = All;
                // }
            }
            group("All Member Loans")
            {
                Caption = 'All Member Loans';
                // field("Total Penalty"; Rec.AllPenalty)
                // {
                //     ApplicationArea = All;
                // }
                // field("Total Appraisal"; Rec.AllAppraisal)
                // {
                //     ApplicationArea = All;
                // }
                // field("Total Interest"; Rec.AllInterest)
                // {
                //     ApplicationArea = All;
                // }
                // field("Total Bills"; Rec.AllBills)
                // {
                //     ApplicationArea = All;
                // }
                // field("Total Loan Balance"; Rec.AllLoanBalance)
                // {
                //     ApplicationArea = All;
                // }
                field("Total Monthly Loan Due"; AllPenalty + AllAppraisal + AllInterest + AllBills)
                {
                    ApplicationArea = All;
                }
                field("Total Outstanding - All"; AllPenalty + AllAppraisal + AllInterest + AllLoanBalance)
                {
                    ApplicationArea = All;
                }
            }
            group("TOTAL MONTHLY DUES")
            {
                field("Total Monthly Due"; AllPenalty + AllAppraisal + AllInterest + AllBills + MonthlySavingsDue)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        AllAppraisal := 0;
        AllBills := 0;
        AllInterest := 0;
        AllLoanBalance := 0;
        AllPenalty := 0;

        Loans.Reset;
        Loans.SetRange("Member No.", Rec."No.");
        if Loans.FindFirst then begin
            repeat
                Loans.CalcFields("Outstanding Interest", "Outstanding Bills", "Outstanding Balance");
                if Loans."Outstanding Bills" < 0 then
                    Loans."Outstanding Bills" := 0;

                //AllAppraisal+=Loans."Outstanding Appraisal";
                AllBills += Loans."Outstanding Bills";
                AllInterest += Loans."Outstanding Interest";
                AllLoanBalance += Loans."Outstanding Balance";
            //AllPenalty+=Loans."Outstanding Penalty";

            until Loans.Next = 0;
        end;


        Withdrawable := 0;
        NonWithdrawable := 0;
        Term := 0;
        MonthlySavingsDue := 0;
        MainShares := 0;

        Savings.Reset;
        Savings.SetRange("Member No.", Rec."No.");
        Savings.SetFilter("Product Type", 'NWD');
        if Savings.FindFirst then begin
            repeat
                Savings.CalcFields("Balance (LCY)");
                NonWithdrawable += MobileBanking.GetAccountBalance(Savings."No.");//Savings."Balance (LCY)";
            until Savings.Next = 0;
        end;


        /*Savings.RESET;
        Savings.SETRANGE("Member No.","No.");
        Savings.SETFILTER("Product Category",'%1|%2|3',
        Savings."Product Category"::" ",Savings."Product Category"::"Junior Savings",Savings."Product Category"::" ",Savings."Product Category"::"Unallocated Fund");
        IF Savings.FINDFIRST THEN BEGIN
            REPEAT
                //Withdrawable+=(MobileBanking.GetAccountBalance(Savings."No."));
            UNTIL Savings.NEXT=0;
        END;
        */
        Savings.Reset;
        Savings.SetRange("Member No.", Rec."No.");
        Savings.SetFilter("Product Category", '<>%1&<>%2&<>3',
        Savings."product category"::" ", Savings."product category"::"Share Capital", Savings."product category"::" ", Savings."product category"::"Registration Fee");
        if Savings.FindFirst then begin
            repeat
            // MonthlySavingsDue += Savings.;
            until Savings.Next = 0;
        end;
        /*
        Savings.RESET;
        Savings.SETRANGE("Member No.","No.");
        Savings.SETFILTER("Product Category",'%1',Savings."Product Category"::"Fixed Deposit");
        IF Savings.FINDFIRST THEN BEGIN
            REPEAT
                //Term+=(PeriodicActivities.GetAccountBalance(Savings."No."));
            UNTIL Savings.NEXT=0;
        END;
        */
        Savings.Reset;
        Savings.SetRange("Member No.", Rec."No.");
        Savings.SetFilter("Product Category", '%1', Savings."product category"::"Share Capital");
        if Savings.FindFirst then begin
            repeat
                MainShares += (MobileBanking.GetAccountBalance(Savings."No."));
            until Savings.Next = 0;
        end;

    end;

    var
        Text000: label 'Overdue Amounts (LCY) as of %1';
        ProdType: Record "Product Factory";
        MinBalance: Decimal;
        PeriodicActivities: Codeunit "Periodic Activities";
        AvailBalance: Decimal;
        AllPenalty: Decimal;
        AllAppraisal: Decimal;
        AllInterest: Decimal;
        AllBills: Decimal;
        AllLoanBalance: Decimal;
        Loans: Record Loans;
        Savings: Record "Savings Accounts";
        Withdrawable: Decimal;
        NonWithdrawable: Decimal;
        Term: Decimal;
        MonthlySavingsDue: Decimal;
        MainShares: Decimal;
        MobileBanking: Codeunit MobileBanking;

    local procedure ShowDetails()
    begin
        Page.Run(Page::"Savings Account Card", Rec);
    end;
}

