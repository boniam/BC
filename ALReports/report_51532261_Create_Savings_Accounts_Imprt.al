#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532261 "Create Savings Accounts Imprt"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Create Savings Accounts Imprt.rdlc';

    dataset
    {
        dataitem(Members;Members)
        {
            RequestFilterFields = "No.";
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin

                if ProdFac.Get('RFEE')  then begin


                AcctNo:=ProdFac."Account No. Prefix"+Members."No."+ProdFac."Account No. Suffix";


                //IF Accounts.GET(AcctNo) THEN
                //ERROR('The account no. %1 for %2 already exists',Accounts."No.",Accounts.Name);


                if Member.Get(Members."No.") then begin

                Accounts.Init;
                 Accounts."No.":=AcctNo;
                 Accounts."Date of Birth":=Member."Date of Birth";
                 Accounts.Name:=Member."First Name"+' '+Member."Second Name"+' '+Member."Last Name";
                 Accounts.Validate(Accounts.Name);
                 //Accounts."ID No.":=Member."ID No.";
                 Accounts."Payroll/Staff No./Farm No.":=Member."Payroll/Staff No./Farm No.";
                 Accounts."Mobile Phone No":=Member."Mobile Phone No";
                 Accounts."Member No.":=Members."No.";
                 Accounts."Passport No.":=Member."Passport No.";
                 Accounts."Employer Code":=Member."Employer Code";
                 Accounts.Status:=Accounts.Status::Active;
                 Accounts."Account Category":=Member."Account Category";
                 Accounts."Date of Birth":=Member."Date of Birth";
                 Accounts."Current Address":=Member."Current Address";
                 Accounts.City:=Member.City;
                 Accounts."Registration Date":=Member."Registration Date";
                 Accounts.Gender:=Member.Gender;
                 Accounts."Member Category":=Member."Member Category";
                 Accounts."Marital Status":=Member."Marital Status";
                 Accounts."Old Member No.":=Member."Old Member No.";
                 Accounts."Associated Member No.":= Member."Associated Member No.";
                 Accounts."Responsibility Center":=Member."Responsibility Center";
                 Accounts."Company Registration No.":=Member."Company Registration No.";
                 Accounts."Employer Code":=Member."Employer Code";
                 Accounts."Single Party/Multiple/Business":=Member."Single Party/Multiple";
                 Accounts."Global Dimension 1 Code":=Member."Global Dimension 1 Code";
                 Accounts."Global Dimension 2 Code":=Member."Global Dimension 2 Code";
                 Accounts."Group Account No":= Member."Group Account No.";
                 Accounts."Phone No.":=Member."Phone No.";
                 Accounts."Post Code":=Member."Post Code";
                 Accounts.County:=Member.County;
                 Accounts."E-Mail":=Member."E-Mail";
                 Accounts."Product Type":=ProdFac."Product ID";//*
                 Accounts."Product Name":=ProdFac."Product Description";
                 Accounts."Customer Posting Group":=ProdFac."Product Posting Group";
                 Accounts."Product Category":=ProdFac."Product Category";
                 Accounts."Loan Disbursement Account":= ProdFac."Loan Disbursement Account";
                 Accounts."Can Guarantee Loan":=ProdFac."Can Guarantee Loan";
                Accounts.Insert(true);
                end;
                end;


                if ProdFac.Get('SC')  then begin


                AcctNo:=ProdFac."Account No. Prefix"+Members."No."+ProdFac."Account No. Suffix";


                //IF Accounts.GET(AcctNo) THEN
                //ERROR('The account no. %1 for %2 already exists',Accounts."No.",Accounts.Name);


                if Member.Get(Members."No.") then begin

                Accounts.Init;
                 Accounts."No.":=AcctNo;
                 Accounts."Date of Birth":=Member."Date of Birth";
                 Accounts.Name:=Member."First Name"+' '+Member."Second Name"+' '+Member."Last Name";
                 Accounts.Validate(Accounts.Name);
                 //Accounts."ID No.":=Member."ID No.";
                 Accounts."Payroll/Staff No./Farm No.":=Member."Payroll/Staff No./Farm No.";
                 Accounts."Mobile Phone No":=Member."Mobile Phone No";
                 Accounts."Member No.":=Members."No.";
                 Accounts."Passport No.":=Member."Passport No.";
                 Accounts."Employer Code":=Member."Employer Code";
                 Accounts.Status:=Accounts.Status::Active;
                 Accounts."Account Category":=Member."Account Category";
                 Accounts."Date of Birth":=Member."Date of Birth";
                 Accounts."Current Address":=Member."Current Address";
                 Accounts.City:=Member.City;
                 Accounts."Registration Date":=Member."Registration Date";
                 Accounts.Gender:=Member.Gender;
                 Accounts."Member Category":=Member."Member Category";
                 Accounts."Marital Status":=Member."Marital Status";
                 Accounts."Old Member No.":=Member."Old Member No.";
                 Accounts."Associated Member No.":= Member."Associated Member No.";
                 Accounts."Responsibility Center":=Member."Responsibility Center";
                 Accounts."Company Registration No.":=Member."Company Registration No.";
                 Accounts."Employer Code":=Member."Employer Code";
                 Accounts."Single Party/Multiple/Business":=Member."Single Party/Multiple";
                 Accounts."Global Dimension 1 Code":=Member."Global Dimension 1 Code";
                 Accounts."Global Dimension 2 Code":=Member."Global Dimension 2 Code";
                 Accounts."Group Account No":= Member."Group Account No.";
                 Accounts."Phone No.":=Member."Phone No.";
                 Accounts."Post Code":=Member."Post Code";
                 Accounts.County:=Member.County;
                 Accounts."E-Mail":=Member."E-Mail";
                 Accounts."Product Type":=ProdFac."Product ID";//*
                 Accounts."Product Name":=ProdFac."Product Description";
                 Accounts."Customer Posting Group":=ProdFac."Product Posting Group";
                 Accounts."Product Category":=ProdFac."Product Category";
                 Accounts."Loan Disbursement Account":= ProdFac."Loan Disbursement Account";
                 Accounts."Can Guarantee Loan":=ProdFac."Can Guarantee Loan";
                Accounts.Insert(true);
                end;
                end;


                if ProdFac.Get('UDF')  then begin


                AcctNo:=ProdFac."Account No. Prefix"+Members."No."+ProdFac."Account No. Suffix";


                //IF Accounts.GET(AcctNo) THEN
                //ERROR('The account no. %1 for %2 already exists',Accounts."No.",Accounts.Name);


                if Member.Get(Members."No.") then begin

                Accounts.Init;
                 Accounts."No.":=AcctNo;
                 Accounts."Date of Birth":=Member."Date of Birth";
                 Accounts.Name:=Member."First Name"+' '+Member."Second Name"+' '+Member."Last Name";
                 Accounts.Validate(Accounts.Name);
                 //Accounts."ID No.":=Member."ID No.";
                 Accounts."Payroll/Staff No./Farm No.":=Member."Payroll/Staff No./Farm No.";
                 Accounts."Mobile Phone No":=Member."Mobile Phone No";
                 Accounts."Member No.":=Members."No.";
                 Accounts."Passport No.":=Member."Passport No.";
                 Accounts."Employer Code":=Member."Employer Code";
                 Accounts.Status:=Accounts.Status::Active;
                 Accounts."Account Category":=Member."Account Category";
                 Accounts."Date of Birth":=Member."Date of Birth";
                 Accounts."Current Address":=Member."Current Address";
                 Accounts.City:=Member.City;
                 Accounts."Registration Date":=Member."Registration Date";
                 Accounts.Gender:=Member.Gender;
                 Accounts."Member Category":=Member."Member Category";
                 Accounts."Marital Status":=Member."Marital Status";
                 Accounts."Old Member No.":=Member."Old Member No.";
                 Accounts."Associated Member No.":= Member."Associated Member No.";
                 Accounts."Responsibility Center":=Member."Responsibility Center";
                 Accounts."Company Registration No.":=Member."Company Registration No.";
                 Accounts."Employer Code":=Member."Employer Code";
                 Accounts."Single Party/Multiple/Business":=Member."Single Party/Multiple";
                 Accounts."Global Dimension 1 Code":=Member."Global Dimension 1 Code";
                 Accounts."Global Dimension 2 Code":=Member."Global Dimension 2 Code";
                 Accounts."Group Account No":= Member."Group Account No.";
                 Accounts."Phone No.":=Member."Phone No.";
                 Accounts."Post Code":=Member."Post Code";
                 Accounts.County:=Member.County;
                 Accounts."E-Mail":=Member."E-Mail";
                 Accounts."Product Type":=ProdFac."Product ID";//*
                 Accounts."Product Name":=ProdFac."Product Description";
                 Accounts."Customer Posting Group":=ProdFac."Product Posting Group";
                Accounts."Product Category":=ProdFac."Product Category";
                 Accounts."Loan Disbursement Account":= ProdFac."Loan Disbursement Account";
                 Accounts."Can Guarantee Loan":=ProdFac."Can Guarantee Loan";

                Accounts.Insert(true);
                end;
                end;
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
        ProdFac: Record "Product Factory";
        AcctNo: Code[30];
        Accounts: Record "Savings Accounts";
        Member: Record Members;
}
