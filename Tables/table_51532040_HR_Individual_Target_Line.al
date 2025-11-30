#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532040 "HR Individual Target Line"
{

    fields
    {
        field(1;"Line No";Integer)
        {
            AutoIncrement = true;
        }
        field(2;"Appraisal No";Code[50])
        {
            TableRelation = "HR Individual Targets Header"."Appraisal No";
        }
        field(3;"Perspective Code";Integer)
        {

            trigger OnValidate()
            begin
                  CalcFields("Perspective Description");
            end;
        }
        field(4;"Perspective Description";Text[250])
        {
            CalcFormula = lookup("HR Perspectives Setup".Description where ("Perspective No"=field("Perspective Code")));
            FieldClass = FlowField;
        }
        field(5;"Targeted Score";Decimal)
        {
            Editable = false;

            trigger OnValidate()
            begin
                  "Unachieved Targets":="Targeted Score"-"Achieved Score";
                  Change:="Targeted Score"-Baseline;
            end;
        }
        field(6;"Perspective Type";Option)
        {
            OptionCaption = ' ,Risk and Control,Financial Stewardship,Training and Development,Customer and Sales';
            OptionMembers = " ","Risk and Control","Financial Stewardship","Training and Development","Customer and Sales";
        }
        field(7;"Achieved Score";Decimal)
        {

            trigger OnValidate()
            begin
                  "Unachieved Targets":="Targeted Score"-"Achieved Score";
                  if ("Targeted Score"<>0) and ("Achieved Score"<>0) then
                  Score:="Achieved Score"/"Targeted Score"*100
            end;
        }
        field(8;"Unachieved Targets";Decimal)
        {
        }
        field(9;"Appraisee Comments";Text[250])
        {
        }
        field(10;Objective;Text[250])
        {
            TableRelation = "HR Objective & Strategy Setup".Objective;
        }
        field(11;"Company Target";Code[50])
        {
        }
        field(12;"Start Date";Date)
        {
        }
        field(13;"End Date";Date)
        {
        }
        field(14;"Self Rating";Decimal)
        {
        }
        field(15;"Supervisor Rating";Decimal)
        {
        }
        field(16;"Agreed Rating";Decimal)
        {

            trigger OnValidate()
            begin
                 BSCHead.Reset;
                 BSCHead.SetRange(BSCHead."Appraisal No","Appraisal No");
                 if BSCHead.Find('-') then begin
                 BSCHead.CalcFields("Finance Rating","Customer Rating","Training Rating","Service Rating",Customer,Training,Service,Finance);
                 if (BSCHead."Finance Rating"<>0) and (BSCHead.Finance<>0)  then
                 BSCHead."Finance Perc Score":=(BSCHead."Finance Rating"*25)/(BSCHead.Finance*5);
                 if (BSCHead."Customer Rating"<>0)and(BSCHead.Customer<>0)then
                 BSCHead."Customer Perc Score":=(BSCHead."Customer Rating"*25)/(BSCHead.Customer*5);
                 if (BSCHead."Training Rating"<>0) and(BSCHead.Training<>0) then
                 BSCHead."Training Perc Score":=(BSCHead."Training Rating"*25)/(BSCHead.Training*5);
                 if (BSCHead."Service Rating"<>0) and (BSCHead.Service<>0)then
                 BSCHead."Service Perc Score":=(BSCHead."Service Rating"*25)/(BSCHead.Service*5);
                 //MESSAGE('%1,%2,%3,%4',"Finance Perc Score","Customer Perc Score","Training Perc Score","Service Perc Score");
                 BSCHead."Overall Perc Score":=BSCHead."Finance Perc Score"+BSCHead."Customer Perc Score"+BSCHead."Training Perc Score"+BSCHead."Service Perc Score";
                 BSCHead.Modify;
                end
            end;
        }
        field(17;"Appraisal Period";Code[20])
        {
        }
        field(18;"Appraisal Type";Option)
        {
            CalcFormula = lookup("HR Individual Targets Header"."Appraisal Type" where ("Appraisal No"=field("Appraisal No")));
            FieldClass = FlowField;
            OptionCaption = 'Target Setting,Quarter 1,Appraisal Review,Quarter 3,End Year Appraisal';
            OptionMembers = "Target Setting","Quarter 1","Appraisal Review","Quarter 3","End Year Appraisal";
        }
        field(19;Status;Option)
        {
            CalcFormula = lookup("HR Individual Targets Header".Status where ("Appraisal No"=field("Appraisal No")));
            FieldClass = FlowField;
            OptionCaption = 'Open,Pending Approval,Discussed,Approved,Posted';
            OptionMembers = Open,"Pending Approval",Discussed,Approved,Posted;
        }
        field(20;"Appraiser Comments";Text[250])
        {
        }
        field(21;"Review Line Reference";Text[30])
        {
        }
        field(22;Score;Decimal)
        {
        }
        field(23;test;Text[30])
        {
        }
        field(24;Strategy;Text[250])
        {
            TableRelation = "HR Objective & Strategy Setup".Strategy;
        }
        field(25;Measures;Text[250])
        {
        }
        field(26;Baseline;Decimal)
        {

            trigger OnValidate()
            begin
                "Targeted Score":= Baseline*4;
                "Unachieved Targets":="Targeted Score"-"Achieved Score";
                  Change:="Targeted Score"-Baseline;
            end;
        }
        field(27;Change;Decimal)
        {
        }
        field(28;"Agreed Mid Year Rating";Decimal)
        {

            trigger OnValidate()
            begin
                "Achieved Score":="Quarter 1"+"Agreed Mid Year Rating"+"Quarter 3"+"Agreed End Year Rating";
            end;
        }
        field(29;"Agreed End Year Rating";Decimal)
        {

            trigger OnValidate()
            begin
                "Agreed Rating":="Quarter 1"+"Agreed Mid Year Rating"+"Quarter 3"+"Agreed End Year Rating"; //PMN
                //"Agreed Rating":="Agreed End Year Rating";
            end;
        }
        field(30;"Mid Year Self Rating";Decimal)
        {
        }
        field(31;"Mid Year Supervisor Rating";Decimal)
        {
        }
        field(32;"Quarter 1";Decimal)
        {

            trigger OnValidate()
            begin
                "Achieved Score":="Quarter 1"+"Agreed Mid Year Rating"+"Quarter 3"+"Agreed End Year Rating";
            end;
        }
        field(33;"Quarter 3";Decimal)
        {

            trigger OnValidate()
            begin
                "Achieved Score":="Quarter 1"+"Agreed Mid Year Rating"+"Quarter 3"+"Agreed End Year Rating";
            end;
        }
        field(34;"Key Result Area";Option)
        {
            OptionCaption = ' ,Loan,Member Growth,Cash Collection';
            OptionMembers = " ",Loan,"Member Growth","Cash Collection";

            trigger OnValidate()
            begin
                if ("Perspective Type" = "perspective type"::"Customer and Sales") and (("Key Result Area"<>"key result area"::"Member Growth") and
                   ("Key Result Area"<>"key result area"::" "))  then begin
                  Error('Only K.R.A. Member Growth is allowed under Customer targets')
                end else if ("Perspective Type" = "perspective type"::"Financial Stewardship") and ("Key Result Area"="key result area"::"Member Growth") then begin
                  Error('K.R.A. Member Growth is not allowed under Financial targets');
                end;

                GetAppPeriod;

                if "Key Result Area" = "key result area"::Loan then begin
                Calculate_LoansAquired;
                end else if "Key Result Area" = "key result area"::"Cash Collection" then begin
                Calculate_CashCollection;
                end else if "Key Result Area" = "key result area"::"Member Growth" then begin
                  Calculate_MemberGrowth;
                end;
                Modify;
            end;
        }
        field(35;"Target Amount per P.Q";Decimal)
        {
        }
        field(36;"Achieved P.Q";Decimal)
        {
            Editable = false;
        }
        field(37;"Loan Product Type";Code[10])
        {
            TableRelation = "Product Factory"."Product ID";

            trigger OnValidate()
            begin

                GetAppPeriod;
                if "Key Result Area" = "key result area"::Loan then begin
                Calculate_LoansAquired;
                end;
            end;
        }
    }

    keys
    {
        key(Key1;"Line No","Appraisal No","Perspective Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnModify()
    begin
        Validate("Key Result Area");
    end;

    var
        BSCHead: Record "HR Individual Targets Header";
        Loans: Record Loans;
        Aquired: Decimal;
        FromDate: Date;
        ToDate: Date;
        HrSetup: Record "HR Setup";
        DayOne: Date;
        SecondQuater: Date;
        ThirdQuater: Date;
        FourthQuater: Date;
        HrEmp: Record "HR Employees";
        EmpNo: Code[10];
        AgentTrans: Record "Agent Transactions Two";
        AgentsApp: Record "Agent Applications Two";
        Memb: Record Members;

    local procedure GetAppPeriod()
    begin
        "Achieved P.Q":=0;
        Aquired:=0;
        CalcFields("Appraisal Type");

        DayOne:=CalcDate('<-CY>',Today);
        SecondQuater:=CalcDate('<3M>',DayOne);
        ThirdQuater:=CalcDate('<6M>',DayOne);
        FourthQuater:=CalcDate('<9M>',DayOne);
        HrSetup.Get;
        if "Appraisal Type" = "appraisal type"::"Quarter 1" then begin
          FromDate:=DayOne;
          ToDate:=CalcDate(HrSetup."Quaterly Intervals",DayOne);
        end else if "Appraisal Type" = "appraisal type"::"Appraisal Review" then begin
          FromDate:=SecondQuater;
          ToDate:=CalcDate(HrSetup."Quaterly Intervals",SecondQuater);
        end else if "Appraisal Type" = "appraisal type"::"Quarter 3" then begin
          FromDate:=ThirdQuater;
          ToDate:=CalcDate(HrSetup."Quaterly Intervals",ThirdQuater);
        end else if "Appraisal Type" = "appraisal type"::"End Year Appraisal" then begin
          FromDate:=FourthQuater;
          ToDate:=CalcDate(HrSetup."Quaterly Intervals",FourthQuater);
        end;
    end;

    local procedure Calculate_LoansAquired()
    begin
        BSCHead.Get("Appraisal No");
        HrEmp.Reset;
        HrEmp.SetRange(HrEmp."User ID",BSCHead."User ID");
        if HrEmp.Find('-') then EmpNo:=HrEmp."No.";


          if "Loan Product Type"='' then begin
            Loans.Reset;
            Loans.SetRange(Loans."Sales Person",EmpNo);
            Loans.SetRange(Loans.Posted,true);
            Loans.SetRange(Loans."Application Date",FromDate,ToDate);
            if Loans.Find('-') then begin
              Loans.CalcSums("Approved Amount");
              Aquired:=Loans."Approved Amount";
            end;
          end else begin
            Loans.Reset;
            Loans.SetRange(Loans."Sales Person",EmpNo);
            Loans.SetRange(Loans.Posted,true);
            Loans.SetRange(Loans."Loan Product Type","Loan Product Type");
            Loans.SetRange(Loans."Application Date",FromDate,ToDate);
            if Loans.Find('-') then begin
              Loans.CalcSums("Approved Amount");
              Aquired:=Loans."Approved Amount";
            end;
          end;
          "Achieved P.Q":=Aquired;
    end;

    local procedure Calculate_CashCollection()
    begin
        BSCHead.Get("Appraisal No");
        GetAppPeriod;

          HrEmp.Reset;
          HrEmp.SetRange(HrEmp."User ID",BSCHead."User ID");
          if HrEmp.Find('-') then begin //EmpNo:=HrEmp."No.";
            AgentsApp.Reset;
            AgentsApp.SetRange(AgentsApp."Customer ID No",Format(HrEmp."ID Number"));
            if AgentsApp.Find('-') then
              AgentTrans.Reset;
              AgentTrans.SetRange(AgentTrans."Agent Code",AgentsApp."Agent Code");
              AgentTrans.SetRange(AgentTrans."Document Date",FromDate,ToDate);
              if AgentTrans.Find('-') then begin
                AgentTrans.CalcSums(Amount);
                Aquired:=AgentTrans.Amount;
              end;
          end;
          "Achieved P.Q":=Aquired;
    end;

    local procedure Calculate_MemberGrowth()
    begin
        BSCHead.Get("Appraisal No");
        HrEmp.Reset;
        HrEmp.SetRange(HrEmp."User ID",BSCHead."User ID");
        if HrEmp.Find('-') then EmpNo:=HrEmp."No.";
         Memb.Reset;
         Memb.SetRange(Memb."Recruited By",EmpNo);
         Memb.SetRange(Memb."Registration Date",FromDate,ToDate);
         if Memb.Find('-') then begin
           Aquired:= Memb.Count;
         end;
         "Achieved P.Q":= Aquired;
    end;
}
