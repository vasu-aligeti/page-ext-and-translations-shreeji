pageextension 58100 RRCGCIItemCard extends "Item Card"
{
    layout
    {
        addlast(Item)
        {
            field(AddtionalCharge; Rec.AddtionalChargeRRCGCI)
            {
                ApplicationArea = all;
                Caption = 'Add Line before on Reports'; //1512
                ToolTip = 'This is linked to ADO 1512.';//1512
            }
            field(PalletRRCGCI; Rec.PalletRRCGCI)
            {
                ApplicationArea = all;
            }
            field(PalletTypeRRCGCI; Rec.PalletTypeRRCGCI)
            {
                ApplicationArea = all;
            }
        }
        //1304 ++
        modify("Unit Volume")
        {
            Editable = false;
        }
        //1304 --
        addbefore(InventoryGrp)
        {
            group(Specification)
            {
                //CaptionML = ENU = 'Specification', DEU = 'Spezifikation';
                Caption = 'Specification';
                field(ParentCategory; Rec."RRCG CI Parent Category")
                {
                    ApplicationArea = all;
                    //CaptionML = ENU = 'Item Category', DEU = 'Artikelkategorie';
                    TableRelation = "Item Category".Code where("Parent Category" = field("RRCG CI Def. Sales Item Cat."));
                    trigger OnValidate()
                    begin
                        //if rec."RRCG CI Parent Category" = '' then begin
                        //Rec."RRCG CI Parent Category" := xRec."RRCG CI Parent Category";
                        //end else begin
                        //if ItemCategoryRec.Get(rec."RRCG CI Parent Category") then begin
                        //Rec."RRCG CI Item Category" := '';
                        //end else
                        //Error('Kategorie existiert nicht');
                        //end;
                    end;
                }
                //44 Fill out DIMENSION for ITEM CATEGORY
                field("RRCG CI Parent Category Desc."; Rec."RRCG CI Parent Category Desc.")
                {
                    ApplicationArea = all;
                    //CaptionML = ENU = 'Item Category Description', DEU = 'Artikelkategorie Beschreibung';
                    Editable = false;
                    Visible = false;
                }
                field("RRCG CI Category"; Rec."RRCG CI Item Category")
                {
                    ApplicationArea = all;
                    //CaptionML = ENU = 'Item Type', DEU = 'Gegenstandsart';
                    TableRelation = "Item Category".Code where("Parent Category" = field("RRCG CI Parent Category"));
                }
                field("RRCG CI Item Category Desc."; Rec."RRCG CI Item Category Desc.")
                {
                    ApplicationArea = all;
                    //CaptionML = ENU = 'Item Type Description', DEU = 'Gegenstandsart Beschreibung';
                    Editable = false;
                    Visible = false;
                }
                //149 ITEM CARD: show Description for mixure nr. (not code)
                field("RRCG CI Item Mixture No."; Rec."RRCG CI Item Mixture No.")
                {
                    ApplicationArea = all;
                    //CaptionML = ENU = 'Mixture No.', DEU = 'Mischungsnr.';
                    //Enabled = IsEnabled;
                    Importance = Promoted;
                }
                //149 ITEM CARD: show Description for mixure nr. (not code)
                // 38 Mixure selection by items is not working anymore

                //field(ItemSurface; rec."RRCG CI Surface")
                //{
                //ApplicationArea = all;
                //CaptionML = ENU = 'Surface', DEU = 'Oberfläche';
                //Enabled = IsEnabled;
                //}

                field("RRCG CI Surface Desc."; rec."RRCG CI Surface Desc.")
                {
                    ApplicationArea = all;
                    //CaptionML = ENU = 'Surface Description', DEU = 'Oberflächenbeschreibung';
                    Importance = Promoted;
                }
                //field(ItemEdges; Rec."RRCG CI Edges")
                //{
                //ApplicationArea = all;
                //CaptionML = ENU = 'Edges', DEU = 'Kanten';
                //Enabled = IsEnabled;
                //TableRelation = "RRCG CI Options".Code where("Option Type" = const(Edges), Status = const(true));

                //}

                field("RRCG CI Edges Desc."; Rec."RRCG CI Edges Desc.")
                {
                    ApplicationArea = all;
                    //CaptionML = ENU = 'Edge Description', DEU = 'Kantenbeschreibung';
                }
                //field(ItemComplexity; Rec."RRCG CI Complexity")
                //{
                //ApplicationArea = all;
                //CaptionML = ENU = 'Complexity', DEU = 'Komplexität';
                //Enabled = IsEnabled;
                //TableRelation = "RRCG CI Options".Code where("Option Type" = const(Complexity), Status = const(true));
                //}

                field("RRCG CI Complexity Desc."; Rec."RRCG CI Complexity Desc.")
                {
                    ApplicationArea = all;
                    //CaptionML = ENU = 'Complexity Description', DEU = 'Komplexität Beschreibung';
                }

                //field(ItemConcreteGrade; Rec."RRCG CI Concrete Grade")
                //{
                //ApplicationArea = all;
                //CaptionML = ENU = 'Concrete grade', DEU = 'Betongüte';
                //Enabled = IsEnabled;
                //TableRelation = "RRCG CI Options".Code where("Option Type" = const("Concrete Grade"), Status = const(true));

                //}
                field("RRCG CI Concrete Grade Desc."; Rec."RRCG CI Concrete Grade Desc.")
                {
                    ApplicationArea = all;
                    //CaptionML = ENU = 'Concrete grade Description', DEU = 'Betongüte Beschreibung';
                }

                //field("RRCG CI Exposure Class"; Rec."RRCG CI Exposure Class")
                //{
                //ApplicationArea = all;
                //CaptionML = ENU = 'Exposure class', DEU = 'Expositionsklasse';
                //TableRelation = "RRCG CI Options".Code where("Option Type" = const("Exposure Class"), Status = const(true));
                //}

                field("RRCG CI Exposure Class Desc."; Rec."RRCG CI Exposure Class Desc.")
                {
                    ApplicationArea = all;
                    //CaptionML = ENU = 'Exposure Class Description', DEU = 'Expositionsklasse Beschreibung';
                }
                //field(ExposedClass; Rec."RRCG CI Exposed Concrete Class")
                //{
                //ApplicationArea = all;
                //Enabled = IsEnabled;
                //CaptionML = ENU = 'Exposed Concrete Class', DEU = 'Sichtbetonklasse';
                //TableRelation = "RRCG CI Options".Code where("Option Type" = const("Exposed Concrete Class"), Status = const(true));

                //}
                field("RRCG CI Expsed Cont Cls Desc."; Rec."RRCG CI Expsed Cont Cls Desc.")
                {
                    ApplicationArea = all;
                    //CaptionML = ENU = 'Exposed Concrete Description', DEU = 'Sichtbetonklasse Beschreibung';
                }
                //field(Reinforcement; Rec."RRCG CI Reinforcement")
                //{
                //ApplicationArea = all;
                //CaptionML = ENU = 'Reinforcement', DEU = 'Armierung';

                //}
                field("RRCG CI Reinforcement Desc."; Rec."RRCG CI Reinforcement Desc.")
                {
                    ApplicationArea = all;
                    //CaptionML = ENU = 'Reinforcement Description', DEU = 'Armierung Beschreibung';
                }
                field(FreeText; rec."RRCG CI Free Text")
                {
                    ApplicationArea = all;
                    MultiLine = true;
                    AssistEdit = true;
                    // CaptionML = ENU = 'Free Text', DEU = 'Freier Text';
                    trigger OnAssistEdit()
                    begin
                        Message(rec."RRCG CI Free Text");
                    end;
                }
                field(Dimensions; Rec."RRCG CI Dimension")
                {
                    ApplicationArea = all;
                    //CaptionML = ENU = 'Dimensions (cm)', DEU = 'Abmessungen (cm)';
                    Importance = Promoted;
                }
                field(FittingPc; rec."RRCG CI Fitting Pc")
                {
                    ApplicationArea = all;
                    //CaptionML = ENU = 'Fitting Pieces', DEU = 'Passstück';
                    //TableRelation = "RRCG CI Options".Code where("Option Type" = const("Fitting Piece"), Status = const(true));
                }
                //field("RRCG CI Fitting Pc Desc."; Rec."RRCG CI Fitting Pc Desc.")
                //{
                //ApplicationArea = all;
                //CaptionML = ENU = 'Fitting Pieces Description', DEU = 'Passstück Beschreibung';
                //Editable = false;
                //Visible = false;
                //}
                //100ITEM CARD: change max. char of TYPE field COMMIT
                field("RRCG CI Type"; rec."RRCG CI Type")
                {
                    ApplicationArea = all;
                    //CaptionML = ENU = 'Type', DEU = 'Typbezeichnung';
                }
                //100 ITEM CARD: change max. char of TYPE field COMMIT
                //224 Required field WEIGHT on ITEM CARD

                //1304 ++
                // field("RRCG CI Weight"; Rec."RRCG CI Weight")
                // {
                //     ApplicationArea = all;
                //     ShowMandatory = true;
                //     BlankZero = true;
                //     //CaptionML = ENU = 'Weight (kg)', DEU = 'Gewicht (kg)';
                // }
                // //224 Required field WEIGHT on ITEM CARD
                // field("RRCG CI Volume"; Rec."RRCG CI Volume")
                // {
                //     ApplicationArea = all;
                //     //CaptionML = ENU = 'Volume (dm3)', DEU = 'Volumen (dm3)';
                //     Editable = false;
                //     DecimalPlaces = 5;
                // }
                //1304 --

                field(AdditionalText; AdditionalText)
                {
                    ApplicationArea = all;
                    Caption = 'Select Additional Text';
                    TableRelation = "RRCG CI Options".Code where("Option Type" = const("Additional Text"), Status = const(true));
                    trigger OnValidate()
                    var
                        Options: Record "RRCG CI Options";
                    begin
                        if Options.Get(OptionType::"Additional Text", AdditionalText) then
                            if Rec."RRCG CI Additional Text" <> '' then begin
                                if not Rec."RRCG CI Additional Text".Contains(Options.Description) then
                                    Rec."RRCG CI Additional Text" := Rec."RRCG CI Additional Text" + '\' + Options.Description;
                                Rec.AddtionalCode := Rec.AddtionalCode + '|' + Options.Code;
                            end else begin
                                Rec."RRCG CI Additional Text" := Options.Description;
                                Rec.AddtionalCode := Options.Code;
                            end;
                        AdditionalText := '';
                    end;
                }
                field("RRCG CI Additional Text"; Rec."RRCG CI Additional Text")
                {
                    //CaptionML = ENU = 'Additional Text', DEU = 'Zusatztext';
                    ApplicationArea = all;
                    Editable = false;
                    MultiLine = true;
                }
                field(ClearAdditionText; ClearAdditionText)
                {
                    //CaptionML = ENU = 'Clear Additional Text', DEU = 'Löschen Sie zusätzlichen Text';
                    Caption = 'Clear Additional Text';
                    ApplicationArea = all;
                    trigger OnValidate()
                    begin
                        Rec."RRCG CI Additional Text" := '';
                        Rec.AddtionalCode := '';
                        ClearAdditionText := false;
                    end;
                }
                //866
                field(PriceRRCGCI; Rec.PriceRRCGCI)
                {
                    ApplicationArea = All;
                }
                //866

            }
        }

        addafter("Vendor No.")
        {
            field("RRCG CI Vendor Name"; Rec."RRCG CI Vendor Name")
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Vendor Name', DEU = 'Anbietername';
                Importance = Promoted;
                Editable = false;
            }
        }
        addafter("Vendor Item No.")
        {
            field(VendorPurchaseCostRRCGI; Rec.VendorPurchaseCostRRCGI)
            {
                ApplicationArea = all;
                //CaptionML = ENU = 'Vendor Purchase Cost', DEU = 'EK-Preis';
            }
        }
        //39 Purchase Unit Price injection to price table
        modify("Item Category Code")
        {
            Visible = true;
        }
        modify("Vendor No.")
        {
            Importance = Standard;
            trigger OnAfterValidate()
            begin
                Rec.CalcFields("RRCG CI Vendor Name");
            end;
        }

        addafter("Production BOM No.")
        {
            //295 Add Production BOM description on item card
            field(ProductionBOMDesRRCGCI; Rec.ProductionBOMDesRRCGCI)
            {
                ApplicationArea = all;
            }
            //295 Add Production BOM description on item card
            //252 Post additional cost on production order committed
            field(AdditionalCostRRCGCI; Rec.AdditionalCostRRCGCI)
            {
                ApplicationArea = all;
            }
            //252 Post additional cost on production order committed
            // 29 Additional cost calculation
            //252 Post additional cost on production order committed
            field(RRCGCIDiscountedUnitPrice; Rec.RRCGCIDiscountedUnitPrice)
            {
                ApplicationArea = all;
            }
            //252 Post additional cost on production order committed
            //29 Additional cost calculation
            field(LastusedonSalesOrderNoRRCGCI; Rec.LastusedonSalesOrderNoRRCGCI)
            {
                ApplicationArea = all;
                trigger OnDrillDown()
                var
                    SalesHeader: Record "Sales Header";
                begin
                    SalesHeader.SetRange("No.", Rec.LastusedonSalesOrderNoRRCGCI);
                    Page.Run(Page::"Sales Order", SalesHeader);
                end;
            }
        }
        //837 Optimisation Invoicing - item card
        addafter(Specification)
        {
            part(AddOnChargesRRCGCI; AddOnChargesRRCGCI)
            {
                Caption = 'Add on charges';
                ApplicationArea = all;
                SubPageLink = No = field("No.");
                UpdatePropagation = Both;
                Editable = IsItemPosted;
            }
        }
        //837 Optimisation Invoicing - item card
    }

    actions
    {
        addlast(processing)
        {
            action(CreateBom)
            {
                ApplicationArea = all;
                Caption = 'Create BOM';
                Promoted = true;
                PromotedCategory = Process;
                Image = BOM;
                trigger OnAction()
                var
                    ProductionBOMHeader: Record "Production BOM Header";
                    ProductionBOMline: Record "Production BOM Line";
                    Item: Record Item;
                    BomCreated: Label 'Production Bom Created %1';
                begin
                    //1232 ++
                    if item.Get(Rec."No.") then
                        if item.Blocked = true then
                            Error('Der Artikel ist gesperrt und kann nicht verwendet werden.(ADO1232)');
                    //1232 --


                    Item.SetRange(Description, Rec."RRCG CI Item Mixture No.");
                    IF Item.FindFirst() then;

                    ProductionBOMHeader.Init();
                    ProductionBOMHeader.validate(Description, Rec."RRCG CI Item Mixture No.");
                    ProductionBOMHeader.Insert(true);
                    ProductionBOMHeader.validate("Unit of Measure Code", 'STK');
                    ProductionBOMHeader.CreatedItem := true;
                    ProductionBOMHeader.Modify();

                    ProductionBOMline.Init();
                    ProductionBOMline."Production BOM No." := ProductionBOMHeader."No.";
                    ProductionBOMline."Line No." := 10000;
                    ProductionBOMline.validate(Type, ProductionBOMline.Type::Item);
                    ProductionBOMline.Validate("No.", Item."No.");

                    // ProductionBOMline.validate("Quantity per", Rec."RRCG CI Volume");
                    //1304 
                    ProductionBOMline.validate("Quantity per", Rec."Unit Volume");
                    //1304 

                    ProductionBOMline.validate("Unit of Measure Code", 'DM3');
                    ProductionBOMline.validate("Routing Link Code", 'BETONIEREN');
                    ProductionBOMline.Insert();
                    Message(BomCreated, ProductionBOMHeader."No.");
                    Rec."Production BOM No." := ProductionBOMHeader."No.";
                end;
            }
            //805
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
                    GenFunc.OpenChangeLog(27, rec."No.");
                end;
            }
            //805
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        Rec.CalcFields(ProductionBOMDesRRCGCI);
    end;
    //866
    trigger OnAfterGetRecord()
    var
        SalesInvLine: Record "Sales Invoice Line";
    begin
        updateAutoCalculateRRCGCI();
        //837 ++
        SalesInvLine.SetFilter(SalesInvLine."Posting Date", '>=%1', DMY2DATE(8, 5, 2024));
        SalesInvLine.SetRange(SalesInvLine.Type, SalesInvLine.Type::Item);
        SalesInvLine.SetRange(SalesInvLine."No.", Rec."No.");
        if SalesInvLine.FindFirst() then
            IsItemPosted := false
        else
            IsItemPosted := true;
        //837 --
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        //updateAutoCalculateRRCGCI();
        //exit(true);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        //updateAutoCalculateRRCGCI();
    end;
    //866

    trigger OnOpenPage();
    var
        userSetup: Record "User Setup";
        SalesInvLine: Record "Sales Invoice Line";
    begin
        //Cooomented JP21122022 and Parant category only sales no need modify now
        /*
        // IsEnabled := false;
        //if UserPermission.Issuper(UserSecurityId()) then
        IsEnabled := true;
        CatelogRec.Get();
        Rec."RRCG CI Def. Sales Item Cat." := CatelogRec."RRCG CI Sales Item Category";
        IF Rec."No." <> '' then
            Rec.Modify();
        //GetVendorPurchasePrice();
        */
        //379 Änderungen an 2xx.xxx Artikeln nur für bestimmte Benutzer zulassen
        if (CopyStr(Rec."No.", 1, 1) = '2') then begin
            if userSetup.Get(UserId) then begin
                if Not userSetup.ItemModified2xRRCGCI then
                    CurrPage.Editable(false);
            end;
        end;
        //379 Änderungen an 2xx.xxx Artikeln nur für bestimmte Benutzer zulassen
        //837 ++
        SalesInvLine.SetFilter(SalesInvLine."Posting Date", '>=%1', DMY2DATE(8, 5, 2024));
        SalesInvLine.SetRange(SalesInvLine.Type, SalesInvLine.Type::Item);
        SalesInvLine.SetRange(SalesInvLine."No.", Rec."No.");
        if SalesInvLine.FindFirst() then
            IsItemPosted := false
        else
            IsItemPosted := true;
        //837 --
    end;

    var
        AdditionalText: Text;
        OptionType: Enum "RRCG CI Option Types";
        ClearAdditionText: Boolean;
        IsItemPosted: Boolean;
    //_______________________________________________________________________________________________________________
    local procedure SetItemName()
    var
        ItemCategoryRec: Record "Item Category";
        OptionsRec: Record "RRCG CI Options";
        TempText: Text;
    begin
        TempText := '';
        if ItemCategoryRec.Get(rec."RRCG CI Item Category") then
            TempText := ItemCategoryRec.Description;

        if OptionsRec.get(OptionType::Surface, rec."RRCG CI Surface") then
            if TempText = '' then begin
                TempText := OptionsRec.Description;
            end else
                TempText := TempText + ' ' + OptionsRec.Description;

        Rec.Description := TempText;
    end;
    //_______________________________________________________________________________________________________________

    //_______________________________________________________________________________________________________________

    /*
        local procedure GetVendorPurchasePrice()
        var
            PriceListLine: Record "Price List Line";
            CatelogSetupRec: Record "Nonstock Item Setup";
        begin
            VendorPurchaseCost := 0;
            if rec."Vendor No." <> '' then begin
                CatelogSetupRec.Get();
                if CatelogSetupRec."RRCG CI Default Vendor No." = rec."Vendor No." then begin
                    PriceListLine.SetCurrentKey("Starting Date");
                    PriceListLine.SetAscending("Starting Date", false);
                    PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
                    PriceListLine.SetRange("Asset No.", rec."No.");
                    PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::Vendor);
                    PriceListLine.SetRange("Source No.", rec."Vendor No.");
                    PriceListLine.SetRange("Unit of Measure Code", rec."Base Unit of Measure");
                    if PriceListLine.FindFirst() then begin
                        VendorPurchaseCost := PriceListLine."Direct Unit Cost";
                    end;
                end;
            end;
        end;
        */
    //866
    //932

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        updateAutoCalculateRRCGCI();
    end;

    procedure updateAutoCalculateRRCGCI()
    var
        AddOnChargesRRCGCI: Record AddOnChargesRRCGCI;
    begin
        If (rec."No." <> '') and (Rec.ManualPriceChangeRRCGCI) then begin
            AddOnChargesRRCGCI.SetRange(No, rec."No.");
            AddOnChargesRRCGCI.CalcSums(TotalAmount);
            rec."Unit Price" := Rec.PriceRRCGCI + AddOnChargesRRCGCI.TotalAmount;
            Rec.Modify() //940
        end;
    end;
    //866
    //932
}