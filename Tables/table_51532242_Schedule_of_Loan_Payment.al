#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532242 "Schedule of Loan Payment"
{

    fields
    {
        field(1;"Loan No.";Code[20])
        {
        }
        field(2;"Payment Options";Option)
        {
            OptionMembers = Cheques,"M-PESA";
        }
        field(3;Amount;Decimal)
        {

            trigger OnValidate()
            begin
                if Loans.Get("Loan No.") then begin

                 Bal:=CheckBalance.ComputeCharges(Loans."Approved Amount",Loans."Loan Product Type",Loans."Loan No.",Amount);
                  Message('Bal %1', Bal);
                  if Bal<0 then
                    Error('Not enough it results in a negative disbursement');
                end;

                //All to go through savings acc if any money goes to fosa

                if "Payment Options"="payment options"::Cheques then begin
                  if Loans.Get("Loan No.") then begin
                    Loans."All Posting through Savings Ac":=true;
                    Loans.Modify;
                  end;

                end;
            end;
        }
        field(4;Serial;Integer)
        {
        }
        field(5;"Posting Dates";Date)
        {
        }
        field(6;Posted;Boolean)
        {
        }
        field(7;"Cheque No.";Code[20])
        {
        }
    }

    keys
    {
        key(Key1;"Loan No.",Serial)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        CheckBalance: Codeunit "Loans Process";
        Loans: Record Loans;
        Bal: Decimal;
}
