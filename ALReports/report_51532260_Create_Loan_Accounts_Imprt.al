#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532260 "Create Loan Accounts Imprt"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Create Loan Accounts Imprt.rdlc';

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
                /*IF ProdFac.GET('L13G')  THEN BEGIN
                
                
                AcctNo:=ProdFac."Account No. Prefix"+"No."+ProdFac."Account No. Suffix";
                
                
                //IF Accounts.GET(AcctNo) THEN
                //ERROR('The account no. %1 for %2 already exists',Accounts."No.",Accounts.Name);
                
                
                IF Member.GET("No.") THEN BEGIN
                
                Accounts.INIT;
                 Accounts."No.":=AcctNo;
                 Accounts."Date of Birth":=Member."Date of Birth";
                 Accounts.Name:=Member."First Name"+' '+Member."Second Name"+' '+Member."Last Name";
                 Accounts.VALIDATE(Accounts.Name);
                 //Accounts."ID No.":=Member."ID No.";
                 Accounts."Payroll/Staff No./Farm No.":=Member."Payroll/Staff No./Farm No.";
                 Accounts."Mobile Phone No":=Member."Mobile Phone No";
                 Accounts."Member No.":="No.";
                 Accounts."Passport No.":=Member."Passport No.";
                 Accounts."Employer Code":=Member."Employer Code";
                 Accounts.Status:=Accounts.Status::New;
                 Accounts."Account Category":=Member."Account Category";
                 Accounts."Date of Birth":=Member."Date of Birth";
                 Accounts."Current Address":=Member."Current Address";
                 Accounts.City:=Member.City;
                 Accounts."Phone No.":=Member."Phone No.";
                 Accounts."Post Code":=Member."Post Code";
                 Accounts.County:=Member.County;
                 Accounts."E-Mail":=Member."E-Mail";
                 Accounts."Product Type":=ProdFac."Product ID";//*
                 Accounts."Product Name":=ProdFac."Product Description";
                 Accounts."Customer Posting Group":=ProdFac."Product Posting Group";
                Accounts.INSERT(TRUE);
                END;
                END;
                */
                
                if ProdFac.Get('L15')  then begin
                
                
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
                 Accounts.Status:=Accounts.Status::New;
                 Accounts."Account Category":=Member."Account Category";
                 Accounts."Date of Birth":=Member."Date of Birth";
                 Accounts."Current Address":=Member."Current Address";
                 Accounts.City:=Member.City;
                 Accounts."Phone No.":=Member."Phone No.";
                 Accounts."Post Code":=Member."Post Code";
                 Accounts.County:=Member.County;
                 Accounts."E-Mail":=Member."E-Mail";
                 Accounts."Product Type":=ProdFac."Product ID";//*
                 Accounts."Product Name":=ProdFac."Product Description";
                 Accounts."Customer Posting Group":=ProdFac."Product Posting Group";
                Accounts.Insert(true);
                end;
                end;
                
                
                if ProdFac.Get('L14')  then begin
                
                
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
                 Accounts.Status:=Accounts.Status::New;
                 Accounts."Account Category":=Member."Account Category";
                 Accounts."Date of Birth":=Member."Date of Birth";
                 Accounts."Current Address":=Member."Current Address";
                 Accounts.City:=Member.City;
                 Accounts."Phone No.":=Member."Phone No.";
                 Accounts."Post Code":=Member."Post Code";
                 Accounts.County:=Member.County;
                 Accounts."E-Mail":=Member."E-Mail";
                 Accounts."Product Type":=ProdFac."Product ID";//*
                 Accounts."Product Name":=ProdFac."Product Description";
                 Accounts."Customer Posting Group":=ProdFac."Product Posting Group";
                Accounts.Insert(true);
                end;
                end;
                
                if ProdFac.Get('L13')  then begin
                
                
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
                 Accounts.Status:=Accounts.Status::New;
                 Accounts."Account Category":=Member."Account Category";
                 Accounts."Date of Birth":=Member."Date of Birth";
                 Accounts."Current Address":=Member."Current Address";
                 Accounts.City:=Member.City;
                 Accounts."Phone No.":=Member."Phone No.";
                 Accounts."Post Code":=Member."Post Code";
                 Accounts.County:=Member.County;
                 Accounts."E-Mail":=Member."E-Mail";
                 Accounts."Product Type":=ProdFac."Product ID";//*
                 Accounts."Product Name":=ProdFac."Product Description";
                 Accounts."Customer Posting Group":=ProdFac."Product Posting Group";
                Accounts.Insert(true);
                end;
                end;
                
                
                if ProdFac.Get('L12')  then begin
                
                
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
                 Accounts.Status:=Accounts.Status::New;
                 Accounts."Account Category":=Member."Account Category";
                 Accounts."Date of Birth":=Member."Date of Birth";
                 Accounts."Current Address":=Member."Current Address";
                 Accounts.City:=Member.City;
                 Accounts."Phone No.":=Member."Phone No.";
                 Accounts."Post Code":=Member."Post Code";
                 Accounts.County:=Member.County;
                 Accounts."E-Mail":=Member."E-Mail";
                 Accounts."Product Type":=ProdFac."Product ID";//*
                 Accounts."Product Name":=ProdFac."Product Description";
                 Accounts."Customer Posting Group":=ProdFac."Product Posting Group";
                Accounts.Insert(true);
                end;
                end;
                
                
                if ProdFac.Get('L11')  then begin
                
                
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
                 Accounts.Status:=Accounts.Status::New;
                 Accounts."Account Category":=Member."Account Category";
                 Accounts."Date of Birth":=Member."Date of Birth";
                 Accounts."Current Address":=Member."Current Address";
                 Accounts.City:=Member.City;
                 Accounts."Phone No.":=Member."Phone No.";
                 Accounts."Post Code":=Member."Post Code";
                 Accounts.County:=Member.County;
                 Accounts."E-Mail":=Member."E-Mail";
                 Accounts."Product Type":=ProdFac."Product ID";//*
                 Accounts."Product Name":=ProdFac."Product Description";
                 Accounts."Customer Posting Group":=ProdFac."Product Posting Group";
                Accounts.Insert(true);
                end;
                end;
                
                if ProdFac.Get('L10')  then begin
                
                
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
                 Accounts.Status:=Accounts.Status::New;
                 Accounts."Account Category":=Member."Account Category";
                 Accounts."Date of Birth":=Member."Date of Birth";
                 Accounts."Current Address":=Member."Current Address";
                 Accounts.City:=Member.City;
                 Accounts."Phone No.":=Member."Phone No.";
                 Accounts."Post Code":=Member."Post Code";
                 Accounts.County:=Member.County;
                 Accounts."E-Mail":=Member."E-Mail";
                 Accounts."Product Type":=ProdFac."Product ID";//*
                 Accounts."Product Name":=ProdFac."Product Description";
                 Accounts."Customer Posting Group":=ProdFac."Product Posting Group";
                Accounts.Insert(true);
                end;
                end;
                
                
                
                if ProdFac.Get('L09')  then begin
                
                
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
                 Accounts.Status:=Accounts.Status::New;
                 Accounts."Account Category":=Member."Account Category";
                 Accounts."Date of Birth":=Member."Date of Birth";
                 Accounts."Current Address":=Member."Current Address";
                 Accounts.City:=Member.City;
                 Accounts."Phone No.":=Member."Phone No.";
                 Accounts."Post Code":=Member."Post Code";
                 Accounts.County:=Member.County;
                 Accounts."E-Mail":=Member."E-Mail";
                 Accounts."Product Type":=ProdFac."Product ID";//*
                 Accounts."Product Name":=ProdFac."Product Description";
                 Accounts."Customer Posting Group":=ProdFac."Product Posting Group";
                Accounts.Insert(true);
                end;
                end;
                
                
                if ProdFac.Get('L08')  then begin
                
                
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
                 Accounts.Status:=Accounts.Status::New;
                 Accounts."Account Category":=Member."Account Category";
                 Accounts."Date of Birth":=Member."Date of Birth";
                 Accounts."Current Address":=Member."Current Address";
                 Accounts.City:=Member.City;
                 Accounts."Phone No.":=Member."Phone No.";
                 Accounts."Post Code":=Member."Post Code";
                 Accounts.County:=Member.County;
                 Accounts."E-Mail":=Member."E-Mail";
                 Accounts."Product Type":=ProdFac."Product ID";//*
                 Accounts."Product Name":=ProdFac."Product Description";
                 Accounts."Customer Posting Group":=ProdFac."Product Posting Group";
                Accounts.Insert(true);
                end;
                end;
                
                
                if ProdFac.Get('L07')  then begin
                
                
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
                 Accounts.Status:=Accounts.Status::New;
                 Accounts."Account Category":=Member."Account Category";
                 Accounts."Date of Birth":=Member."Date of Birth";
                 Accounts."Current Address":=Member."Current Address";
                 Accounts.City:=Member.City;
                 Accounts."Phone No.":=Member."Phone No.";
                 Accounts."Post Code":=Member."Post Code";
                 Accounts.County:=Member.County;
                 Accounts."E-Mail":=Member."E-Mail";
                 Accounts."Product Type":=ProdFac."Product ID";//*
                 Accounts."Product Name":=ProdFac."Product Description";
                 Accounts."Customer Posting Group":=ProdFac."Product Posting Group";
                Accounts.Insert(true);
                end;
                end;
                
                
                
                if ProdFac.Get('L06')  then begin
                
                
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
                 Accounts.Status:=Accounts.Status::New;
                 Accounts."Account Category":=Member."Account Category";
                 Accounts."Date of Birth":=Member."Date of Birth";
                 Accounts."Current Address":=Member."Current Address";
                 Accounts.City:=Member.City;
                 Accounts."Phone No.":=Member."Phone No.";
                 Accounts."Post Code":=Member."Post Code";
                 Accounts.County:=Member.County;
                 Accounts."E-Mail":=Member."E-Mail";
                 Accounts."Product Type":=ProdFac."Product ID";//*
                 Accounts."Product Name":=ProdFac."Product Description";
                 Accounts."Customer Posting Group":=ProdFac."Product Posting Group";
                Accounts.Insert(true);
                end;
                end;
                
                
                if ProdFac.Get('L05')  then begin
                
                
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
                 Accounts.Status:=Accounts.Status::New;
                 Accounts."Account Category":=Member."Account Category";
                 Accounts."Date of Birth":=Member."Date of Birth";
                 Accounts."Current Address":=Member."Current Address";
                 Accounts.City:=Member.City;
                 Accounts."Phone No.":=Member."Phone No.";
                 Accounts."Post Code":=Member."Post Code";
                 Accounts.County:=Member.County;
                 Accounts."E-Mail":=Member."E-Mail";
                 Accounts."Product Type":=ProdFac."Product ID";//*
                 Accounts."Product Name":=ProdFac."Product Description";
                 Accounts."Customer Posting Group":=ProdFac."Product Posting Group";
                Accounts.Insert(true);
                end;
                end;
                
                if ProdFac.Get('L04')  then begin
                
                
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
                 Accounts.Status:=Accounts.Status::New;
                 Accounts."Account Category":=Member."Account Category";
                 Accounts."Date of Birth":=Member."Date of Birth";
                 Accounts."Current Address":=Member."Current Address";
                 Accounts.City:=Member.City;
                 Accounts."Phone No.":=Member."Phone No.";
                 Accounts."Post Code":=Member."Post Code";
                 Accounts.County:=Member.County;
                 Accounts."E-Mail":=Member."E-Mail";
                 Accounts."Product Type":=ProdFac."Product ID";//*
                 Accounts."Product Name":=ProdFac."Product Description";
                 Accounts."Customer Posting Group":=ProdFac."Product Posting Group";
                Accounts.Insert(true);
                end;
                end;
                
                
                if ProdFac.Get('L03')  then begin
                
                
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
                 Accounts.Status:=Accounts.Status::New;
                 Accounts."Account Category":=Member."Account Category";
                 Accounts."Date of Birth":=Member."Date of Birth";
                 Accounts."Current Address":=Member."Current Address";
                 Accounts.City:=Member.City;
                 Accounts."Phone No.":=Member."Phone No.";
                 Accounts."Post Code":=Member."Post Code";
                 Accounts.County:=Member.County;
                 Accounts."E-Mail":=Member."E-Mail";
                 Accounts."Product Type":=ProdFac."Product ID";//*
                 Accounts."Product Name":=ProdFac."Product Description";
                 Accounts."Customer Posting Group":=ProdFac."Product Posting Group";
                Accounts.Insert(true);
                end;
                end;
                
                
                if ProdFac.Get('L02')  then begin
                
                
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
                 Accounts.Status:=Accounts.Status::New;
                 Accounts."Account Category":=Member."Account Category";
                 Accounts."Date of Birth":=Member."Date of Birth";
                 Accounts."Current Address":=Member."Current Address";
                 Accounts.City:=Member.City;
                 Accounts."Phone No.":=Member."Phone No.";
                 Accounts."Post Code":=Member."Post Code";
                 Accounts.County:=Member.County;
                 Accounts."E-Mail":=Member."E-Mail";
                 Accounts."Product Type":=ProdFac."Product ID";//*
                 Accounts."Product Name":=ProdFac."Product Description";
                 Accounts."Customer Posting Group":=ProdFac."Product Posting Group";
                Accounts.Insert(true);
                end;
                end;
                
                
                
                if ProdFac.Get('L01')  then begin
                
                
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
                 Accounts.Status:=Accounts.Status::New;
                 Accounts."Account Category":=Member."Account Category";
                 Accounts."Date of Birth":=Member."Date of Birth";
                 Accounts."Current Address":=Member."Current Address";
                 Accounts.City:=Member.City;
                 Accounts."Phone No.":=Member."Phone No.";
                 Accounts."Post Code":=Member."Post Code";
                 Accounts.County:=Member.County;
                 Accounts."E-Mail":=Member."E-Mail";
                 Accounts."Product Type":=ProdFac."Product ID";//*
                 Accounts."Product Name":=ProdFac."Product Description";
                 Accounts."Customer Posting Group":=ProdFac."Product Posting Group";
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
        Accounts: Record "Credit Accounts";
        Member: Record Members;
}
