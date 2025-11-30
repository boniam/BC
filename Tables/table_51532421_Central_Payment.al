#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532421 "Central Payment"
{
    Caption = 'Central Payment';

    fields
    {
        field(1;"Table ID";Integer)
        {
            Caption = 'Table ID';
        }
        field(2;"Document Type";Option)
        {
            Caption = 'Document Type';
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order,None,Payment Voucher,Petty Cash,Imprest,Requisition,ImprestSurrender,Interbank,Receipt,Staff Claim,Staff Advance,AdvanceSurrender,Load,Discharge';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,Receipt,"Staff Claim","Staff Advance",AdvanceSurrender,Load,Discharge;
        }
        field(3;"Document No.";Code[20])
        {
            Caption = 'Document No.';
        }
        field(6;"Paid By";Code[50])
        {
            Caption = 'Sender ID';
            Description = 'Cashier';
        }
        field(8;"Document Date";Date)
        {
        }
        field(9;Status;Option)
        {
            Caption = 'Status';
            OptionCaption = 'Open,Canceled,Rejected,Posted';
            OptionMembers = Open,Canceled,Rejected,Posted;
        }
        field(10;"Date Created";DateTime)
        {
            Caption = 'Date-Time Sent for Approval';
        }
        field(11;"Last Date-Time Modified";DateTime)
        {
            Caption = 'Last Date-Time Modified';
        }
        field(12;"Last Modified By ID";Code[50])
        {
            Caption = 'Last Modified By ID';
        }
        field(13;Comment;Boolean)
        {
            CalcFormula = exist("Approval Comment Line" where ("Table ID"=field("Table ID"),
                                                               "Document Type"=field("Document Type"),
                                                               "Document No."=field("Document No.")));
            Caption = 'Comment';
            Editable = false;
            FieldClass = FlowField;
        }
        field(14;"Due Date";Date)
        {
            Caption = 'Due Date';
        }
        field(15;Amount;Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Amount';
        }
        field(16;"Amount (LCY)";Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Amount (LCY)';
        }
        field(17;"Currency Code";Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
        }
        field(19;"Responsibility Center";Code[10])
        {
        }
        field(20;Payee;Code[100])
        {
        }
        field(21;"Date Paid";Date)
        {
        }
        field(22;"Cheque No.";Code[20])
        {
        }
        field(23;"Cheque type";Option)
        {
            OptionMembers = " ","Computer Check","Manual Check";
        }
        field(24;"Release Date";Date)
        {
        }
        field(25;Approved;Boolean)
        {
        }
        field(26;DocumentPosted;Boolean)
        {
        }
    }

    keys
    {
        key(Key1;"Table ID","Document Type","Document No.")
        {
            Clustered = true;
        }
        key(Key2;Status)
        {
        }
        key(Key3;"Paid By")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        "Date Created":=CurrentDatetime;
    end;


    procedure ShowDocument()
    var
        SalesHeader: Record "Sales Header";
        PurchHeader: Record "Purchase Header";
        PaymentsHeader: Record "Payments Header";
        ImprestHeader: Record "Imprest Header";
        SRHeader: Record "Store Requistion Header";
        ImprestSurr: Record "Imprest Surrender Header";
        Interbank: Record "InterBank Transfers";
        StaffAdvance: Record "Staff Advance Header";
        StaffAdvanceSurr: Record "Staff Advance Surrender Header";
    begin
        case "Table ID" of
          Database::"Sales Header":
            begin
              if not SalesHeader.Get("Document Type","Document No.") then
                exit;
              case "Document Type" of
                "document type"::Quote:
                  Page.Run(Page::"Sales Quote",SalesHeader);
                "document type"::Order:
                  Page.Run(Page::"Sales Order",SalesHeader);
                "document type"::Invoice:
                  Page.Run(Page::"Sales Invoice",SalesHeader);
                "document type"::"Credit Memo":
                  Page.Run(Page::"Sales Credit Memo",SalesHeader);
                "document type"::"Blanket Order":
                  Page.Run(Page::"Blanket Sales Order",SalesHeader);
                "document type"::"Return Order":
                  Page.Run(Page::"Sales Return Order",SalesHeader);
              end;
            end;
          Database::"Purchase Header":
            begin
              if not PurchHeader.Get("Document Type","Document No.") then
                exit;
              case "Document Type" of
                "document type"::Quote:
                  Page.Run(Page::"Purchase Quote",PurchHeader);
                "document type"::Order:
                  Page.Run(Page::"Purchase Order",PurchHeader);
                "document type"::Invoice:
                  Page.Run(Page::"Purchase Invoice",PurchHeader);
                "document type"::"Credit Memo":
                  Page.Run(Page::"Purchase Credit Memo",PurchHeader);
                "document type"::"Blanket Order":
                  Page.Run(Page::"Blanket Purchase Order",PurchHeader);
                "document type"::"Return Order":
                  Page.Run(Page::"Purchase Return Order",PurchHeader);
              end;
            end;

        //Other Customized Documents

         //Payment Voucher and Petty Cash
            Database::"Payments Header":
            begin
              if not PaymentsHeader.Get("Document No.") then
                exit;
              case "Document Type" of
                "document type"::"Payment Voucher":
                  Page.Run(Page::"Payment Header",PaymentsHeader);
                "document type"::"Petty Cash":
                  Page.Run(Page::"Cash Payment Header",PaymentsHeader);
              end;
            end;

        //Imprests
            Database::"Imprest Header":
            begin
              if not ImprestHeader.Get("Document No.") then
                exit;
              case "Document Type" of
                "document type"::Imprest:
                  Page.Run(Page::"Imprest Request Header",ImprestHeader);
              end;
            end;

        //staff advance
            Database::"Staff Advance Header":
            begin
              if not StaffAdvance.Get("Document No.") then
                exit;
              case "Document Type" of
                "document type"::"Staff Advance":
                  Page.Run(Page::"Staff Advance Request",StaffAdvance);
              end;
            end;

        //Staff Advance Surrender Header
            Database::"Staff Advance Surrender Header":
            begin
              if not StaffAdvanceSurr.Get("Document No.") then
                exit;
              case "Document Type" of
                "document type"::AdvanceSurrender:
                  Page.Run(Page::"Staff Advance Surrender",StaffAdvanceSurr);
              end;
            end;



        //Store Requisition
            Database::"Store Requistion Header":
            begin
              if not SRHeader.Get("Document No.") then
                exit;
              case "Document Type" of
                "document type"::Requisition:
                  Page.Run(Page::"Store Requisition Header",SRHeader);
              end;
            end;

        //Imprest Surrender
            Database::"Imprest Surrender Header":
            begin
              if not ImprestSurr.Get("Document No.") then
                exit;
              case "Document Type" of
                "document type"::ImprestSurrender:
                  Page.Run(Page::"Imprest Surrender",ImprestSurr);
              end;
            end;
        //Interbank Transfer
            Database::"InterBank Transfers":
            begin
              if not Interbank.Get("Document No.") then
                exit;
              case "Document Type" of
                "document type"::Interbank:
                  Page.Run(Page::"Bank & Cash Transfer Request",Interbank);
              end;
            end;

          else
            exit;
        end;
    end;
}
