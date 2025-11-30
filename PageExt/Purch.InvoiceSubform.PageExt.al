#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532114 pageextension70000030 extends "Purch. Invoice Subform"
{
    layout
    {

        //Unsupported feature: Property Modification (SourceExpr) on ""Document No."(Control 21)".


        //Unsupported feature: Property Modification (Name) on ""Document No."(Control 21)".

        modify("Line No.")
        {

            //Unsupported feature: Property Modification (SourceExpr) on ""Line No."(Control 23)".


            //Unsupported feature: Property Modification (Name) on ""Line No."(Control 23)".

            Caption = 'Detailed Description';
        }
        //TODO modify("No.")
        // {
        //     Visible = false;
        // }

        //Unsupported feature: Code Modification on ""ShortcutDimCode[3]"(Control 300).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        ValidateSaveShortcutDimCode(3,ShortcutDimCode[3]);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        ValidateShortcutDimCode(3,ShortcutDimCode[3]);
        */
        //end;


        //Unsupported feature: Code Modification on ""ShortcutDimCode[4]"(Control 302).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        ValidateSaveShortcutDimCode(4,ShortcutDimCode[4]);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        ValidateShortcutDimCode(4,ShortcutDimCode[4]);
        */
        //end;


        //Unsupported feature: Code Modification on ""ShortcutDimCode[5]"(Control 304).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        ValidateSaveShortcutDimCode(5,ShortcutDimCode[5]);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        ValidateShortcutDimCode(5,ShortcutDimCode[5]);
        */
        //end;


        //Unsupported feature: Code Modification on ""ShortcutDimCode[6]"(Control 306).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        ValidateSaveShortcutDimCode(6,ShortcutDimCode[6]);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        ValidateShortcutDimCode(6,ShortcutDimCode[6]);
        */
        //end;


        //Unsupported feature: Code Modification on ""ShortcutDimCode[7]"(Control 308).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        ValidateSaveShortcutDimCode(7,ShortcutDimCode[7]);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        ValidateShortcutDimCode(7,ShortcutDimCode[7]);
        */
        //end;


        //Unsupported feature: Code Modification on ""ShortcutDimCode[8]"(Control 310).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        ValidateSaveShortcutDimCode(8,ShortcutDimCode[8]);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        ValidateShortcutDimCode(8,ShortcutDimCode[8]);
        */
        //end;

        //Unsupported feature: Property Deletion (Visible) on ""Document No."(Control 21)".


        //Unsupported feature: Property Deletion (Editable) on ""Document No."(Control 21)".


        //Unsupported feature: Property Deletion (Visible) on ""Line No."(Control 23)".


        //Unsupported feature: Property Deletion (Editable) on ""Line No."(Control 23)".



        //Unsupported feature: Code Modification on "RefreshTotals(Control 7).OnDrillDown".

        //trigger OnDrillDown()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        DocumentTotals.PurchaseRedistributeInvoiceDiscountAmounts(Rec,VATAmount,TotalPurchaseLine);
        DocumentTotals.PurchaseUpdateTotalsControls(
          Rec,TotalPurchaseHeader,TotalPurchaseLine,RefreshMessageEnabled,
          TotalAmountStyle,RefreshMessageText,InvDiscAmountEditable,VATAmount);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        DocumentTotals.PurchaseRedistributeInvoiceDiscountAmounts(Rec,VATAmount,TotalPurchaseLine);
        CurrPage.UPDATE(FALSE);
        */
        //end;
        addafter(Type)
        {
            //TODO field("No."; Rec."No.")
            // {
            //     ApplicationArea = All;
            //     //ShowMandatory = TypeChosen;

            // trigger OnValidate()
            // begin
            //     Rec.ShowShortcutDimCode(ShortcutDimCode);
            //     NoOnAfterValidate;

            //     if xRec."No." <> '' then
            //         RedistributeTotalsOnAfterValidate;
            // end;
        }
    }
    //moveafter(Type; "Document No.")
    // moveafter(Description; "Line No.")
}


//Unsupported feature: Code Modification on "OnAfterGetCurrRecord".

//trigger OnAfterGetCurrRecord()
//>>>> ORIGINAL CODE:
//begin
/*
IF PurchHeader.GET("Document Type","Document No.") THEN;

DocumentTotals.PurchaseUpdateTotalsControls(
  Rec,TotalPurchaseHeader,TotalPurchaseLine,RefreshMessageEnabled,
  TotalAmountStyle,RefreshMessageText,InvDiscAmountEditable,VATAmount);
*/
//end;
//>>>> MODIFIED CODE:
//begin
/*
IF PurchHeader.GET("Document Type","Document No.") THEN;

DocumentTotals.PurchaseUpdateTotalsControls(Rec,TotalPurchaseHeader,TotalPurchaseLine,RefreshMessageEnabled,
  TotalAmountStyle,RefreshMessageText,InvDiscAmountEditable,VATAmount);
*/
//end;


//Unsupported feature: Code Modification on "OnAfterGetRecord".

//trigger OnAfterGetRecord()
//>>>> ORIGINAL CODE:
//begin
/*
ShowShortcutDimCode(ShortcutDimCode);
TypeChosen := HasTypeToFillMandatotyFields;
CLEAR(DocumentTotals);
*/
//end;
//>>>> MODIFIED CODE:
//begin
/*
ShowShortcutDimCode(ShortcutDimCode);
TypeChosen := HasTypeToFillMandatotyFields;
*/
//end;
