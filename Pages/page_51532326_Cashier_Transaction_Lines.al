#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532326 "Cashier Transaction Lines"
{
    PageType = List;
    SourceTable = "Cashier Transaction Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                }
                field("Account No"; Rec."Account No")
                {
                    ApplicationArea = All;
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                    ApplicationArea = All;
                }
                field("Loan No"; Rec."Loan No")
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }
                field("Member No"; Rec."Member No")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Transaction No"; Rec."Transaction No")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Product Type"; Rec."Product Type")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            action("Suggest Monthly Repayments")
            {
                ApplicationArea = All;
                Image = SuggestLines;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    /*//RunBal:=0;
                    Ctrans.RESET;
                    Ctrans.SETRANGE(Ctrans.No,"Transaction No");
                    IF Ctrans.FIND('-') THEN BEGIN
                    CtransLines.RESET;
                    CtransLines.SETRANGE("Member No",Ctrans."Member No.");
                    CtransLines.SETRANGE("Transaction No",Ctrans.No);
                    IF CtransLines.FIND('-') THEN
                      BEGIN
                        REPEAT
                          CtransLines.DELETE;
                          UNTIL CtransLines.NEXT=0;
                        END;
                    
                    RunBal:=Ctrans.Amount;
                    
                    Loans.RESET;
                    Loans.SETCURRENTKEY("Loans Category-SASRA","Recovery Priority");
                    Loans.SETASCENDING("Loans Category-SASRA",Descending);
                    Loans.SETRANGE(Loans."Member No.",Ctrans."Member No.");
                    IF Loans.FIND('-') THEN BEGIN
                    REPEAT
                    Loans.CALCFIELDS(Loans."Outstanding Balance",Loans."Outstanding Interest",Loans."Outstanding Bills");
                    
                    IF (Loans."Outstanding Balance") > 0 THEN BEGIN
                    
                    //Interest
                    
                    IF (Loans."Outstanding Interest") > 0 THEN BEGIN
                    CtransLines.INIT;
                    CtransLines."Member No":=Ctrans."Member No.";
                    CtransLines."Transaction No":=Ctrans.No;
                    CtransLines."Account No":=Loans."Loan Account";
                    CtransLines."Transaction Type":=CtransLines."Transaction Type"::"Interest Paid";
                    CtransLines."Loan No":=Loans."Loan No.";
                    IF Loans."Outstanding Interest" > 0 THEN BEGIN
                    CtransLines.Amount:=Loans."Outstanding Interest";
                      IF RunBal<CtransLines.Amount THEN
                      CtransLines.Amount:=RunBal;
                    END;
                    CtransLines.Amount:=ROUND(CtransLines.Amount,0.01,'>');
                    CtransLines.Type:=CtransLines.Type::Credit;
                    CtransLines."Product Type":=Loans."Loan Product Type";
                    IF CtransLines.Amount>0 THEN
                    CtransLines.INSERT;
                    RunBal:=RunBal-CtransLines.Amount;
                    END;
                    
                    //END OF Interest
                    
                    
                    CtransLines.INIT;
                    CtransLines."Member No":=Ctrans."Member No.";
                    CtransLines."Transaction No":=Ctrans.No;
                    CtransLines."Account No":=Loans."Loan Account";
                    CtransLines."Transaction Type":=CtransLines."Transaction Type"::Repayment;
                    CtransLines."Loan No":=Loans."Loan No.";
                    IF Loans."Outstanding Bills"<=0 THEN
                    CtransLines.Amount:=Loans.Repayment ELSE //Repayment;//"Outstanding Bills";
                      CtransLines.Amount:=Loans."Outstanding Bills";
                    
                    IF CtransLines.Amount<=0 THEN
                      CtransLines.Amount:=Loans."Outstanding Balance";
                    
                    
                    
                    IF RunBal<CtransLines.Amount THEN
                      CtransLines.Amount:=RunBal;
                    CtransLines.Amount:=ROUND(CtransLines.Amount,0.01,'>');
                    CtransLines.Type:=CtransLines.Type::Credit;
                    CtransLines."Product Type":=Loans."Loan Product Type";
                    IF CtransLines.Amount>0 THEN
                    CtransLines.INSERT;
                    RunBal:=RunBal-CtransLines.Amount;
                    
                    END;
                    
                    
                    UNTIL Loans.NEXT = 0;
                    END;
                    
                    
                    //Peleka Deposits
                    SavingsAccounts.SETRANGE("Member No.",Ctrans."Member No.");
                    SavingsAccounts.SETRANGE("Product Category",SavingsAccounts."Product Category"::"Deposit Contribution");
                    IF SavingsAccounts.FIND('-') THEN
                    BEGIN
                    CtransLines.INIT;
                    CtransLines."Member No":=Ctrans."Member No.";
                    CtransLines."Transaction No":=Ctrans.No;
                    CtransLines."Account No":=SavingsAccounts."No.";
                    CtransLines.Amount:=RunBal;
                    CtransLines."Transaction Type":=CtransLines."Transaction Type"::" ";
                    CtransLines.Type:=CtransLines.Type::Savings;
                    CtransLines."Product Type":=SavingsAccounts."Product Type";
                    IF CtransLines.Amount>0 THEN
                    CtransLines.INSERT;
                    END;
                    END;
                    */
                    //RunBal:=0;
                    Ctrans.Reset;
                    Ctrans.SetRange(Ctrans.No, Rec."Transaction No");
                    if Ctrans.Find('-') then begin
                        CtransLines.Reset;
                        CtransLines.SetRange("Member No", Ctrans."Member No.");
                        CtransLines.SetRange("Transaction No", Ctrans.No);
                        if CtransLines.Find('-') then begin
                            repeat
                                CtransLines.Delete;
                            until CtransLines.Next = 0;
                        end;

                        RunBal := Ctrans.Amount;

                        Loans.Reset;
                        Loans.SetCurrentkey("Loans Category-SASRA", "Recovery Priority", "Disbursement Date");
                        Loans.SetAscending("Loans Category-SASRA", Descending);
                        Loans.SetRange(Loans."Member No.", Ctrans."Member No.");
                        if Loans.Find('-') then begin
                            repeat
                                Loans.CalcFields(Loans."Outstanding Balance", Loans."Outstanding Interest", Loans."Outstanding Bills");

                                if (Loans."Outstanding Balance") > 0 then begin

                                    //Interest

                                    if (Loans."Outstanding Interest") > 0 then begin
                                        CtransLines.Init;
                                        CtransLines."Member No" := Ctrans."Member No.";
                                        CtransLines."Transaction No" := Ctrans.No;
                                        CtransLines."Account No" := Loans."Loan Account";
                                        CtransLines."Transaction Type" := CtransLines."transaction type"::"Interest Paid";
                                        CtransLines."Loan No" := Loans."Loan No.";
                                        if Loans."Outstanding Interest" > 0 then begin
                                            CtransLines.Amount := Loans."Outstanding Interest";
                                            if RunBal < CtransLines.Amount then
                                                CtransLines.Amount := RunBal;
                                        end;
                                        CtransLines.Amount := ROUND(CtransLines.Amount, 0.01, '>');
                                        CtransLines.Type := CtransLines.Type::Credit;
                                        CtransLines."Product Type" := Loans."Loan Product Type";
                                        //IF CtransLines.Amount>0 THEN
                                        CtransLines.Insert;
                                        RunBal := RunBal - CtransLines.Amount;
                                    end;

                                    //END OF Interest


                                    CtransLines.Init;
                                    CtransLines."Member No" := Ctrans."Member No.";
                                    CtransLines."Transaction No" := Ctrans.No;
                                    CtransLines."Account No" := Loans."Loan Account";
                                    CtransLines."Transaction Type" := CtransLines."transaction type"::Repayment;
                                    CtransLines."Loan No" := Loans."Loan No.";

                                    CtransLines.Amount := Loans."Outstanding Balance";//Repayment;//"Outstanding Bills";
                                    if Loans."Outstanding Balance" < CtransLines.Amount then
                                        CtransLines.Amount := Loans."Outstanding Balance";
                                    if RunBal < CtransLines.Amount then
                                        CtransLines.Amount := RunBal;
                                    CtransLines.Amount := ROUND(CtransLines.Amount, 0.01, '>');
                                    CtransLines.Type := CtransLines.Type::Credit;
                                    CtransLines."Product Type" := Loans."Loan Product Type";
                                    //IF CtransLines.Amount>0 THEN
                                    CtransLines.Insert;
                                    RunBal := RunBal - CtransLines.Amount;

                                end;


                            until Loans.Next = 0;
                        end;


                        //Peleka Deposits
                        SavingsAccounts.SetRange("Member No.", Ctrans."Member No.");
                        SavingsAccounts.SetRange("Product Category", SavingsAccounts."product category"::"Deposit Contribution");
                        if SavingsAccounts.Find('-') then begin
                            CtransLines.Init;
                            CtransLines."Member No" := Ctrans."Member No.";
                            CtransLines."Transaction No" := Ctrans.No;
                            CtransLines."Account No" := SavingsAccounts."No.";
                            CtransLines.Amount := RunBal;
                            CtransLines."Transaction Type" := CtransLines."transaction type"::" ";
                            CtransLines.Type := CtransLines.Type::Savings;
                            CtransLines."Product Type" := SavingsAccounts."Product Type";
                            if CtransLines.Amount > 0 then
                                CtransLines.Insert;
                        end;
                    end;

                end;
            }
        }
    }

    trigger OnOpenPage()
    begin

        //**Prevent modification of approved entries
        Ctrans.Reset;
        Ctrans.SetRange(Ctrans.No, Rec."Transaction No");
        if Ctrans.Find('-') then begin
            if Ctrans.Posted then
                CurrPage.Editable := false
            else
                CurrPage.Editable := true;
        end;
    end;

    var
        Ctrans: Record "Cashier Transactions";
        Loans: Record Loans;
        CtransLines: Record "Cashier Transaction Lines";
        RunBal: Decimal;
        "Descending": Boolean;
        SavingsAccounts: Record "Savings Accounts";
}

