#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
XmlPort 51532019 "Import Loans"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement(Loans;Loans)
            {
                AutoUpdate = true;
                XmlName = 'Loans';
                fieldelement(a;Loans."Loan No.")
                {
                    FieldValidate = no;
                }
                fieldelement(b;Loans."Application Date")
                {
                    FieldValidate = no;
                }
                fieldelement(c;Loans."Loan Product Type")
                {
                    FieldValidate = no;
                }
                fieldelement(d;Loans."Loan Product Type Name")
                {
                    FieldValidate = no;
                }
                fieldelement(e;Loans."Member No.")
                {
                    FieldValidate = no;
                    MinOccurs = Zero;
                }
                fieldelement(f;Loans."Loan Account")
                {
                    FieldValidate = yes;
                }
                fieldelement(g;Loans."Requested Amount")
                {
                    FieldValidate = no;
                }
                fieldelement(h;Loans."Approved Amount")
                {
                    FieldValidate = no;
                }
                fieldelement(i;Loans.Interest)
                {
                    FieldValidate = no;
                }
                fieldelement(j;Loans."Member Name")
                {
                    FieldValidate = no;
                }
                fieldelement(k;Loans."Approval Date")
                {
                }
                fieldelement(l;Loans."Disbursement Date")
                {
                }
                fieldelement(m;Loans."Mode of Disbursement")
                {
                    FieldValidate = no;
                }
                fieldelement(n;Loans.Posted)
                {
                }
                fieldelement(o;Loans."Interest Calculation Method")
                {
                    FieldValidate = no;
                }
                fieldelement(p;Loans."Total Disbursed")
                {
                    FieldValidate = no;
                }
                fieldelement(q;Loans."Repayment Start Date")
                {
                    FieldValidate = no;
                }
                fieldelement(r;Loans."Disbursement Account No")
                {
                    FieldValidate = no;
                }
                fieldelement(s;Loans."Recovery Priority")
                {
                    FieldValidate = no;
                    MinOccurs = Zero;
                }
                fieldelement(t;Loans.Status)
                {
                }
                fieldelement(u;Loans.Repayment)
                {
                    FieldValidate = no;
                }
                fieldelement(v;Loans.Installments)
                {
                    FieldValidate = no;
                }
                fieldelement(w;Loans."Repayment Frequency")
                {
                    FieldValidate = no;
                }
            }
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
}
