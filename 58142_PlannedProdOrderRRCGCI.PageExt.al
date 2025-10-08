pageextension 58142 PlannedProductionOrderRRCGCI extends "Planned Production Order"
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
        }
        //248 Provide PRINT ITEM LABEL button on all Production Order Varations
        addlast(processing)
        {
            //263 Provide button on ProdOrders to print "SO REPORT without Prices"
            action(SOconfirmationwithoutprices)
            {
                Caption = 'Send order confirmation without prices';
                Image = Report;
                Promoted = true;
                ApplicationArea = all;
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
    }
}