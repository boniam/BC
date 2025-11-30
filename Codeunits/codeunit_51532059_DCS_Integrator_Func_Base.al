#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532059 "DCS Integrator Func Base"
{

    trigger OnRun()
    begin

        Accno := '+254721136184';
        //Accno:='6864007663';
        //Product:='ICASH';
        Product := 'INSTANT';
        //paramcode:='';
        //SourceNo:='';
        Message(Format(getCreditScore(Accno, Product)));
        //MESSAGE(FORMAT(CreditManager.setParameterScore(Accno,Product,FALSE,SourceNo)));
    end;

    var
        Accno: Code[20];
        Product: Code[20];
        CreditManager: Codeunit "DCS Management";
        VBManager: Codeunit "VB Management";
        SourceNo: Code[20];


    procedure getCreditScore(PhoneNo: Code[20]; ProductCode: Code[20]) QualifyingAmt: Decimal
    var
        paramcode: Code[20];
        SourceNo: Code[20];
    begin
        paramcode := '';
        SourceNo := '';
        QualifyingAmt := CreditManager.setParameterScore(setClientAccount(PhoneNo), ProductCode, false, SourceNo, 0);
    end;


    procedure PostLoan(LoanNo: Code[20])
    var
        LoanRec: Record Loans;
    begin
        if LoanRec.Get(LoanNo) then
            if LoanRec.Status <> LoanRec.Status::Approved then
                if VBManager.PostLoan(LoanRec) then begin
                    LoanRec.Posted := true;
                    LoanRec.Status := LoanRec.Status::Approved;
                    LoanRec.Modify;
                end;
    end;


    procedure PostLoanRepayment(ReceiptNo: Code[20])
    var
        ReceiptRec: Record "Receipts Header";
        ReceiptLn: Record "Receipt Line";
    begin
        /*IF ReceiptRec.GET(ReceiptNo) THEN
        IF ReceiptRec.Posted=FALSE THEN
        IF VBManager.PostRepayment(ReceiptRec) THEN BEGIN
          ReceiptRec."Date Posted":=TODAY;
          ReceiptRec.Posted:=TRUE;
          ReceiptRec.MODIFY;
        
          ReceiptLn.RESET;
          ReceiptLn.SETRANGE(No,ReceiptRec."No.");
          ReceiptLn.SETRANGE(Posted,FALSE);
          IF ReceiptLn.FIND('-') THEN
          REPEAT
            ReceiptLn.Posted:=TRUE;
            ReceiptLn.MODIFY;
        
          UNTIL ReceiptLn.NEXT=0;
        
        END;*/

    end;


    procedure GenerateReceipt(MemberNo: Code[20]; Product: Code[20]; Amount: Decimal; RepaymentOption: Code[20]) ReceiptNo: Code[20]
    var
        ReceiptHead: Record "Receipts Header";
        ReceiptLn: Record "Receipt Line";
        RSchedule: Record "Loan Repayment Schedule";
        LoanRec: Record Loans;
        RepayMethod: Record "VB Payment Option";
        InterestAmount: Decimal;
        PrincipalAmount: Decimal;
        NoSeriesMgt: Codeunit NoSeriesManagement;
        NextNo: Code[20];
        CashOfficeSetup: Record "Cash Office User Template";
    begin
        /*RepayMethod.GET(RepaymentOption);
        LoanRec.RESET;
        LoanRec.SETRANGE("Loan Product Type",Product);
        LoanRec.SETRANGE("Client Code",MemberNo);
        //LoanRec.SETRANGE("Loan Status",LoanRec."Loan Status"::Issued);
        LoanRec.SETRANGE(Posted,TRUE);
        IF LoanRec.FINDFIRST THEN BEGIN
          //get next No
          CashOfficeSetup.GET;
          NextNo:=NoSeriesMgt.GetNextNo(CashOfficeSetup."Cash Receipt Nos",0D,TRUE);
        
          //create Header
          ReceiptHead.INIT;
          ReceiptHead."No.":=NextNo;
          ReceiptHead.Date:=TODAY;
          ReceiptHead."Received From":=LoanRec."Client Name";
          ReceiptHead."Bank Code":='CURRENTACC';
          ReceiptHead."Amount Recieved":=Amount;
          ReceiptHead.INSERT;
        
          //Create Interest Line
          ReceiptLn.INIT;
          ReceiptLn.No:=NextNo;
          ReceiptLn."Line No.":=10000;
          ReceiptLn.Type:='Member';
          ReceiptLn."Account Type":=ReceiptLn."Account Type"::"6";
          ReceiptLn."Account No.":=MemberNo;
          ReceiptLn."Transaction Type":=ReceiptLn."Transaction Type"::"6";
          ReceiptLn."Loan No.":=LoanRec."Loan  No.";
          //generate Interest Receivable
          CASE RepayMethod."Repayment Option" OF
            RepayMethod."Repayment Option"::"Normal Monthly":
            InterestAmount:=VBManager.CompIntReceivableNormal(LoanRec,RepayMethod);
        
            RepayMethod."Repayment Option"::"Lump Sum":
            InterestAmount:=VBManager.CompIntReceivableLumpsum(LoanRec,RepayMethod,Amount);
        
            RepayMethod."Repayment Option"::Full:
            InterestAmount:=VBManager.CompIntReceivableFull(LoanRec,RepayMethod);
          END;
          ReceiptLn.Amount:=InterestAmount;
          ReceiptLn.INSERT;
        
          //Create Principal Line
          ReceiptLn.INIT;
          ReceiptLn.No:=NextNo;
          ReceiptLn."Line No.":=10010;
          ReceiptLn.Type:='Member';
          ReceiptLn."Account Type":=ReceiptLn."Account Type"::"6";
          ReceiptLn."Account No.":=MemberNo;
          ReceiptLn."Transaction Type":=ReceiptLn."Transaction Type"::"3";
          ReceiptLn."Loan No.":=LoanRec."Loan  No.";
          ReceiptLn.Amount:=Amount-InterestAmount;
          ReceiptLn.INSERT;
        
          //Test for Sufficiency
          IF Amount<InterestAmount+PrincipalAmount THEN
          ERROR('Amount is not sufficiecnt for chosen option, Required Amount %1',InterestAmount+PrincipalAmount);
          //Post Receipt
          PostLoanRepayment(NextNo);
        END;*/

    end;

    local procedure PostWithdrawal(TransactionNo: Code[20])
    begin
    end;


    procedure setClientAccount(PhoneNo: Code[20]) AccountNo: Code[20]
    var
        Vend: Record Vendor;
    begin
        Vend.Reset;
        //Vend.SETRANGE(Vend."MPESA Mobile No",PhoneNo);
        if Vend.FindFirst then
;

    END;

    procedure summarizeMembTrans()
    begin
    end;


    procedure summarizeLoanData()
    begin
    end;


    procedure createLoan(AccountNo: Code[20]; Amount: Code[20]; ProductType: Code[20]) LoanNo: Code[20]
    begin
        Message('Still trying' + AccountNo + Format(Amount) + ProductType);
    end;


    procedure checkSavingsAccount(MemberNo: Code[20]) Available: Boolean
    var
        SavingsAcc: Record "Savings Accounts";
    begin
        SavingsAcc.Reset;
        SavingsAcc.SetRange("Member No.", MemberNo);
        SavingsAcc.SetRange("Loan Disbursement Account", true);
        if SavingsAcc.FindFirst then
            Available := true;
    end;
}

