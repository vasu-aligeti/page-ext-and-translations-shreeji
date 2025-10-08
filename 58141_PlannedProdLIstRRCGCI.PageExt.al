pageextension 58141 PlannedProductionOrdersRRCGCI extends "Planned Production Orders"
{
    layout
    {
        addlast(Control1)
        {
            //260 data no shown on production overviews
            field("Sales Order No. RRCGCI"; Rec."Sales Order No. RRCGCI")
            {
                ApplicationArea = all;
            }
            field("Customer Name RRCGCI"; Rec."Customer Name RRCGCI")
            {
                ApplicationArea = all;
            }
            field("Mixture No. RRCG CI"; Rec."Mixture No. RRCG CI")
            {
                ApplicationArea = all;
            }
            //260 data no shown on production overviews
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
    {   //238 Activate change log for PRODUCTION ORDERS + provide button to view it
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

            //248 Provide PRINT ITEM LABEL button on all Production Order Varations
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
        }
        //263 Provide button on ProdOrders to print "SO REPORT without Prices"
        //301 Statusänderung gleichzeitig für mehrere FAs
        addafter("Change &Status")
        {
            action(SelectallChangeStatus)
            {
                ApplicationArea = all;
                Caption = 'Change Status all';
                Promoted = true;
                PromotedCategory = Process;
                Image = SelectMore;
                Visible = false;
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
    end;
    //360 Prod Orders | change defaul sorting to DESCENDING
}