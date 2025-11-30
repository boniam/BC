#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532546 "BBF Requisation Header"
{

    fields
    {
        field(1;No;Code[20])
        {
            Editable = false;
        }
        field(2;Date;Date)
        {
            Editable = false;
        }
        field(3;"Captured By";Code[30])
        {
            Editable = false;
        }
        field(4;Amount;Decimal)
        {
            CalcFormula = sum("BBF Requisation Lines"."BBF Entitlement" where ("Header No"=field(No)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(5;"Member No";Code[20])
        {
            TableRelation = Members."No." where (Status=filter(<>Deceased));

            trigger OnValidate()
            begin
                if Members.Get("Member No") then begin
                  "Account Name":=Members.Name;
                  end else begin
                    "Account Name":='';
                    end;
            end;
        }
        field(6;"Account Name";Text[50])
        {
        }
        field(7;"Responsibily Center";Code[30])
        {
            TableRelation = "Responsibility CenterBR";
        }
        field(8;Type;Option)
        {
            OptionCaption = '  ,Spouse,Principal Member';
            OptionMembers = "  ",Spouse,"Principal Member";

            trigger OnValidate()
            begin
                  BBFRequisationLines.Reset;
                  BBFRequisationLines.SetRange("Header No",No);
                  if BBFRequisationLines.Find('-') then
                    BBFRequisationLines.DeleteAll;
                if Type=Type::"Principal Member" then begin
                    BBFRequisationHeader.Reset;
                  BBFRequisationHeader.SetRange("Member No","Member No");
                  BBFRequisationHeader.SetRange(Type,BBFRequisationHeader.Type::"Principal Member");
                  if BBFRequisationHeader.Find('-') then begin
                    Error(Err001);
                  end;
                  Loans.Reset;
                  Loans.SetRange("Member No.","Member No");
                  Loans.SetRange(Posted,true);
                  Loans.SetFilter("Outstanding Balance",'>0');
                  if Loans.Find('-') then begin
                    repeat
                      Loans.CalcFields("Outstanding Balance","Outstanding Interest");
                      EntryNo+=1;
                      if Loans."Outstanding Balance">0 then begin
                
                        BBFRequisationLines.Init;
                        BBFRequisationLines."Header No":=No;
                        BBFRequisationLines."Entry No.":=EntryNo;
                        BBFRequisationLines."Member No":="Member No";
                        BBFRequisationLines.Validate("Member No");
                        BBFRequisationLines."Account No.":=Loans."Loan Account";
                        BBFRequisationLines."BBF Entitlement":=Loans."Outstanding Balance";
                        BBFRequisationLines."Transaction Type":=BBFRequisationLines."transaction type"::Repayment;
                        BBFRequisationLines."Loan No.":=Loans."Loan No.";
                
                       /* BBFEntitlement.RESET;
                        BBFEntitlement.SETRANGE(Self,TRUE);
                        IF BBFEntitlement.FIND('-') THEN BEGIN
                        BBFRequisationLines."BBF Entitlement Code":=BBFEntitlement.Code;
                        BBFRequisationLines."BBF Entitlement":=BBFEntitlement.Amount;//Loans."Outstanding Interest";
                        BBFRequisationLines.Relationship:=BBFEntitlement.Description
                          END;*/
                        BBFRequisationLines.Insert(true);
                        end else if Loans."Outstanding Interest">0 then begin
                        BBFRequisationLines.Init;
                        BBFRequisationLines."Header No":=No;
                        BBFRequisationLines."Entry No.":=EntryNo;
                        BBFRequisationLines."Member No":="Member No";
                        /*BBFEntitlement.RESET;
                        BBFEntitlement.SETRANGE(Self,TRUE);
                        IF BBFEntitlement.FIND('-') THEN BEGIN
                        BBFRequisationLines."BBF Entitlement Code":=BBFEntitlement.Code;
                        BBFRequisationLines."BBF Entitlement":=BBFEntitlement.Amount;//Loans."Outstanding Interest";
                        BBFRequisationLines.Relationship:=BBFEntitlement.Description
                          END;*/
                        BBFRequisationLines.Validate("Member No");
                        BBFRequisationLines."Account No.":=Loans."Loan Account";
                        BBFRequisationLines."Loan No.":=Loans."Loan No.";
                        BBFRequisationLines."Transaction Type":=BBFRequisationLines."transaction type"::"Interest Paid";
                        BBFRequisationLines."BBF Entitlement":=Loans."Outstanding Interest";
                        BBFRequisationLines.Insert(true);
                        end;
                    until Loans.Next=0;
                    end;
                        EntryNo+=1;
                        SavingsAccounts.Reset;
                        SavingsAccounts.SetRange("Member No.","Member No");
                        SavingsAccounts.SetRange("Loan Disbursement Account",true);
                        if SavingsAccounts.Find('-') then begin
                
                        BBFRequisationLines.Init;
                        BBFRequisationLines."Header No":=No;
                        BBFRequisationLines."Entry No.":=EntryNo;
                        BBFRequisationLines."Member No":="Member No";
                        BBFRequisationLines.Validate("Member No");
                        BBFRequisationLines."Account No.":=SavingsAccounts."No.";
                        BBFRequisationLines.Type:=BBFRequisationLines.Type::"Benevolent Beneficiary";
                        BBFEntitlement.Reset;
                        BBFEntitlement.SetRange(Self,true);
                        if BBFEntitlement.Find('-') then begin
                        BBFRequisationLines."BBF Entitlement Code":=BBFEntitlement.Code;
                        BBFRequisationLines."BBF Entitlement":=BBFEntitlement.Amount;//Loans."Outstanding Interest";
                        BBFRequisationLines.Relationship:=BBFEntitlement.Description;
                        BBFRequisationLines.Validate(BBFRequisationLines."BBF Entitlement Code");
                        end;
                        BBFRequisationLines.Insert(true);
                        end;
                end else begin
                
                  BBFRequisationLines.Reset;
                  BBFRequisationLines.SetRange("Header No",No);
                  if BBFRequisationLines.Find('-') then begin
                    BBFRequisationLines.DeleteAll;
                
                    end;
                    end;
                

            end;
        }
        field(9;"No. Series";Code[20])
        {
        }
        field(10;Status;Option)
        {
            OptionCaption = 'Open,Pending,Approved,Rejected';
            OptionMembers = Open,Pending,Approved,Rejected;
        }
        field(11;Payed;Boolean)
        {
        }
        field(12;Posted;Boolean)
        {
        }
        field(13;"Global Dimension 1 Code";Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            Description = 'Stores the reference to the first global dimension in the database';
            NotBlank = false;
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(1),
                                                          "Dimension Value Type"=const(Standard));
        }
        field(14;"Global Dimension 2 Code";Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            Description = 'Stores the reference of the second global dimension in the database';
            NotBlank = false;
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(2),
                                                          "Dimension Value Type"=const(Standard));
        }
        field(15;"Payment Release Date";Date)
        {
        }
    }

    keys
    {
        key(Key1;No)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        if No = '' then begin
          SeriesSetup.Get;
          SeriesSetup.TestField(SeriesSetup."BBF Claims");
          NoSeriesMgt.InitSeries(SeriesSetup."BBF Claims",xRec."No. Series",0D,No,"No. Series");
        end;
        if UserSetup.Get(UserId) then
          "Responsibily Center":=UserSetup."Responsibility Centre";
        "Global Dimension 1 Code":=UserSetup."Global Dimension 1 Code";
        "Global Dimension 2 Code":=UserSetup."Global Dimension 2 Code";

        "Captured By":=UserId;
        Date:=Today;

        ProductFactory.Reset;
        ProductFactory.SetRange("Product Category",ProductFactory."product category"::Benevolent);
        if ProductFactory.Find('-') then begin

        ApplDocs.Reset;
        ApplDocs.SetRange(ApplDocs."Product ID",ProductFactory."Product ID");
        if ApplDocs.Find('-') then  begin
          repeat
          LoanReqDocs.Init;
          LoanReqDocs."Loan No.":=No;
          LoanReqDocs.Description:=ApplDocs.Description;
          LoanReqDocs."Document No.":=ApplDocs."Document No.";
          LoanReqDocs."Document Type":=ApplDocs."Document Type";
          LoanReqDocs."Entry No.":=LoanReqDocs."Entry No."+100;
          LoanReqDocs."Product ID":=ProductFactory."Product ID";
          LoanReqDocs."Product Name":=ProductFactory."Product Description";
          LoanReqDocs.Insert;
          until ApplDocs.Next=0;
        end;
        end;
    end;

    var
        SeriesSetup: Record "Credit Nos. Series";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        UserSetup: Record "User Setup";
        Members: Record Members;
        Loans: Record Loans;
        BBFRequisationLines: Record "BBF Requisation Lines";
        EntryNo: Integer;
        SavingsAccounts: Record "Savings Accounts";
        BBFEntitlement: Record "BBF Entitlement";
        DimVal: Record "Dimension Value";
        ProductFactory: Record "Product Factory";
        ApplDocs: Record "Product Documents";
        LoanReqDocs: Record "Loan Required Documents";
        BBFRequisationHeader: Record "BBF Requisation Header";
        Err001: label 'Claim has already been raised';
}
