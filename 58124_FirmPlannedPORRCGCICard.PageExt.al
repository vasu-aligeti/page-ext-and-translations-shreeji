pageextension 58124 FirmPlannedPORRCGCI extends "Firm Planned Prod. Order"
{
    layout
    {
        addlast(General)
        {
            //291 bring date from Firm Planned Card to overview
            field("Status RRCGCI"; Rec."Status RRCGCI")
            {
                ApplicationArea = All;
                Importance = Promoted;
            }
            field(CarpenterRRCGCI; Rec.CarpenterRRCGCI)
            {
                ApplicationArea = all;
                Importance = Promoted;
            }
            //291 bring date from Firm Planned Card to overview
            //1049
            field(FormworkproductionRRCGCI; Rec.FormworkproductionRRCGCI)
            {
                ApplicationArea = all;
                Importance = Promoted;
            }
            //1049
            field(ManufacturedAccordingTo; Rec.ManufacturedAccordingTo)
            {
                ApplicationArea = all;
                Importance = Promoted;
            }
            //25 Field addition on the Firm planned and the released production orders
            field("Send to Prepration RRCGCI"; Rec."Send to Prepration RRCGCI")
            {
                ApplicationArea = All;
                Importance = Promoted;
            }
            field("Done on the RRCGCI"; Rec."Done on the RRCGCI")
            {
                ApplicationArea = All;
                Importance = Promoted;
            }
            field("Quantity RRCGCI"; Rec."Quantity Forms RRCGCI")
            {
                ApplicationArea = All;
                Importance = Promoted;
            }
            //25 Field addition on the Firm planned and the released production orders
            field("Iron RRCG CI"; Rec."Iron RRCG CI")
            {
                ApplicationArea = All;
                Importance = Promoted;
                Editable = false;
            }
            field("BIN RRCG CI"; Rec."BIN RRCG CI")
            {
                ApplicationArea = All;
                Importance = Promoted;
            }
            // ++  817 Show bin on shop floor in firm planned production order Added By Dhruv
            //1200 SP changes ++           
            // -- 817 Show bin on shop floor in firm planned production order

            //1200 ++ 22/01/2025
            field(BinonshopfloorNewRRCGCI; Rec.BinonshopfloorNewRRCGCI)
            {
                ApplicationArea = all;
                Editable = false;
                trigger OnAssistEdit()
                var
                    BinOnShopFloorPage: page "Select Options";
                    BinonSopFloorRec: Record BinOnShopFloorOptionsRRCGCI;
                    ItemRec: Record Item;
                begin


                    if BinonSopFloorRec.FindSet() then
                        repeat
                            if Rec.BinonshopfloorNewRRCGCI.Contains(BinonSopFloorRec.Options) then
                                BinonSopFloorRec.BooleanOptions := true
                            else
                                BinonSopFloorRec.BooleanOptions := false;
                            BinonSopFloorRec.Modify();
                        until BinonSopFloorRec.Next() = 0;
                    Commit();

                    BinonSopFloorRec.Reset();
                    BinOnShopFloorPage.LookupMode(true);
                    BinOnShopFloorPage.SetRecord(BinonSopFloorRec);
                    BinOnShopFloorPage.SetTableView(BinonSopFloorRec);
                    if binonshopfloorPage.RunModal() = Action::LookupOK then begin
                        rec.BinonshopfloorNewRRCGCI := '';

                        BinonSopFloorRec.SetRange(BooleanOptions, true);
                        if BinonSopFloorRec.FindSet() then begin
                            repeat
                                if not rec.BinonshopfloorNewRRCGCI.Contains(BinonSopFloorRec.Options) then begin
                                    if rec.BinonshopfloorNewRRCGCI = '' then
                                        rec.BinonshopfloorNewRRCGCI := BinonSopFloorRec.Options
                                    else
                                        rec.BinonshopfloorNewRRCGCI := rec.BinonshopfloorNewRRCGCI + '|' + BinonSopFloorRec.Options;
                                end;
                            until BinonSopFloorRec.Next() = 0;
                        end;
                    end;

                    // ItemRec.SetRange("No.", Rec."Source No.");
                    // if ItemRec.FindFirst() then
                    //     ItemRec.BinOnShopFloorFirmPlanned := Rec.BinonshopfloorNewRRCGCI;
                    // ItemRec.Modify();
                end;
            }
            //1200 -- 22/01/2025

            //750
            field(UsageformRRCGCI; Rec.UsageformRRCGCI)
            {
                ApplicationArea = All;
                Importance = Promoted;
            }
            //750

            //820 ++ Add a new field Vorangegangener on
            field(PreviousItemRRCGCI; Rec.PreviousItemRRCGCI)
            {
                ApplicationArea = All;
                Editable = true;
            }
            //820 -- Add a new field Vorangegangener on
            //1178
            field("Sales Order No. RRCGCI"; Rec."Sales Order No. RRCGCI")
            {
                ApplicationArea = All;
                Editable = false;
                Importance = Additional;
            }
            //1178
        }
        modify("Bin Code")
        {
            trigger OnAfterValidate()
            var
                ProdOrder: Record "Production Order";
                ProductionOrder: Record "Production Order";
                //299 Masroor 20/01/25 ++
                ProdOrderLine: Record "Prod. Order Line";
                ReservationEntry: Record "Reservation Entry";
                ReservEngineMgt: Codeunit "Reservation Engine Mgt.";
                HasReservation: Boolean;
                //299 Masroor 20/02/25 --
                ChangeLogEntries: Record "Change Log Entry";
                Counter: Integer;
                LanguangeId: Integer;
            //299 Masroor 20/02/25 --
            //299 Masroor 20/01/25 --
            begin
                if (Rec."Bin Code" <> xRec."Bin Code") and (Rec."Bin Code" <> '') then begin
                    //299 Masroor 20/01/25 ++
                    HasReservation := false;
                    if not Rec.BinCodeInsertedRRCGCI then
                        Rec.BinCodeInsertedRRCGCI := true;
                    //299 Masroor 20/02/25 ++
                    Rec.Modify();
                    //299 Masroor 20/02/25 --
                    ProdOrderLine.SetRange("Prod. Order No.", Rec."No.");
                    ProdOrderLine.SetRange(Status, Rec.Status);
                    //299 Masroor 20/02/25 ++
                    if ProdOrderLine.FindFirst() then begin
                        //299 Masroor 20/02/25 --
                        ReservationEntry.SetRange("Source ID", Rec."No.");
                        ReservationEntry.SetRange("Source Prod. Order Line", ProdOrderLine."Line No.");
                        ReservationEntry.SetRange("Reservation Status", ReservationEntry."Reservation Status"::Reservation);
                        if ReservationEntry.FindSet() then
                            repeat
                                ReservationEntry.TestField("Reservation Status", ReservationEntry."Reservation Status"::Reservation);
                                ReservationEntry.TestField("Disallow Cancellation", false);
                                ReservEngineMgt.CancelReservation(ReservationEntry);
                                HasReservation := true;
                            until ReservationEntry.Next() = 0;
                        //299 Masroor 20/01/25 --
                        Commit();
                        ProdOrder.SETRANGE(Status, Rec.Status);
                        ProdOrder.SETRANGE("No.", Rec."No.");
                        REPORT.RunModal(REPORT::"Refresh Production Order", false, true, ProdOrder);
                    end;
                    //299 Masroor 20/01/25 ++
                    if HasReservation then
                        AutoReserveRRCGCI(ProdOrderLine);
                    //299 Masroor 20/02/25 ++
                    if Rec."Sales Order No. RRCGCI" <> '' then begin
                        //299 Masroor 20/02/25 --
                        ProductionOrder.SetFilter("Sales Order No. RRCGCI", Rec."Sales Order No. RRCGCI");
                        //299 Masroor 20/01/25 --
                        ProductionOrder.SetRange(Status, ProductionOrder.Status::"Firm Planned");
                        ProductionOrder.SetFilter("No.", '<>%1', Rec."No.");
                        ProductionOrder.SetRange(BinCodeInsertedRRCGCI, false);
                        if ProductionOrder.FindSet() then
                            repeat
                                //299 Masroor 20/01/25 ++
                                HasReservation := false;
                                if ProductionOrder."Bin Code" <> Rec."Bin Code" then begin
                                    //299 Masroor 20/01/25 --
                                    ProductionOrder."Bin Code" := Rec."Bin Code";
                                    if not ProductionOrder.BinCodeInsertedRRCGCI then
                                        ProductionOrder.BinCodeInsertedRRCGCI := true;
                                    ProductionOrder.Modify();
                                    //299 Masroor 20/01/25 ++
                                    ProdOrderLine.Reset();
                                    ProdOrderLine.SetRange("Prod. Order No.", ProductionOrder."No.");
                                    ProdOrderLine.SetRange(Status, ProductionOrder.Status);
                                    if ProdOrderLine.FindFirst() then begin
                                        ReservationEntry.Reset();
                                        ReservationEntry.SetRange("Source ID", ProductionOrder."No.");
                                        ReservationEntry.SetRange("Source Prod. Order Line", ProdOrderLine."Line No.");
                                        ReservationEntry.SetRange("Reservation Status", ReservationEntry."Reservation Status"::Reservation);
                                        if ReservationEntry.FindSet() then
                                            repeat
                                                ReservationEntry.TestField("Reservation Status", ReservationEntry."Reservation Status"::Reservation);
                                                ReservationEntry.TestField("Disallow Cancellation", false);
                                                ReservEngineMgt.CancelReservation(ReservationEntry);
                                                HasReservation := true;
                                            until ReservationEntry.Next() = 0;
                                        //299 Masroor 20/01/25 --
                                        Commit();
                                        ProdOrder.SETRANGE(Status, ProductionOrder.Status);
                                        ProdOrder.SETRANGE("No.", ProductionOrder."No.");
                                        REPORT.RunModal(REPORT::"Refresh Production Order", false, true, ProdOrder);
                                        //299 Masroor 20/01/25 ++
                                        if HasReservation then
                                            AutoReserveRRCGCI(ProdOrderLine);
                                        //299 Masroor 20/01/25 --
                                    end;
                                end;
                            // end;
                            until ProductionOrder.Next() = 0;
                    end;
                end;
                CurrPage.Update(false);
            end;
        }
        addlast(factboxes)
        {
            part(ItemFactBox; ItemFactBoxRRCGCI)
            {
                ApplicationArea = all;
                SubPageLink = "No." = FIELD("No.");
            }
        }
    }

    actions
    {
        addlast("&Print")
        {
            //1130 ++
            action(LaufzettelRRCGCI2)
            {
                Caption = 'Laufzettel';
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                ApplicationArea = all;
                trigger OnAction()
                var
                    ProdOrder: Record "Production Order";
                begin
                    ProdOrder.SetRange("No.", Rec."No.");
                    ProdOrder.SetRange(Status, Rec.Status);
                    if ProdOrder.FindFirst() then
                        Report.Run(Report::LaufzettelRRCGCI, true, false, ProdOrder);
                end;
            }
            action(PrintReport2)
            {
                ApplicationArea = All;
                Caption = 'Druck Planungsordner VA';//directly goes for print both the reports.
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;
                Image = Report;

                trigger OnAction()
                var
                    ProdOrder: Record "Production Order";
                begin
                    ProdOrder.SetRange("No.", Rec."No.");
                    if ProdOrder.FindFirst() then
                        Report.RunModal(Report::FirmPlannedProdOrderRRCGCI, true, false, ProdOrder);
                end;
            }

            action(Display2)
            {
                ApplicationArea = All;
                Caption = 'Download Planungsordner VA';//seperately prints both the reports
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;
                Image = PrintReport;
                trigger OnAction()
                var
                    TempBlob_lRec: Codeunit "Temp Blob";
                    TempBlob_lRec1: Codeunit "Temp Blob";
                    Out: OutStream;
                    RecRef: RecordRef;
                    Out1: OutStream;
                    RecRef1: RecordRef;
                    FileManagement_lCdu: Codeunit "File Management";
                    ProdOrder_Rec: Record "Production Order";
                    ProdOrder_Rec1: Record "Production Order";
                    ProdOrder_Rec2: Record "Production Order";
                    FileName: Text;
                begin
                    Rec.CalcFields(LastusedonSalesOrderNoRRCGCI);
                    if Dialog.Confirm('Do You Want To Download the Report - Planungsübersicht VA ..? ' + Rec."No.", true) then begin
                        ProdOrder_Rec1.Reset();
                        ProdOrder_Rec1.SetRange("No.", Rec."No.");
                        if ProdOrder_Rec1.FindFirst() then begin
                            RecRef.GetTable(ProdOrder_Rec1);
                            TempBlob_lRec.CreateOutStream(Out);
                            REPORT.SAVEAS(58163, '', REPORTFORMAT::Pdf, Out, RecRef);
                            FileName := 'Planungsübersicht VA_' + Rec."No." + '.pdf';
                            FileManagement_lCdu.BLOBExport(TempBlob_lRec, STRSUBSTNO(FileName), TRUE);
                        end;
                    end;

                    if Dialog.Confirm('Do you want to download the Report - PRODUKTIONSLAUFZETTEL ..? ' + Rec."No.", true) then begin   //  2nd report download
                        ProdOrder_Rec2.Reset;
                        ProdOrder_Rec2.SetRange(Status, Rec.Status::"Firm Planned");
                        ProdOrder_Rec2.SetRange(LastusedonSalesOrderNoRRCGCI, Rec.LastusedonSalesOrderNoRRCGCI);
                        if ProdOrder_Rec2.FindSet() then
                            repeat
                                Clear(TempBlob_lRec1);
                                Clear(Out1);
                                TempBlob_lRec1.CreateOutStream(Out1);
                                RecRef1.GetTable(ProdOrder_Rec2);
                                REPORT.SAVEAS(58122, '', REPORTFORMAT::Pdf, Out1, RecRef1);
                                FileName := 'PRODUKTIONSLAUFZETTEL_' + ProdOrder_Rec."No." + '.pdf';
                                FileManagement_lCdu.BLOBExport(TempBlob_lRec1, STRSUBSTNO(FileName), TRUE);
                            until ProdOrder_Rec2.Next() = 0;
                    end;
                end;
            }
            //1130 --



            action(SOconfirmationwithoutprices)
            {
                Caption = 'Send order confirmation without prices';
                Image = Report;
                Promoted = true;
                ApplicationArea = all;
                PromotedCategory = Report;
                trigger OnAction()
                var
                    SalesHeader: Record "Sales Header";
                begin
                    //483++
                    // ReservationEntry.SetRange("Source ID", Rec."No.");
                    // ReservationEntry.SetRange("Source Type", Database::"Prod. Order Line");
                    // IF ReservationEntry.FindFirst() then begin
                    //     ReservationEntryFilter.SetRange("Entry No.", ReservationEntry."Entry No.");
                    //     ReservationEntryFilter.SetRange("Source Type", Database::"Sales Line");
                    //     if ReservationEntryFilter.FindFirst() then begin
                    SalesHeader.SetRange("No.", rec."Sales Order No. RRCGCI");
                    Report.RunModal(Report::SalesOrderWithoutPriceStanglag, true, false, SalesHeader);
                    //     end;
                    // end;
                    //483--
                end;
            }

            action(FirmPalnnedProdOrders)
            {
                Caption = 'Report Firm Planned Prod. Orders';
                Image = Report;
                Promoted = true;
                ApplicationArea = all;
                PromotedCategory = Report;
                trigger OnAction()
                var
                    ProductionOrder: Record "Production Order";
                begin
                    ProductionOrder.SetRange("No.", Rec."No.");
                    Report.RunModal(Report::FirmplannedproOrder, true, false, ProductionOrder);
                end;
            }
            //263 Provide button on ProdOrders to print "SO REPORT without Prices"
            //387 Changes for "Laufzettel" Report on FIRM PLANNED PROD ORDER
            action(FirmPalnnedProdOrderSalesorder)
            {
                Caption = 'Firm Planned Prod. Orders With SO';
                Image = Report;
                Promoted = true;
                ApplicationArea = all;
                PromotedCategory = Report;
                trigger OnAction()
                var
                    Production: Record "Production Order";
                begin
                    Production.SetRange("Sales Order No. RRCGCI", Rec."Sales Order No. RRCGCI");
                    Report.RunModal(Report::FirmplannedproOrdersoRRCGCI, true, false, Production);
                end;
            }
            //387 Changes for "Laufzettel" Report on FIRM PLANNED PROD ORDER
        }
        //263 Provide button on ProdOrders to print "SO REPORT without Prices"
        //238 Activate change log for PRODUCTION ORDERS + provide button to view it
        addbefore("Change &Status")
        {
            action(LogEntriesDetails)
            {
                Caption = 'Change Log';
                ApplicationArea = All;
                Image = ChangeLog;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    ChangeLogEntry: Record "Change Log Entry";
                begin
                    ChangeLogEntry.SetFilter("Primary Key Field 2 Value", Rec."No.");
                    if ChangeLogEntry.FindSet() then begin
                        Page.Run(Page::"Change Log Entries", ChangeLogEntry);
                    end;
                end;
            }
        }
        //238 Activate change log for PRODUCTION ORDERS + provide button to view it
        addlast(processing)
        {
            //248 Provide PRINT ITEM LABEL button on all Production Order Varations
            action(Itemllabel)
            {
                Caption = 'Print Item Label';
                Image = Report;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                trigger OnAction()
                var
                    ItemLableSO: Report LabelStanglagSOV2RRCG;
                begin
                    //1253
                    ItemLableSO.PassRecFromProductionOrderConfigPage(Rec.Quantity, Rec."Source No.", Rec."No.", true, false);//1253
                    ItemLableSO.RunModal();
                    //1253
                end;
            }
            //248 Provide PRINT ITEM LABEL button on all Production Order Varations
            //364 Provide option to print item labels for all items in SO (but on Production order)
            action(printitemlabelsforcarpente)
            {
                Caption = 'Print item labels for carpente';
                Image = Report;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                trigger OnAction()
                var
                    //ItemLableSO: Report LabelStanglagRRCGFirmPlannSO;
                    ItemLableSO: Report LabelStanglagSOV2RRCG;
                    generalLedgerSetup: Record "General Ledger Setup";
                begin
                    //1253
                    IF Rec."Sales Order No. RRCGCI" = '' then
                        Error('Sales Order No. Not Found.');
                    ItemLableSO.PassRecFromSOConfigPage(Rec."Sales Order No. RRCGCI", Rec."No.", false);//1253 
                    ItemLableSO.RunModal();
                    //1253
                    // ItemLableSO.PassRecFromSOConfigPage(Rec."Sales Order No. RRCGCI", Rec."No.");//1253
                    // ItemLableSO.Run();  //952
                end;
            }
            //364 Provide option to print item labels for all items in SO (but on Production order)
        }

        //364
    }
    //299 Masroor 20/01/25 ++
    procedure AutoReserveRRCGCI(ProdOrderLineRRCGCI: Record "Prod. Order Line")
    var
        Item: Record Item;
        ReservMgt: Codeunit "Reservation Management";
        ConfirmManagement: Codeunit "Confirm Management";
        QtyToReserve: Decimal;
        QtyToReserveBase: Decimal;
        FullAutoReservation: Boolean;
    begin
        QtyToReserve := ProdOrderLineRRCGCI.Quantity;
        QtyToReserveBase := ProdOrderLineRRCGCI.Quantity;
        if QtyToReserveBase <> 0 then begin
            ProdOrderLineRRCGCI.TestField("Due Date");
            ReservMgt.SetReservSource(ProdOrderLineRRCGCI);
            ReservMgt.AutoReserve(FullAutoReservation, '', ProdOrderLineRRCGCI."Due Date", QtyToReserve, QtyToReserveBase);
        end;
    end;
    //299 Masroor 20/01/25 --
}