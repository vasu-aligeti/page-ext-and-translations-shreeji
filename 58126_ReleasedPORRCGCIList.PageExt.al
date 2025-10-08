pageextension 58126 ReleasedPORRCGCIList extends "Released Production Orders"
{
    layout
    {
        addafter("Routing No.")
        {
            field("Iron RRCG CI"; Rec."Iron RRCG CI")
            {
                ApplicationArea = All;
                Editable = false;
            }
            //963
            field("RRCG CI Exposure Class Desc."; Rec."RRCG CI Exposure Class Desc.")
            {
                ApplicationArea = ALl;
                Caption = 'Exposure Class Description';
            }
            //963
        }

        //710 Abmessungen der Fertigteile in Festgeplanten und Freigegebenen Aufträgen anzeigen
        addafter("Routing No.")
        {
            field(Dimensions; Rec.Dimensions)
            {
                ApplicationArea = all;
            }
        }
        //710 Abmessungen der Fertigteile in Festgeplanten und Freigegebenen Aufträgen anzeigen

        moveafter("Iron RRCG CI"; Quantity)

        addafter(Quantity)
        {
            field("Operation1 Quantity RRCG CI"; Rec."Operation1 Quantity RRCG CI")
            {
                ApplicationArea = All;
                Editable = False;
            }
            field("Operation2 Quantity RRCG CI"; Rec."Operation2 Quantity RRCG CI")
            {
                ApplicationArea = All;
                Editable = False;
            }
            //268 Add Routing info to overview of Released PROD ORDERS
            field("Remaining Qty For OP2 RRCGCI"; Rec."Remaining Qty For OP2 RRCGCI")
            {
                ApplicationArea = All;
                Editable = False;
            }
            //268 Add Routing info to overview of Released PROD ORDERS

            field("Operation34 Quantity RRCG CI"; Rec."Operation34 Quantity RRCG CI")
            {
                ApplicationArea = All;
                Editable = False;
            }
            field("Operation4 Quantity RRCG CI"; Rec."Operation4 Quantity RRCG CI")
            {
                ApplicationArea = all;
                Editable = false;
            }
            field(ScrapOP1RRCGCI; Rec.ScrapOP1RRCGCI)
            {
                ApplicationArea = all;
                Editable = false;
            }
            field(ScrapOP2RRCGCI; Rec.ScrapOP2RRCGCI)
            {
                ApplicationArea = all;
                Editable = false;
            }
            field(ScrapOP3RRCGCI; Rec.ScrapOP3RRCGCI)
            {
                ApplicationArea = all;
                Editable = false;
            }
            field(ScrapOP4RRCGCI; Rec.ScrapOP4RRCGCI)
            {
                ApplicationArea = all;
                Editable = false;
            }
            //1360 ++
            field("Tasklet remaining QTY"; Rec."Remaining Qty RRCG CI")//new
            {
                ApplicationArea = All;
                Editable = False;
            }
            //1360 --
            field("Finished Qty RRCG CI"; Rec."Finished Qty RRCG CI")
            {
                ApplicationArea = All;
                Editable = False;
                Visible = false;
            }
            //278 Add QTY SCRAP to Line part & overview (calc. flowfield) commit
            field(ScrapQuantityRRCGCI; Rec.ScrapQuantityRRCGCI)
            {
                ApplicationArea = all;
                Editable = false;
            }
            //278 Add QTY SCRAP to Line part & overview (calc. flowfield) commit
        }
        addafter("Due Date")
        {
            field("Customer Name RRCGCI"; Rec."Customer Name RRCGCI")
            {
                ApplicationArea = All;
                Editable = False;
            }
            field("Sales Order No. RRCGCI"; Rec."Sales Order No. RRCGCI")
            {
                ApplicationArea = All;
                Editable = False;
            }
            field("Mixture No. RRCG CI"; Rec."Mixture No. RRCG CI")
            {
                ApplicationArea = All;
                Editable = False;
            }
            field("Total Volume dm3 RRCG CI"; Rec."Total Volume dm3 RRCG CI")
            {
                ApplicationArea = All;
                Editable = False;
            }
            field("Quantity RRCGCI"; Rec."Quantity Forms RRCGCI")
            {
                ApplicationArea = All;
                Importance = Promoted;
                Editable = false;
            }
            field("DM3 Pro RRCG CI"; Rec."DM3 Pro RRCG CI")
            {
                ApplicationArea = All;
                Editable = False;
            }
            field("Volume dm3 RRCGCI"; Rec."Volume dm3 RRCGCI")
            {
                ApplicationArea = All;
                Editable = False;
            }
        }
        addlast(Control1)
        {
            field("RRCG CI Type"; Rec."RRCG CI Type")
            {
                ApplicationArea = all;
            }
        }
        modify("Assigned User ID")
        {
            Visible = false;
        }
        modify(Status)
        {
            Visible = false;
        }
        modify("Search Description")
        {
            Visible = false;
        }

        addlast(factboxes)
        {
            part(ItemFactBox; ItemFactBoxRRCGCI)
            {
                ApplicationArea = all;
                SubPageLink = "No." = FIELD("No.");
            }
        }
        addlast(Control1)
        {
            //1200 ++           

            field(BinonshopfloorNewRRCGCI; Rec.BinonshopfloorNewRRCGCI)
            {
                ApplicationArea = all;
            }
            //1200  --
            field(UsageformRRCGCI; Rec.UsageformRRCGCI)
            {
                ApplicationArea = all;
            }
            //751
            field(FormActiontoProcessRRCGCI; rec.FormActiontoProcessRRCGCI)
            {
                ApplicationArea = all;
                Editable = false;
            }
            //751
        }
        //754
        addbefore("Due Date")
        {
            field(LastOP2PostingDateRRCGCI; rec.LastOP2PostingDateRRCGCI)
            {
                ApplicationArea = all;
                Editable = false;
            }
        }
        //754
        //1177
        addlast(content)
        {
            part(KVSDMSIntegrationClientPart; KVSDMSIntegrationClient)
            {
                Visible = KVSDMSPagePartVisible;
                Caption = 'ELO';
                ApplicationArea = All;
            }
        }
        addfirst(factboxes)
        {
            part(KVSDMSIntegrationClient; KVSDMSIntegrationClient)
            {
                Visible = KVSDMSFactBoxVisible;
                Caption = 'ELO';
                ApplicationArea = All;
            }
        }
        //1177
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
            //263 Provide button on ProdOrders to print "SO REPORT without Prices"
            //344 Prod Order - delete multiple orders at once
            action(Deleteall)
            {
                Caption = 'Delete multiple orders';
                Image = Delete;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                trigger OnAction()
                var
                    ProductionOrder: Record "Production Order";
                    DeleteConfirm: Label 'Do you want to delete selected Orders ?';
                begin
                    IF Confirm(DeleteConfirm, false) = true then begin
                        CurrPage.SetSelectionFilter(ProductionOrder);
                        IF ProductionOrder.FindSet() then
                            repeat
                                ProductionOrder.Delete(true);
                            until ProductionOrder.Next() = 0;
                    end;
                end;
            }
            //344 Prod Order - delete multiple orders at once

            //751
            action(RebuildFormOnShopFloor)
            {
                Caption = 'Statusänderung: Umbau';//755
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
                Caption = 'Statusänderung: Entfernen';//755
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
            /* action(SendFormtoCarpenter)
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
            } */ //755
            action(Done)
            {
                Caption = 'Statusänderung: Abgeschlossen'; //755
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
        //248 Provide PRINT ITEM LABEL button on all Production Order Varations
    }

    views
    {
        addfirst
        {
            //268 Add Routing info to overview of Released PROD ORDERS
            view(AddFromVSC)
            {
                Caption = 'OP2 Completed';
                Filters = where("Remaining Qty For OP2 RRCGCI" = filter(<= 0));
                SharedLayout = false;
            }
            //388 Validate "Remaining Quantity" on Released Prod Orders overview
            view(AddFromVSC1)
            {
                Caption = 'Remaining QTY Filter';
                //1360 ++
                Filters = where("Remaining Qty RRCG CI" = filter(<= 0));
                //1360 --
                SharedLayout = false;
            }
            //268 Add Routing info to overview of Released PROD ORDERS
            //388 Validate "Remaining Quantity" on Released Prod Orders overview
        }
    }
    // trigger OnOpenPage()
    // var
    //     PO: Record "Production Order";
    // begin
    //     if PO.FindSet() then
    //         repeat
    //             PO.CalcFields("Finished Qty RRCG CI");
    //             PO.CalcFields("Operation2 RRCG CI");
    //             if Rec."Remaining Qty RRCG CI" <> PO.Quantity - PO."Operation2 Quantity RRCG CI" then begin
    //                 PO."Remaining Qty For OP2 RRCGCI" := PO.Quantity - PO."Operation2 Quantity RRCG CI";
    //                 PO.Modify();
    //             end;
    //             if Rec."Remaining Qty RRCG CI" <> PO.Quantity - PO."Finished Qty RRCG CI" then begin
    //                 PO."Remaining Qty RRCG CI" := PO.Quantity - PO."Finished Qty RRCG CI";
    //                 // PO."Remaining Qty For OP2 RRCGCI" := PO.Quantity - PO."Operation2 Quantity RRCG CI";
    //                 PO.Modify();
    //             end;
    //         until PO.Next() = 0;
    // end;
    //360 Prod Orders | change defaul sorting to DESCENDING
    trigger OnOpenPage()
    begin
        Rec.SetCurrentKey(Status, "No.");
        Rec.Ascending(false);
        //1177
        KVSDMSFactBoxVisible := KVSDMSConnect.IsGuiActive(CurrPage.ObjectId(false), KVSDMSICModeEnum::factbox);
        KVSDMSPagePartVisible := KVSDMSConnect.IsGuiActive(CurrPage.ObjectId(false), KVSDMSICModeEnum::pagepart);
        //1177
    end;
    //360 Prod Orders | change defaul sorting to DESCENDING
    //1177
    trigger OnAfterGetCurrRecord()
    begin
        if KVSDMSFactBoxVisible then
            CurrPage.KVSDMSIntegrationClient.Page.SetContext(CurrPage.ObjectId(false), Rec);
        if KVSDMSPagePartVisible then
            CurrPage.KVSDMSIntegrationClientPart.Page.SetContext(CurrPage.ObjectId(false), Rec);
    end;
    //1177
    //1177
    var
        KVSDMSConnect: Codeunit KVSDMSConnect;
        KVSDMSICModeEnum: Enum KVSDMSICMode;
        KVSDMSFactBoxVisible: Boolean;
        KVSDMSPagePartVisible: Boolean;
    //1177
}
