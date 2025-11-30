// #pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
// PageExtension 51532198 pageextension70000072 extends Navigate 
// {
//     var
//         [SecurityFiltering(Securityfilter::Filtered)]SavingAccLedgEntry: Record UnknownRecord39004287;
//         CreditAccLedgeEntry: Record UnknownRecord39004288;


//     //Unsupported feature: Code Modification on "FindRecords(PROCEDURE 2)".

//     //procedure FindRecords();
//     //Parameters and return type have not been exported.
//     //>>>> ORIGINAL CODE:
//     //begin
//         /*
//         Window.OPEN(Text002);
//         RESET;
//         DELETEALL;
//         #4..174
//           InsertIntoDocEntry(
//             DATABASE::"Detailed Cust. Ledg. Entry",0,DtldCustLedgEntry.TABLECAPTION,DtldCustLedgEntry.COUNT);
//         END;
//         IF ReminderEntry.READPERMISSION THEN BEGIN
//           ReminderEntry.RESET;
//           ReminderEntry.SETCURRENTKEY(Type,"No.");
//         #181..314
//             DATABASE::"Cost Entry",0,CostEntry.TABLECAPTION,CostEntry.COUNT);
//         END;

//         DocExists := FINDFIRST;

//         SetSource(0D,'','',0,'');
//         #321..481
//         IF UpdateForm THEN
//           UpdateFormAfterFindRecords;
//         Window.CLOSE;
//         */
//     //end;
//     //>>>> MODIFIED CODE:
//     //begin
//         /*
//         #1..177

//         #178..317
//         //Bett
//         IF SavingAccLedgEntry.READPERMISSION THEN BEGIN
//           SavingAccLedgEntry.RESET;
//           SavingAccLedgEntry.SETCURRENTKEY("Document No.","Posting Date");
//           SavingAccLedgEntry.SETFILTER("Document No.",DocNoFilter);
//           SavingAccLedgEntry.SETFILTER("Posting Date",PostingDateFilter);
//           InsertIntoDocEntry(
//             DATABASE::"Savings Ledger Entry",0,SavingAccLedgEntry.TABLECAPTION,SavingAccLedgEntry.COUNT);
//         END;

//         IF CreditAccLedgeEntry.READPERMISSION THEN BEGIN
//           CreditAccLedgeEntry.RESET;
//           CreditAccLedgeEntry.SETCURRENTKEY("Document No.","Posting Date");
//           CreditAccLedgeEntry.SETFILTER("Document No.",DocNoFilter);
//           CreditAccLedgeEntry.SETFILTER("Posting Date",PostingDateFilter);
//           InsertIntoDocEntry(
//             DATABASE::"Credit Ledger Entry",0,CreditAccLedgeEntry.TABLECAPTION,CreditAccLedgeEntry.COUNT);
//         END;

//         //Bett

//         #318..484
//         */
//     //end;


//     //Unsupported feature: Code Modification on "ShowRecords(PROCEDURE 6)".

//     //procedure ShowRecords();
//     //Parameters and return type have not been exported.
//     //>>>> ORIGINAL CODE:
//     //begin
//         /*
//         IF ItemTrackingSearch THEN
//           ItemTrackingNavigateMgt.Show("Table ID")
//         ELSE
//         #4..141
//               PAGE.RUN(0,WarrantyLedgerEntry);
//             DATABASE::"Cost Entry":
//               PAGE.RUN(0,CostEntry);
//           END;
//         */
//     //end;
//     //>>>> MODIFIED CODE:
//     //begin
//         /*
//         #1..144
//             //Bett
//             DATABASE::"Savings Ledger Entry":
//               PAGE.RUN(0,SavingAccLedgEntry);
//             DATABASE::"Credit Ledger Entry":
//               PAGE.RUN(0,CreditAccLedgeEntry);
//             //Bett
//           END;
//         *///TODO
//     //end;
// }
