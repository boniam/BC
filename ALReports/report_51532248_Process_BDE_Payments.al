#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532248 "Process BDE Payments"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem("BDE Management Header"; "BDE Management Header")
        {
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                GeneralSetUp.Get;

                BDEManagement.Reset;
                BDEManagement.SetRange("Processing Date", EndDate);
                BDEManagement.SetRange("BDE No.", "BDE Management Header"."Employee No");
                if BDEManagement.Find('-') then
                    BDEManagement.DeleteAll;

                //*******New Loans
                BDEManagementLines.Reset;
                BDEManagementLines.SetRange("Header No", "BDE Management Header"."No.");
                //BDEManagementLines.SETRANGE("Product Type",Loans."Loan Product Type");
                if BDEManagementLines.Find('-') then begin
                    repeat
                        TotalAmount := 0;
                        Loans.Reset;
                        Loans.SetRange("Loan BDE", "BDE Management Header"."Employee No");
                        Loans.SetRange("Loan Product Type", BDEManagementLines."Product Type");
                        Loans.SetRange("Disbursement Date", StartDate, EndDate);
                        Loans.SetRange("Loan BDE Paid", false);
                        if Loans.Find('-') then begin
                            repeat

                                TotalAmount := TotalAmount + LoansProcess.ComputeCharges(Loans."Approved Amount", Loans."Loan Product Type", Loans."Loan No.", 0);
                            until Loans.Next = 0;
                            LoansCount := Loans.Count;
                        end;


                        BDEManagement.Reset;
                        if BDEManagement.Find('+') then
                            EntryNo := BDEManagement."Entry No" + 1;
                        if TotalAmount <> 0 then begin
                            if BDEManagementLines."Individual Target" > TotalAmount then
                                GenerateBuffer(BDEManagement, EntryNo, Loans."Loan No.", 1, (GeneralSetUp."BDE Loan Comission" / 100) * TotalAmount, LoansCount, EndDate, "BDE Management Header"."Employee No", BDEManagementLines."Product Type")
                            else begin
                                AboveTarget := TotalAmount - BDEManagementLines."Individual Target";
                                ComissionLoans := AboveTarget * (GeneralSetUp."BDE Loan Above Target" / 100);
                                GenerateBuffer(BDEManagement, EntryNo, Loans."Loan No.", 1, ((GeneralSetUp."BDE Loan Comission" / 100) * TotalAmount) + ComissionLoans, LoansCount, EndDate, "BDE Management Header"."Employee No", BDEManagementLines."Product Type")
                            end;
                        end;
                    // END;

                    until BDEManagementLines.Next = 0;
                end;

                ///********New Members
                SavingsAccounts.Reset;
                SavingsAccounts.SetRange("Recruited By", "BDE Management Header"."Employee No");
                SavingsAccounts.SetRange("Loan Disbursement Account", true);
                SavingsAccounts.SetRange("Registration Date", StartDate, EndDate);
                if SavingsAccounts.Find('-') then begin
                    MembersCount := SavingsAccounts.Count;


                    BDEManagement.Reset;
                    if BDEManagement.Find('-') then
                        EntryNo := BDEManagement."Entry No" + 1
                    else
                        EntryNo := 1;

                    GenerateBuffer(BDEManagement, EntryNo, SavingsAccounts."No.", 2, GeneralSetUp."BDE New Member Comission" * MembersCount, MembersCount, EndDate, "BDE Management Header"."Employee No", SavingsAccounts."Product Type");

                end;

                //*********New ATM Applications
                ATMApplications.Reset;
                ATMApplications.SetRange("Sales Agent", "BDE Management Header"."Employee No");
                ATMApplications.SetRange("Application Date", StartDate, EndDate);
                ATMApplications.SetRange(Status, ATMApplications.Status::Approved);
                if ATMApplications.Find('-') then begin
                    ATMNumbers := ATMApplications.Count;



                    BDEManagement.Reset;
                    if BDEManagement.Find('+') then
                        EntryNo := BDEManagement."Entry No" + 1
                    else
                        EntryNo := 1;
                    if SavingsAccounts.Get(ATMApplications."Account No") then
                        GenerateBuffer(BDEManagement, EntryNo, SavingsAccounts."No.", 2, GeneralSetUp."BDE ATM Comission" * MembersCount, MembersCount, EndDate, "BDE Management Header"."Employee No", SavingsAccounts."Product Type");
                end;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(StartDate; StartDate)
                {
                    ApplicationArea = All;
                    Caption = 'Start Date';
                }
                field(EndDate; EndDate)
                {
                    ApplicationArea = All;
                    Caption = 'End Date';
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

    trigger OnPreReport()
    begin
        if (StartDate = 0D) or (EndDate = 0D) then Error(Err001);
    end;

    var
        Loans: Record Loans;
        SavingsAccounts: Record "Savings Accounts";
        LoansProcess: Codeunit "Loans Process";
        TotalAmount: Decimal;
        StartDate: Date;
        EndDate: Date;
        Err001: label 'Please specify the period';
        MembersCount: Integer;
        ATMApplications: Record "ATM Applications";
        ATMNumbers: Integer;
        BDEManagement: Record "BDE Management Buffer";
        GeneralSetUp: Record "General Set-Up";
        EntryNo: Integer;
        BDEManagementLines: Record "BDE Management Lines";
        AboveTarget: Decimal;
        ComissionLoans: Decimal;
        LoansCount: Integer;

    local procedure GenerateBuffer(BDEManagementBuffer: Record "BDE Management Buffer"; EntryNo: Integer; AccountNo: Code[20]; BDEType: Option " ",Credit,Savings,ATM; SoldAmount: Decimal; NoSold: Decimal; BDEDate: Date; BDENo: Code[20]; ProductTypeCode: Code[20])
    begin
        begin
            BDEManagementBuffer.Init;
            BDEManagementBuffer."Entry No" := EntryNo;
            BDEManagementBuffer."Account No" := AccountNo;
            BDEManagementBuffer.Type := BDEType;
            BDEManagementBuffer.Amount := SoldAmount;
            BDEManagementBuffer."No Sold" := NoSold;
            BDEManagementBuffer."Processing Date" := BDEDate;
            BDEManagementBuffer."BDE No." := BDENo;
            BDEManagementBuffer."Product Type" := ProductTypeCode;
            BDEManagementBuffer.Insert;
        end;
    end;
}
