#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532306 "Account Transfer Destination"
{

    fields
    {
        field(1;"No.";Code[10])
        {
        }
        field(2;"Destination Account Type";Option)
        {
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset,IC Partner,Savings,Credit';
            OptionMembers = "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        }
        field(3;"Destination Account No.";Code[20])
        {
            TableRelation = if ("Destination Account Type"=const("G/L Account")) "G/L Account" where ("Account Type"=const(Posting),
                                                                                                      Blocked=const(false))
                                                                                                      else if ("Destination Account Type"=const(Customer)) Customer
                                                                                                      else if ("Destination Account Type"=const(Vendor)) Vendor
                                                                                                      else if ("Destination Account Type"=const("Bank Account")) "Bank Account"
                                                                                                      else if ("Destination Account Type"=const("Fixed Asset")) "Fixed Asset"
                                                                                                      else if ("Destination Account Type"=const("IC Partner")) "IC Partner"
                                                                                                      else if ("Destination Account Type"=const(Savings)) "Savings Accounts"
                                                                                                      else if ("Destination Account Type"=const(Credit)) "Credit Accounts";

            trigger OnValidate()
            begin
                if "Destination Account Type"="destination account type"::"G/L Account" then begin


                "G/L".Reset;
                if "G/L".Get("Destination Account No.") then begin
                "Destination Account Name":="G/L".Name;
                //"Source Transaction Type":="Source Transaction Type"::" ";
                //"Destination Account No.":=Cust."FOSA Account";
                //VALIDATE("Source Loan No.");
                end;
                end;

                if "Destination Account Type"="destination account type":: Vendor then begin
                Vend.Reset;
                if Vend.Get("Destination Account No.") then begin
                "Destination Account Name":=Vend.Name;
                end;
                end;

                if "Destination Account Type"="destination account type"::Credit then begin
                credit.Reset;
                if credit.Get("Destination Account No.") then begin
                  "Destination Account Name":=credit.Name;
                  "Product Name":=credit."Product Name";
                  "Product Code":=credit."Product Type";
                end;
                end;

                if "Destination Account Type"="destination account type":: Savings then begin
                saving.Reset;
                if saving.Get("Destination Account No.") then begin
                  "Destination Account Name":=saving.Name;
                  "Product Name":=saving."Product Name";
                  "Product Code":=saving."Product Type";
                end;
                end;

                if "Destination Account Type"="destination account type"::Customer then begin
                Cust.Reset;
                if Cust.Get("Destination Account No.") then begin
                "Destination Account Name":=Cust.Name;
                end;
                end;



                if "Destination Account Type"="destination account type"::"Bank Account" then begin
                Bank.Reset;
                if Bank.Get("Destination Account No.") then begin
                "Destination Account Name":=Bank.Name;
                end;
                end;


                if "Destination Account Type"="destination account type"::"IC Partner" then begin
                Vend.Reset;
                if Vend.Get("Destination Account No.") then begin
                "Destination Account Name":=Vend.Name;
                //"ChqAcount Number":=Vend."ChqAcount Number";
                end;
                end;
            end;
        }
        field(4;"Destination Loan No.";Code[30])
        {
            TableRelation = if ("Destination Account Type"=const(Credit)) Loans."Loan No." where ("Loan Account"=field("Destination Account No."),
                                                                                                  Posted=const(true));
        }
        field(5;"Destination Transaction Type";Option)
        {
            OptionCaption = ' ,Loan,Repayment,Interest Due,Interest Paid,Bills';
            OptionMembers = " ",Loan,Repayment,"Interest Due","Interest Paid",Bills;
        }
        field(6;"Destination Account Name";Text[100])
        {
        }
        field(7;"Destination Amount";Decimal)
        {

            trigger OnValidate()
            begin
                if ("Destination Transaction Type"="destination transaction type"::Loan) or ("Destination Transaction Type"="destination transaction type"::Repayment) then
                  begin
                    TestField("Destination Loan No.");
                    Loans.Get("Destination Loan No.");
                    Loans.CalcFields("Outstanding Balance");
                   // MESSAGE(FORMat(Loans."Outstanding Balance"));
                   // MESSAGE(FORMat("Destination Amount" ));

                    if Loans."Outstanding Balance"<"Destination Amount" then
                      Error('The amount must be less or equal to %1',Loans."Outstanding Balance");
                    end;
                if ("Destination Transaction Type"="destination transaction type"::"Interest Due") or ("Destination Transaction Type"="destination transaction type"::"Interest Paid") then
                  begin
                    TestField("Destination Loan No.");
                    Loans.Get("Destination Loan No.");
                    Loans.CalcFields("Outstanding Interest");
                    if Loans."Outstanding Interest"<"Destination Amount" then
                      Error('The amount must be less or equal to %1',Loans."Outstanding Interest");
                    end;
            end;
        }
        field(8;"External Document No.";Code[35])
        {
        }
        field(9;"Entry No.";Integer)
        {
            AutoIncrement = true;
        }
        field(10;"Product Name";Text[50])
        {
            Editable = false;
        }
        field(11;"Product Code";Code[20])
        {
        }
    }

    keys
    {
        key(Key1;"No.","Entry No.")
        {
            Clustered = true;
            SumIndexFields = "Destination Amount";
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        if "Destination Account No." <> '' then begin
        Transfer.Reset;
        if Transfer.Get("No.") then begin
        if (Transfer.Posted)  then
        Error('Cannot delete approved or posted batch');
        end;
        end;
    end;

    trigger OnModify()
    begin
        if "Destination Account No." <> '' then begin
        Transfer.Reset;
        if Transfer.Get("No.") then begin
        if (Transfer.Posted)  then
        Error('Cannot modify approved or posted batch');
        end;
        end;
    end;

    trigger OnRename()
    begin
        Transfer.Reset;
        if Transfer.Get("No.") then begin
        if (Transfer.Posted)  then
        Error('Cannot rename approved or posted batch');
        end;
    end;

    var
        Cust: Record Customer;
        Vend: Record Vendor;
        Bank: Record "Bank Account";
        Transfer: Record "Account Transfer Header";
        "G/L": Record "G/L Account";
        memb: Record "Savings Accounts";
        credit: Record "Credit Accounts";
        saving: Record "Savings Accounts";
        Loans: Record Loans;
}
