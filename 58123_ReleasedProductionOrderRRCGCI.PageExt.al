pageextension 58123 ReleasedPORRCGCI extends "Released Production Order"
{
    layout
    {
        addlast(General)
        {
            //25 Field addition on the Firm planned and the released production orders
            field("Status RRCGCI"; Rec."Status RRCGCI")
            {
                ApplicationArea = All;
                Importance = Promoted;
            }
            //25 Field addition on the Firm planned and the released production orders
            field(CarpenterRRCGCI; Rec.CarpenterRRCGCI)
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
            //1200 SP changes ++           
            field(BinonshopfloorNewRRCGCI; Rec.BinonshopfloorNewRRCGCI)
            {
                ApplicationArea = all;
                Editable = false;
                trigger OnAssistEdit()
                var
                    BinOnShopFloorPage: page "Select Options";
                    BinonSopFloorRec: Record BinOnShopFloorOptionsRRCGCI;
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
                end;
            }
            //1200 -- 22/01/2025

            field(UsageformRRCGCI; Rec.UsageformRRCGCI)
            {
                ApplicationArea = All;
                Importance = Promoted;
            }
            //809 Remaining Quantity in production order commit
            /*
            field("Remaining Qty RRCG CI"; Rec."Remaining Qty RRCG CI")
            {
                ApplicationArea = all;
                Importance = Promoted;
            }
            */
            //751
            //809 Remaining Quantity in production order Commit
            field(FormActiontoProcessRRCGCI; rec.FormActiontoProcessRRCGCI)
            {
                ApplicationArea = all;
                Importance = Promoted;
            }
            //751

            //820 ++ Add a new field Vorangegangener on
            field(PreviousItemRRCGCI; Rec.PreviousItemRRCGCI)
            {
                ApplicationArea = All;
                Editable = false;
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
        //248 Provide PRINT ITEM LABEL button on all Production Order Varations
        addlast(processing)
        {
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
                    ItemLableSO.PassRecFromProductionOrderConfigPage(Rec.Quantity, Rec."Source No.", Rec."No.", true, false);//1253
                    ItemLableSO.RunModal();
                end;
            }

            //263 Provide button on ProdOrders to print "SO REPORT without Prices"
            action(SOconfirmationwithoutprices)
            {
                Caption = 'Send order confirmation without prices';
                Image = Report;
                Promoted = true;
                ApplicationArea = all;
                PromotedCategory = Report;
                trigger OnAction()
                var
                    ReservationEntry: Record "Reservation Entry";
                    ReservationEntryFilter: Record "Reservation Entry";
                    SalesHeader: Record "Sales Header";
                begin
                    ReservationEntry.SetRange("Source ID", Rec."No.");
                    ReservationEntry.SetRange("Source Type", Database::"Prod. Order Line");
                    IF ReservationEntry.FindFirst() then begin
                        ReservationEntryFilter.SetRange("Entry No.", ReservationEntry."Entry No.");
                        ReservationEntryFilter.SetRange("Source Type", Database::"Sales Line");
                        if ReservationEntryFilter.FindFirst() then begin
                            SalesHeader.SetRange("No.", ReservationEntryFilter."Source ID");
                            Report.RunModal(Report::SalesOrderWithoutPriceStanglag, true, false, SalesHeader);
                        end;
                    end;
                end;
            }
            //751
            action(RebuildFormOnShopFloor)
            {
                Caption = 'Status: Rebuild form on shop floor';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                Image = Allocations;
                trigger OnAction()
                var
                    ProductionOrder: Record "Production Order";
                begin
                    ProductionOrder.Reset();
                    CurrPage.SetSelectionFilter(ProductionOrder);
                    IF ProductionOrder.FindSet() then
                        repeat
                            if (ProductionOrder.FormActiontoProcessRRCGCI <> ProductionOrder.FormActiontoProcessRRCGCI::" ") or (ProductionOrder.FormActiontoProcessRRCGCI = ProductionOrder.FormActiontoProcessRRCGCI::" ") then begin
                                ProductionOrder.FormActiontoProcessRRCGCI := ProductionOrder.FormActiontoProcessRRCGCI::Umbau;
                                ProductionOrder.Modify();
                            end;
                        until ProductionOrder.Next() = 0;
                end;
            }
            action(RemoveFormfromShopFloor)
            {
                Caption = 'Status: Remove form from shop floor';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                Image = Allocations;
                trigger OnAction()
                var
                    ProductionOrder: Record "Production Order";
                begin
                    ProductionOrder.Reset();
                    CurrPage.SetSelectionFilter(ProductionOrder);
                    IF ProductionOrder.FindSet() then
                        repeat
                            if (ProductionOrder.FormActiontoProcessRRCGCI <> ProductionOrder.FormActiontoProcessRRCGCI::" ") or (ProductionOrder.FormActiontoProcessRRCGCI = ProductionOrder.FormActiontoProcessRRCGCI::" ") then begin
                                ProductionOrder.FormActiontoProcessRRCGCI := ProductionOrder.FormActiontoProcessRRCGCI::Entfernen;
                                ProductionOrder.Modify();
                            end;
                        until ProductionOrder.Next() = 0;
                end;
            }
            /*
            action(SendFormtoCarpenter)
            {
                Caption = 'Status: Send form to carpenter';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                Image = Allocations;
                trigger OnAction()
                var
                    ProductionOrder: Record "Production Order";
                begin
                    ProductionOrder.Reset();
                    CurrPage.SetSelectionFilter(ProductionOrder);
                    IF ProductionOrder.FindSet() then
                        repeat
                            if (ProductionOrder.FormActiontoProcessRRCGCI <> ProductionOrder.FormActiontoProcessRRCGCI::" ") or (ProductionOrder.FormActiontoProcessRRCGCI = ProductionOrder.FormActiontoProcessRRCGCI::" ") then begin
                                ProductionOrder.FormActiontoProcessRRCGCI := ProductionOrder.FormActiontoProcessRRCGCI::"Send form to carpenter";
                                ProductionOrder.Modify();
                            end;
                        until ProductionOrder.Next() = 0;
                end;
            }
            */
            action(Done)
            {
                Caption = 'Status: Done';
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                Image = Allocations;
                trigger OnAction()
                var
                    ProductionOrder: Record "Production Order";
                begin
                    ProductionOrder.Reset();
                    CurrPage.SetSelectionFilter(ProductionOrder);
                    IF ProductionOrder.FindSet() then
                        repeat
                            if (ProductionOrder.FormActiontoProcessRRCGCI <> ProductionOrder.FormActiontoProcessRRCGCI::" ") or (ProductionOrder.FormActiontoProcessRRCGCI = ProductionOrder.FormActiontoProcessRRCGCI::" ") then begin
                                ProductionOrder.FormActiontoProcessRRCGCI := ProductionOrder.FormActiontoProcessRRCGCI::Abgeschlossen;
                                ProductionOrder.Modify();
                            end;
                        until ProductionOrder.Next() = 0;
                end;
            }
            //751
        }
        //263 Provide button on ProdOrders to print "SO REPORT without Prices"
        //248 Provide PRINT ITEM LABEL button on all Production Order Varations
    }
}