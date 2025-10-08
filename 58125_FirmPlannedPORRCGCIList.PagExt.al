pageextension 58125 FirmPlannedPORRCGCIList extends "Firm Planned Prod. Orders"
{
    layout
    {
        addafter("No.")
        {
            //482
            field(LastusedonSalesOrderNoRRCGCI; Rec.LastusedonSalesOrderNoRRCGCI)
            {
                ApplicationArea = all;
            }
            //482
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
        addafter("Due Date")
        {
            field("Customer Name RRCGCI"; Rec."Customer Name RRCGCI")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("Sales Order No. RRCGCI"; Rec."Sales Order No. RRCGCI")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("Mixture No. RRCG CI"; Rec."Mixture No. RRCG CI")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("Volume dm3 RRCGCI"; Rec."Volume dm3 RRCGCI")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("Complexity Level RRCGCI"; Rec."Complexity Level RRCGCI")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("EUR Sales Order Total RRCGCI"; Rec."EUR Sales Order Total RRCGCI")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("EUR Item Total"; Rec."EUR Item Total")
            {
                ApplicationArea = All;
                Editable = false;
            }
            //25 Field addition on the Firm planned and the released production orders
            field("Quantity Forms RRCGCI"; Rec."Quantity Forms RRCGCI")
            {
                ApplicationArea = All;
                Editable = false;
            }
            // field(BinonshopfloorNewRRCGCI; Rec.BinonshopfloorNewRRCGCI)
            // {
            //     ApplicationArea = All;
            //     Editable = false;
            // }//1200
            field("Responsible Workder RRCGCI"; Rec."Responsible Workder RRCGCI")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("Send to Prepration RRCGCI"; Rec."Send to Prepration RRCGCI")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("Done on the RRCGCI"; Rec."Done on the RRCGCI")
            {
                ApplicationArea = All;
                Importance = Promoted;
                Editable = false;
            }
            //25 Field addition on the Firm planned and the released production orders
            field("BIN RRCG CI"; Rec."BIN RRCG CI")
            {
                ApplicationArea = All;
                Importance = Promoted;
                Editable = false;
            }
            field("Status RRCGCI"; Rec."Status RRCGCI")
            {
                ApplicationArea = All;
                Importance = Promoted;
            }
            field(CarpenterRRCGCI; Rec.CarpenterRRCGCI)
            {
                ApplicationArea = all;
            }
        }
        addlast(Control1)
        {
            field("RRCG CI Type"; Rec."RRCG CI Type")
            {
                ApplicationArea = all;
            }
            //750
            field(UsageformRRCGCI; Rec.UsageformRRCGCI)
            {
                ApplicationArea = All;
                Importance = Promoted;
            }
            //750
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
        addbefore("Change &Status")
        {
            //238 Activate change log for PRODUCTION ORDERS + provide button to view it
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
        }
        //248 Provide PRINT ITEM LABEL button on all Production Order Varations
        //301 Statusänderung gleichzeitig für mehrere FAs
        addafter("Change &Status")
        {
            action(SelectallChangeStatus)
            {
                ApplicationArea = all;
                Caption = 'Change Status all';
                Promoted = true;
                PromotedCategory = Process;
                Visible = false;
                Image = SelectMore;
                trigger OnAction()
                var
                    ChangeStatusForm: Page "Change Status on Prod. Order";
                    NewPostingDate: Date;
                    NewUpdateUnitCost: Boolean;
                    NewStatus: Enum "Production Order Status";
                    ProdOrderStatusManagement: Codeunit "Prod. Order Status Management";
                    Tex001labl: Label 'Status %1 has been changed to with status %2.';
                begin
                    ChangeStatusForm.Set(Rec);
                    IF ChangeStatusForm.RUNMODAL = ACTION::Yes THEN BEGIN
                        ChangeStatusForm.ReturnPostingInfo(NewStatus, NewPostingDate, NewUpdateUnitCost);
                    end;
                    Commit();
                    Rec.FindFirst();
                    IF Rec.FindSet() then
                        repeat
                            ProdOrderStatusManagement.ChangeProdOrderStatus(Rec, NewStatus, NewPostingDate, NewUpdateUnitCost);
                            COMMIT;
                        until Rec.Next() = 0;
                    Rec.FindFirst();
                    Message(Tex001labl, Rec.Status, NewStatus);
                end;
            }

            action(SelectedChangeStatus)
            {
                ApplicationArea = all;
                Caption = 'Select multiple orders';
                Promoted = true;
                PromotedCategory = Process;
                Image = SelectEntries;
                trigger OnAction()
                var
                    ChangeStatusForm: Page "Change Status on Prod. Order";
                    NewPostingDate: Date;
                    NewUpdateUnitCost: Boolean;
                    NewStatus: Enum "Production Order Status";
                    ProductionOrder: Record "Production Order";
                    ProdOrderStatusManagement: Codeunit "Prod. Order Status Management";
                    Tex001labl: Label 'Status %1 has been changed to with status %2.';
                begin
                    CurrPage.SetSelectionFilter(ProductionOrder);
                    ChangeStatusForm.Set(Rec);
                    IF ChangeStatusForm.RUNMODAL = ACTION::Yes THEN BEGIN
                        ChangeStatusForm.ReturnPostingInfo(NewStatus, NewPostingDate, NewUpdateUnitCost);

                        Commit();
                        IF ProductionOrder.FindSet() then
                            repeat
                                ProdOrderStatusManagement.ChangeProdOrderStatus(ProductionOrder, NewStatus, NewPostingDate, NewUpdateUnitCost);
                                COMMIT;
                            until ProductionOrder.Next() = 0;
                        Message(Tex001labl, rec.Status, NewStatus);
                    end;
                end;
            }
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
        }
        //301 Statusänderung gleichzeitig für mehrere FAs
    }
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
    var
        ProdOrder: Record "Production Order";
    begin
        ProdOrder.SetRange("Firm Planned Order No.", Rec."Firm Planned Order No.");
        if ProdOrder.FindFirst() then;
        if KVSDMSFactBoxVisible then
            CurrPage.KVSDMSIntegrationClient.Page.SetContext(CurrPage.ObjectId(false), ProdOrder);
        if KVSDMSPagePartVisible then
            CurrPage.KVSDMSIntegrationClientPart.Page.SetContext(CurrPage.ObjectId(false), ProdOrder);
    end;
    //1177
    //1177
    var
        KVSDMSConnect: Codeunit KVSDMSConnect;
        KVSDMSICModeEnum: Enum KVSDMSICMode;
        KVSDMSFactBoxVisible: Boolean;
        KVSDMSPagePartVisible: Boolean;
    //1156
}