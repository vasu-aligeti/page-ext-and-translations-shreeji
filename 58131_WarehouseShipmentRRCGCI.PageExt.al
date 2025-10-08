pageextension 58131 WarehouseShipmentRRCGCI extends "Warehouse Shipment"
{
    layout
    {
        addafter(General)
        {
            field(FreeText; Rec.FreeText)
            {
                ApplicationArea = all;
                MultiLine = true;
            }
        }
        addlast(General)
        {
            //404 Nachverfolgung von Buchungen im System
            field(SystemCreatedAt; rec.SystemCreatedAt)
            {
                ApplicationArea = all;
                Editable = false;
            }
            field("Created By"; GetUserID(Rec.SystemCreatedBy))
            {
                ApplicationArea = all;
                Caption = 'Created By';
                Editable = false;
            }
            //404 Nachverfolgung von Buchungen im System
        }
        addlast(Shipping)
        {
            //85 WAREHOUSE SHIPMENT (WS): Modification on Warehouse Shipment CARD
            field(desireddeliverydate; Rec.desireddeliverydate)
            {
                ApplicationArea = all;
            }
            field(TourNoRRCGCI; Rec.TourNoRRCGCI)
            {
                ApplicationArea = all;
            }
            //457
            field(Loadingsequence; Rec.Loadingsequence)
            {
                ApplicationArea = All;
            }
            //457
            field(DayofloadingRRCGCI; Rec.DayofloadingRRCGCI)
            {
                ApplicationArea = all;
            }
            field(LoadingslotRRCGCI; Rec.LoadingslotRRCGCI)
            {
                ApplicationArea = all;
            }
            field(PickupbyRRCGCI; Rec.PickupbyRRCGCI)
            {
                ApplicationArea = all;
            }
            field(FixdateRRCGCI; Rec.FixdateRRCGCI)
            {
                ApplicationArea = all;
            }
            //85 WAREHOUSE SHIPMENT (WS): Modification on Warehouse Shipment CARD
        }
        addafter(Control1901796907)
        {
            part(WarehouseShipmentFactbox; WarhouseShipmentFactboxRRCGCI)
            {
                Caption = 'Warehouse Shipment Factbox';
                SubPageLink = "No." = field("No.");
                ApplicationArea = all;
                Provider = WhseShptLines;
            }
        }
        addafter(WhseShptLines)
        {
            part(PalletSubfromRRCGCI; PalletSubfromRRCGCI)
            {
                Caption = 'Pallet Lines';
                SubPageLink = WarehouseShipmentNoRRCGCI = field("No.");
                ApplicationArea = all;
            }
        }
    }

    actions
    {
        //805
        addlast("&Shipment")
        {
            action(ChangeLog)
            {
                ApplicationArea = All;
                Image = ChangeLog;
                Caption = 'Change Log';
                Enabled = rec."No." <> '';
                trigger OnAction()
                var
                    GenFunc: Codeunit "RRCG LOG Generic Function";
                begin
                    GenFunc.OpenChangeLog(7320, 7321, rec."No.");
                end;
            }
        }
        //805
        
        //810 get individual lines from Sales Order
        addafter("Use Filters to Get Src. Docs.")
        {
            action(GetSalesLinesRRCGCI)
            {
                Caption = 'Get Sales Lines';
                ApplicationArea = All;
                Image = Sales;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    SalesLines_Page: Page SalesLinesRRCGCI;
                    PurchaseLinesRRCGCI: Record "Purchase Line";
                    SalesLines_Rec: Record "Sales Line";
                    WarehouseRequestRRCGCI: Record WarehouseRequestRRCGCI temporary;
                    RunReport: Boolean;
                    GetSourceDocumentsRRCGCI: Report "Get Source Documents";
                    WhseShipmentLines: Record "Warehouse Shipment Line";
                    CurrentFilter: Text;
                    SalesHeaderRRCGCI: Record "Sales Header";
                    PurchaseHeaderRRCGCI: Record "Purchase Header";
                    WarehouseRequest: Record "Warehouse Request";
                begin
                    RunReport := false;
                    CurrentFilter := '';
                    WarehouseRequestRRCGCI.DeleteAll();

                    SalesHeaderRRCGCI.SetRange(RunFromHeaderRRCGCI, true);
                    if SalesHeaderRRCGCI.FindSet() then
                        repeat
                            SalesHeaderRRCGCI.RunFromHeaderRRCGCI := false;
                            SalesHeaderRRCGCI.Modify();
                        until SalesHeaderRRCGCI.Next() = 0;

                    SalesLines_Rec.SetRange("Document Type", SalesLines_Rec."Document Type"::Order);
                    SalesLines_Rec.SetRange(HasWHShipmentRRCGCI, true);
                    if SalesLines_Rec.FindSet() then
                        repeat
                            SalesLines_Rec.HasWHShipmentRRCGCI := false;
                            SalesLines_Rec.CanWarehouseCreateRRCGCI := false;
                            SalesLines_Rec.Modify();
                        until SalesLines_Rec.Next() = 0;

                    WhseShipmentLines.SetRange("No.", Rec."No.");
                    if WhseShipmentLines.FindFirst() then begin
                        SalesLines_Rec.Reset();
                        SalesLines_Rec.SetRange("Document No.", WhseShipmentLines."Source No.");
                        SalesLines_Rec.SetRange("Document Type", SalesLines_Rec."Document Type"::Order);
                        SalesLines_Rec.SetFilter(IsInventoryRRCGCI, '%1', true);
                        if SalesLines_Rec.FindSet() then
                            repeat
                                SalesLines_Rec.CalcFields(QtyOnWhseRRCGCI);
                                if SalesLines_Rec."Outstanding Quantity" - SalesLines_Rec.QtyOnWhseRRCGCI > 0 then begin
                                    SalesLines_Rec.CanWarehouseCreateRRCGCI := true;
                                    SalesLines_Rec.Modify();
                                end;
                            until SalesLines_Rec.Next() = 0;
                    end;


                    Commit();
                    SalesLines_Rec.Reset();
                    SalesLines_Rec.SetRange("Document Type", SalesLines_Rec."Document Type"::Order);
                    SalesLines_Rec.SetRange(CanWarehouseCreateRRCGCI, true);
                    SalesLines_Rec.SetRange("Document No.", WhseShipmentLines."Source No.");
                    SalesLines_Rec.SetFilter(IsInventoryRRCGCI, '%1', true);
                    SalesLines_Page.LookupMode(true);
                    SalesLines_Page.SetTableView(SalesLines_Rec);
                    SalesLines_Page.SetRecord(SalesLines_Rec);
                    if SalesLines_Page.RunModal() = Action::LookupOK then begin
                        SalesLines_Page.SetSelectionFilter(SalesLines_Rec);
                        if SalesLines_Rec.FindSet() then
                            repeat
                                SalesLines_Rec.HasWHShipmentRRCGCI := true;
                                SalesLines_Rec.Modify();
                                WarehouseRequestRRCGCI.Reset();
                                WarehouseRequestRRCGCI.SetRange("Document No.", SalesLines_Rec."Document No.");
                                if not WarehouseRequestRRCGCI.FindFirst() then begin
                                    WarehouseRequestRRCGCI.Init();
                                    WarehouseRequestRRCGCI."Document No." := SalesLines_Rec."Document No.";
                                    WarehouseRequestRRCGCI."Document Type" := WarehouseRequestRRCGCI."Document Type"::Order;
                                    WarehouseRequestRRCGCI."Line No." := SalesLines_Rec."Line No.";
                                    WarehouseRequestRRCGCI.Date := Today;
                                    WarehouseRequestRRCGCI.Insert();
                                    RunReport := true;
                                end;
                            until SalesLines_Rec.Next() = 0;
                    end;
                    if RunReport then begin
                        WarehouseRequestRRCGCI.Reset();
                        if WarehouseRequestRRCGCI.FindSet() then
                            repeat
                                if CurrentFilter = '' then
                                    CurrentFilter := WarehouseRequestRRCGCI."Document No."
                                else begin
                                    if not CurrentFilter.Contains(WarehouseRequestRRCGCI."Document No.") then
                                        CurrentFilter += '|' + WarehouseRequestRRCGCI."Document No.";
                                end;
                            until WarehouseRequestRRCGCI.Next() = 0;
                        if CurrentFilter <> '' then begin

                            WarehouseRequest.SetRange("Source Document", WarehouseRequest."Source Document"::"Sales Order");
                            WarehouseRequest.SetFilter("Source No.", CurrentFilter);
                            GetSourceDocumentsRRCGCI.SetOneCreatedShptHeader(Rec);
                            GetSourceDocumentsRRCGCI.SetSkipBlocked(true);
                            GetSourceDocumentsRRCGCI.UseRequestPage(false);
                            WarehouseRequest.SetRange("Location Code", Rec."Location Code");
                            GetSourceDocumentsRRCGCI.SetTableView(WarehouseRequest);
                            GetSourceDocumentsRRCGCI.RunModal();
                        end;
                    end;
                end;
            }
        }
        //  modify(EMail)

        //810 get individual lines from Sales Order

        modify(PreviewPosting)
        {
            trigger OnBeforeAction()
            var
                ItemJournal: Record "Item Journal Line";
                ItemJrnPost: Codeunit ItemJournalPost;
            begin

                ItemJournal.Reset();
                ItemJournal.SetRange(WarehouseShipmentNoRRCGCI, Rec."No.");
                //ItemJournal.SetFilter(Quantity, '<>%1', 0);
                IF ItemJournal.FindSet() then
                    ItemJrnPost.Preview(ItemJournal);
            end;
        }

        //221 Implement Option to send Warehouse Shipment document with button to shipper
        addafter("&Print")
        {
            action(EMail)
            {
                Caption = 'Send E-Mail';
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                Image = Email;
                trigger OnAction()
                var
                    EmailObj: Codeunit "Email";
                    EmailMsg: Codeunit "Email Message";
                    WarehouseSetup: Record "Warehouse Setup";
                    EmailBody: Text;
                    WarehouseShipment: Record "Warehouse Shipment Header";
                    OutStream: OutStream;
                    TempBlob: Codeunit "Temp Blob";
                    Base64: Codeunit "Base64 Convert";
                    Base64String: Text;
                    InS: InStream;
                    RecordVariant: Variant;
                begin
                    WarehouseSetup.Get();

                    Clear(TempBlob);
                    TempBlob.CreateOutStream(OutStream);
                    WarehouseShipment.SetRange("No.", Rec."No.");
                    IF WarehouseShipment.FindFirst() then;
                    RecordVariant := WarehouseShipment;
                    Report.SaveAs(Report::WarehouseShipmentStanglag, '', ReportFormat::Pdf, OutStream, GetRecRef(RecordVariant));
                    Sleep(100);
                    TempBlob.CreateInStream(InS);
                    Base64String := Base64.ToBase64(InS);

                    EmailBody := ''; //1213
                    EmailMsg.Create(WarehouseSetup.VendorShipmentEmail, 'Subject - Warehouse Shipment', EmailBody);
                    EmailMsg.AddAttachment(StrSubstNo('Warehouse Shipment %1.pdf', Rec."No."), '', Base64String);
                    Emailobj.OpenInEditor(EmailMsg);
                end;
            }
            //221 Implement Option to send Warehouse Shipment document with button to shipper
            //312 Provide button on Warehouse Shipment to PRINT
            action(SendViaPrintNode)
            {
                Caption = 'Print WS';
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = all;
                trigger OnAction()
                var
                    WarehouseShipmentHeader: Record "Warehouse Shipment Header";
                begin
                    //TempBlobCU.CreateOutStream(OStream);
                    WarehouseShipmentHeader.SetFilter("No.", Rec."No.");
                    WarehouseShipmentHeader.FindFirst();
                    Report.RunModal(Report::WarehouseShipmentStanglagPN, true, false, WarehouseShipmentHeader);
                    //RecRef.GetTable(WarehouseShipmentHeader);
                    //Report.SaveAs(Report::WarehouseShipmentStanglag, '', ReportFormat::Pdf, OStream, RecRef);
                    //TempBlobCU.CreateInStream(Istrem);
                    //SysPrintNodeProcessSYSO.PrintPDFFile('', Base64.ToBase64(Istrem), 71842050, '', false, Sucess, StrSubstNo('Warehouse Shipment %1', Rec."No."), 1, 1);
                end;
            }
        }
        // 860 Pallet invoicing

        modify("Post and &Print")
        {
            trigger OnBeforeAction()
            var
                ItemJournal: Record "Item Journal Line";
                ItemJrnPost: Codeunit ItemJournalPost;
            begin
                //1069
                ItemJournal.Reset();
                ItemJournal.SetRange(WarehouseShipmentNoRRCGCI, Rec."No.");
                IF ItemJournal.FindSet() then
                    ItemJrnPost.Preview(ItemJournal);
                //1069
            end;
        }
        modify("P&ost Shipment")
        {
            trigger OnBeforeAction()
            var
                ItemJournal: Record "Item Journal Line";
                ItemJrnPost: Codeunit ItemJournalPost;
            begin
                //1069

                ItemJournal.Reset();
                ItemJournal.SetRange(WarehouseShipmentNoRRCGCI, Rec."No.");
                IF ItemJournal.FindSet() then
                    ItemJrnPost.Preview(ItemJournal);
                //1069
            end;
        }
        // 860 Pallet invoicing


    }
    //312 Provide button on Warehouse Shipment to PRINT B
    trigger OnAfterGetCurrRecord()
    begin
        CurrPage.PalletSubfromRRCGCI.Page.DatacaptureFromWarehouseShipment(Rec."Posting Date", Rec."No.", Rec.CustomeNoRRCGCI, 'Sales', Rec.SalesOrderNoRRCGCI);
    end;

    local procedure GetRecRef(RecVariant: Variant) RecRef: RecordRef
    begin
        if RecVariant.IsRecordRef() then
            exit(RecVariant);
        if RecVariant.IsRecord() then
            RecRef.GetTable(RecVariant);
    end;

    procedure GetUserID(USertID: Guid): Text
    var
        user: Record User;
    begin
        IF user.Get(USertID) then
            exit(user."User Name");
    end;
}