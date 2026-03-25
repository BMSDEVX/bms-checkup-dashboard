unit CheckupMedicalFormUnit;

interface

uses
  Windows,OneStopServiceDMU, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Menus,
   dxSkinsDefaultPainters, StdCtrls, cxButtons, ExtCtrls,
  JvExControls, JvNavigationPane, cxControls, cxContainer, cxEdit, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, DB,
  cxDBData, cxLabel, cxTextEdit, cxBlobEdit, cxMemo, cxDropDownEdit,
  cxGridLevel, cxGridCardView, cxGridDBCardView, cxGridCustomLayoutView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, cxGroupBox, cxSplitter, cxPC,
  dxLayoutcxEditAdapters, dxLayoutContainer, cxCurrencyEdit, cxDBEdit,
  dxLayoutControl, DBClient, cxDBLookupComboBox, cxMaskEdit, cxLookupEdit,
  cxDBLookupEdit, cxCheckBox, cxRadioGroup, cxButtonEdit, math,
  dxLayoutControlAdapters, cxGridCustomPopupMenu, cxGridPopupMenu, cxNavigator,
  cxCalendar, Rtti, BMSApplicationUtil, printers, ImgList, siComp, siLangRT
  ,ApplicationLanguageModuleUnit, JvComponentBase, JvFormPlacement,
  siauto, dxBarBuiltInMenu, cxImageList, dxDateRanges,HOSxPDMU,
  dxScrollbarAnnotations ;

{$RTTI EXPLICIT METHODS(DefaultMethodRttiVisibility) FIELDS(DefaultFieldRttiVisibility) PROPERTIES(DefaultPropertyRttiVisibility)}
type
  TCheckupMedicalForm = class(TForm)
    JvNavPanelHeader1: TJvNavPanelHeader;
    Panel1: TPanel;
    CloseButton: TcxButton;
    PanelInform: TPanel;
    cxSplitter1: TcxSplitter;
    MedProgramCDs: TClientDataSet;
    MedProgrameDS: TDataSource;
    MedicalCDS: TClientDataSet;
    MedicalDS: TDataSource;
    SaveButton: TcxButton;
    ProgramNonDrugCDS: TClientDataSet;
    ProgramNonDrugDS: TDataSource;
    cxPageControl2: TcxPageControl;
    cxTabSheet4: TcxTabSheet;
    ScreenGroup: TcxGroupBox;
    dxLayoutControl1: TdxLayoutControl;
    dxLayoutGroup1: TdxLayoutGroup;
    cxTabSheet5: TcxTabSheet;
    dxLayoutControl2Group_Root: TdxLayoutGroup;
    dxLayoutControl2: TdxLayoutControl;
    cxDBTextEdit1: TcxDBTextEdit;
    dxLayoutControl2Item2: TdxLayoutItem;
    cxDBTextEdit2: TcxDBTextEdit;
    dxLayoutControl2Item4: TdxLayoutItem;
    dxLayoutControl2Group1: TdxLayoutGroup;
    cxDBCheckBox3: TcxDBCheckBox;
    dxLayoutControl2Item5: TdxLayoutItem;
    cxDBTextEdit3: TcxDBTextEdit;
    dxLayoutControl2Item6: TdxLayoutItem;
    dxLayoutControl2Group3: TdxLayoutGroup;
    dxLayoutControl2Item9: TdxLayoutItem;
    cxDBTextEdit4: TcxDBTextEdit;
    dxLayoutControl2Item10: TdxLayoutItem;
    cxDBCheckBox6: TcxDBCheckBox;
    dxLayoutControl2Group7: TdxLayoutGroup;
    dxLayoutControl2Item12: TdxLayoutItem;
    cxDBCheckBox8: TcxDBCheckBox;
    dxLayoutControl2Item15: TdxLayoutItem;
    cxDBCheckBox11: TcxDBCheckBox;
    dxLayoutControl2Item17: TdxLayoutItem;
    cxDBTextEdit5: TcxDBTextEdit;
    dxLayoutControl2Group11: TdxLayoutGroup;
    dxLayoutControl2Group13: TdxLayoutGroup;
    dxLayoutControl1Item1: TdxLayoutItem;
    cxDBCheckBox13: TcxDBCheckBox;
    dxLayoutControl1Item12: TdxLayoutItem;
    cxDBTextEdit6: TcxDBTextEdit;
    dxLayoutControl1Item13: TdxLayoutItem;
    cxDBTextEdit7: TcxDBTextEdit;
    dxLayoutControl1Item14: TdxLayoutItem;
    cxDBCheckBox14: TcxDBCheckBox;
    dxLayoutControl1Item15: TdxLayoutItem;
    cxDBTextEdit8: TcxDBTextEdit;
    dxLayoutControl1Item16: TdxLayoutItem;
    cxDBCheckBox15: TcxDBCheckBox;
    dxLayoutControl1Item17: TdxLayoutItem;
    cxDBCheckBox16: TcxDBCheckBox;
    dxLayoutControl1Item18: TdxLayoutItem;
    cxDBTextEdit9: TcxDBTextEdit;
    dxLayoutControl1Group3: TdxLayoutGroup;
    dxLayoutControl1Group4: TdxLayoutGroup;
    dxLayoutControl1Group5: TdxLayoutGroup;
    dxLayoutControl1Group6: TdxLayoutGroup;
    dxLayoutControl1Group7: TdxLayoutGroup;
    dxLayoutControl1Group8: TdxLayoutGroup;
    dxLayoutControl1Group9: TdxLayoutGroup;
    cxDBCheckBox20: TcxDBCheckBox;
    dxLayoutControl2Item18: TdxLayoutItem;
    cxDBTextEdit15: TcxDBTextEdit;
    dxLayoutControl2Item19: TdxLayoutItem;
    dxLayoutControl2Group4: TdxLayoutGroup;
    dxLayoutControl2Item21: TdxLayoutItem;
    cxDBTextEdit16: TcxDBTextEdit;
    dxLayoutControl2Group15: TdxLayoutGroup;
    ScreenCDS: TClientDataSet;
    ScreenDS: TDataSource;
    ProgDetailTypeCDS: TClientDataSet;
    ProgDetailTypeDS: TDataSource;
    dxLayoutControl1Item19: TdxLayoutItem;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    checkupOVSTCDS: TClientDataSet;
    checkupOVSTDS: TDataSource;
    visitStatusCDS: TClientDataSet;
    visitStatusDS: TDataSource;
    cxButton7: TcxButton;
    RPatientCDS: TClientDataSet;
    RPatientDS: TDataSource;
    cxDBLookupComboBox2: TcxDBLookupComboBox;
    dxLayoutControl1Item21: TdxLayoutItem;
    dxLayoutControl1Group11: TdxLayoutGroup;
    PopupMenu1: TPopupMenu;
    visit1: TMenuItem;
    cxTabSheet1: TcxTabSheet;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    cxGrid1DBTableView1Column4: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    cxTabSheet2: TcxTabSheet;
    cxGroupBox1: TcxGroupBox;
    cxTabSheet3: TcxTabSheet;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    Visit2: TMenuItem;
    cxDBCheckBox12: TcxDBCheckBox;
    dxLayoutControl2Item22: TdxLayoutItem;
    dxLayoutControl2Group16: TdxLayoutGroup;
    cxDBCurrencyEdit9: TcxDBCurrencyEdit;
    dxLayoutControl2Item16: TdxLayoutItem;
    dxLayoutControl2Group18: TdxLayoutGroup;
    cxLabel3: TcxLabel;
    dxLayoutControl2Item24: TdxLayoutItem;
    dxLayoutControl2Group17: TdxLayoutGroup;
    cxDBLookupComboBox3: TcxDBLookupComboBox;
    dxLayoutControl2Item23: TdxLayoutItem;
    cxDBCheckBox26: TcxDBCheckBox;
    dxLayoutControl2Item25: TdxLayoutItem;
    dxLayoutControl2Group19: TdxLayoutGroup;
    cxDBTextEdit21: TcxDBTextEdit;
    dxLayoutControl2Item26: TdxLayoutItem;
    dxLayoutControl2Group20: TdxLayoutGroup;
    cxGrid4DBTableView1: TcxGridDBTableView;
    cxGrid4Level1: TcxGridLevel;
    cxGrid4: TcxGrid;
    dxLayoutControl2Item27: TdxLayoutItem;
    dxLayoutControl2Group21: TdxLayoutGroup;
    dxLayoutControl2Group22: TdxLayoutGroup;
    dxLayoutControl2Group9: TdxLayoutGroup;
    cxGrid4DBTableView1Column1: TcxGridDBColumn;
    cxGrid4DBTableView1Column2: TcxGridDBColumn;
    cxGrid4DBTableView1Column3: TcxGridDBColumn;
    ScreenOtherListCDS: TClientDataSet;
    ScreenOtherListDS: TDataSource;
    ScreenOtherCDS: TClientDataSet;
    ScreenOtherDS: TDataSource;
    dxLayoutControl1Group12: TdxLayoutGroup;
    cxDBCheckBox27: TcxDBCheckBox;
    dxLayoutControl2Item28: TdxLayoutItem;
    cxDBTextEdit22: TcxDBTextEdit;
    dxLayoutControl2Item29: TdxLayoutItem;
    dxLayoutControl2Group14: TdxLayoutGroup;
    dxLayoutControl2Group12: TdxLayoutGroup;
    cxDBCheckBox28: TcxDBCheckBox;
    dxLayoutControl2Item30: TdxLayoutItem;
    cxDBTextEdit23: TcxDBTextEdit;
    dxLayoutControl2Item31: TdxLayoutItem;
    cxGrid5DBTableView1: TcxGridDBTableView;
    cxGrid5Level1: TcxGridLevel;
    cxGrid5: TcxGrid;
    dxLayoutControl2Item32: TdxLayoutItem;
    cxGrid5DBTableView1Column1: TcxGridDBColumn;
    cxGrid5DBTableView1Column2: TcxGridDBColumn;
    cxGrid5DBTableView1Column3: TcxGridDBColumn;
    ScreenCheckCDS: TClientDataSet;
    ScreenCheckDS: TDataSource;
    PageControlPackage: TcxPageControl;
    cxTabSheet7: TcxTabSheet;
    cxTabSheet8: TcxTabSheet;
    cxGrid6: TcxGrid;
    cxGridDBTableView3: TcxGridDBTableView;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridDBColumn12: TcxGridDBColumn;
    cxGridDBColumn13: TcxGridDBColumn;
    cxGridDBColumn14: TcxGridDBColumn;
    cxGridDBColumn15: TcxGridDBColumn;
    cxGridDBColumn16: TcxGridDBColumn;
    cxGridDBColumn17: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    dxLayoutControl2Group27: TdxLayoutGroup;
    ScreenCheckTypeCDS: TClientDataSet;
    ScreenCheckTypeDS: TDataSource;
    ThootTabSheet: TcxTabSheet;
    EyeTabSheet: TcxTabSheet;
    EarTabSheet: TcxTabSheet;
    cxDBDateEdit1: TcxDBDateEdit;
    dxLayoutControl1Item24: TdxLayoutItem;
    cxComboBox1: TcxComboBox;
    Panel2: TPanel;
    cxButton1: TcxButton;
    cxButton3: TcxButton;
    LungSheet: TcxTabSheet;
    OutLabXrayTabSheet: TcxTabSheet;
    LeadSheet: TcxTabSheet;
    cxGrid7DBTableView1: TcxGridDBTableView;
    cxGrid7Level1: TcxGridLevel;
    cxGrid7: TcxGrid;
    cxGrid7DBTableView1Column1: TcxGridDBColumn;
    cxGrid7DBTableView1Column2: TcxGridDBColumn;
    cxGrid7DBTableView1Column3: TcxGridDBColumn;
    cxGrid7DBTableView1Column4: TcxGridDBColumn;
    cxGrid7DBTableView1Column5: TcxGridDBColumn;
    OutLabXrayCDS: TClientDataSet;
    OutLabXrayDS: TDataSource;
    cxImageList1: TcxImageList;
    cxButton4: TcxButton;
    cxDBCheckBox18: TcxDBCheckBox;
    dxLayoutControl2Item33: TdxLayoutItem;
    cxDBTextEdit10: TcxDBTextEdit;
    dxLayoutControl2Item34: TdxLayoutItem;
    dxLayoutControl2Group2: TdxLayoutGroup;
    cxDBCheckBox19: TcxDBCheckBox;
    dxLayoutControl2Item35: TdxLayoutItem;
    cxDBTextEdit11: TcxDBTextEdit;
    dxLayoutControl2Item36: TdxLayoutItem;
    cxDBCheckBox22: TcxDBCheckBox;
    dxLayoutControl2Item37: TdxLayoutItem;
    dxLayoutControl2Group24: TdxLayoutGroup;
    dxLayoutControl2Group25: TdxLayoutGroup;
    cxDBTextEdit13: TcxDBTextEdit;
    dxLayoutControl1Item35: TdxLayoutItem;
    dxLayoutControl2Group23: TdxLayoutGroup;
    cxDBMemo2: TcxDBMemo;
    dxLayoutControl1Item37: TdxLayoutItem;
    dxLayoutControl1Group14: TdxLayoutGroup;
    cxDBRadioGroup1: TcxDBRadioGroup;
    dxLayoutControl1Item38: TdxLayoutItem;
    dxLayoutControl1Group17: TdxLayoutGroup;
    siLangRT1: TsiLangRT;
    cxButton5: TcxButton;
    XrayGroup: TcxGroupBox;
    cxLabel6: TcxLabel;
    xrayNornalRadio: TcxRadioButton;
    xrayAbNormalRadio: TcxRadioButton;
    cxDBMemo3: TcxDBMemo;
    VitalSignPanel: TPanel;
    dxLayoutControl1Item36: TdxLayoutItem;
    HistoryWorkPanel: TPanel;
    dxLayoutControl1Item20: TdxLayoutItem;
    dxLayoutControl1Group20: TdxLayoutGroup;
    dxLayoutControl1Group16: TdxLayoutGroup;
    dxLayoutControl1Group22: TdxLayoutGroup;
    dxLayoutControl1Group15: TdxLayoutGroup;
    dxLayoutControl1Group10: TdxLayoutGroup;
    cxGrid8DBTableView1: TcxGridDBTableView;
    cxGrid8Level1: TcxGridLevel;
    cxGrid8: TcxGrid;
    dxLayoutControl1Item2: TdxLayoutItem;
    cxGrid8DBTableView1Column1: TcxGridDBColumn;
    cxGrid8DBTableView1Column2: TcxGridDBColumn;
    cxGrid8DBTableView1Column3: TcxGridDBColumn;
    dxLayoutControl1Group1: TdxLayoutGroup;
    cxGrid8DBTableView1Column4: TcxGridDBColumn;
    cxGrid8DBTableView1Column5: TcxGridDBColumn;
    cxGrid9DBTableView1: TcxGridDBTableView;
    cxGrid9Level1: TcxGridLevel;
    cxGrid9: TcxGrid;
    dxLayoutControl1Item3: TdxLayoutItem;
    dxLayoutControl1Group2: TdxLayoutGroup;
    cxGrid9DBTableView1Column1: TcxGridDBColumn;
    cxGrid9DBTableView1Column2: TcxGridDBColumn;
    cxGrid9DBTableView1Column3: TcxGridDBColumn;
    cxGrid9DBTableView1Column4: TcxGridDBColumn;
    cxGrid9DBTableView1Column5: TcxGridDBColumn;
    dxLayoutControl1Group21: TdxLayoutGroup;
    dxLayoutControl1Group23: TdxLayoutGroup;
    dxLayoutControl1Group26: TdxLayoutGroup;
    cxDBTextEdit12: TcxDBTextEdit;
    dxLayoutControl1Item6: TdxLayoutItem;
    dxLayoutControl1Group27: TdxLayoutGroup;
    AdmitDS: TDataSource;
    AdmitCDS: TClientDataSet;
    OperatorDS: TDataSource;
    OperatorCDS: TClientDataSet;
    dxLayoutControl1Group28: TdxLayoutGroup;
    cxDBRadioGroup2: TcxDBRadioGroup;
    dxLayoutControl1Item5: TdxLayoutItem;
    cxLabel1: TcxLabel;
    dxLayoutControl1Item7: TdxLayoutItem;
    cxLabel2: TcxLabel;
    dxLayoutControl1Item8: TdxLayoutItem;
    dxLayoutControl1Group29: TdxLayoutGroup;
    cxDBRadioGroup3: TcxDBRadioGroup;
    dxLayoutControl1Item9: TdxLayoutItem;
    cxLabel4: TcxLabel;
    dxLayoutControl1Item10: TdxLayoutItem;
    dxLayoutControl1Group30: TdxLayoutGroup;
    cxDBRadioGroup4: TcxDBRadioGroup;
    dxLayoutControl1Item11: TdxLayoutItem;
    cxLabel7: TcxLabel;
    dxLayoutControl1Item22: TdxLayoutItem;
    dxLayoutControl1Group31: TdxLayoutGroup;
    cxDBRadioGroup5: TcxDBRadioGroup;
    dxLayoutControl1Item23: TdxLayoutItem;
    cxLabel8: TcxLabel;
    dxLayoutControl1Item25: TdxLayoutItem;
    cxDBRadioGroup6: TcxDBRadioGroup;
    dxLayoutControl1Item26: TdxLayoutItem;
    cxLabel9: TcxLabel;
    dxLayoutControl1Item27: TdxLayoutItem;
    dxLayoutControl1Group24: TdxLayoutGroup;
    cxLabel10: TcxLabel;
    dxLayoutControl1Item29: TdxLayoutItem;
    dxLayoutControl1Group32: TdxLayoutGroup;
    cxLabel11: TcxLabel;
    dxLayoutControl1Item34: TdxLayoutItem;
    dxLayoutControl1Group33: TdxLayoutGroup;
    cxLabel12: TcxLabel;
    dxLayoutControl1Item41: TdxLayoutItem;
    dxLayoutControl1Group34: TdxLayoutGroup;
    cxDBRadioGroup7: TcxDBRadioGroup;
    dxLayoutControl1Item42: TdxLayoutItem;
    cxDBRadioGroup8: TcxDBRadioGroup;
    dxLayoutControl1Item43: TdxLayoutItem;
    cxDBRadioGroup9: TcxDBRadioGroup;
    dxLayoutControl1Item44: TdxLayoutItem;
    cxDBRadioGroup10: TcxDBRadioGroup;
    dxLayoutControl1Item45: TdxLayoutItem;
    cxLabel13: TcxLabel;
    dxLayoutControl1Item30: TdxLayoutItem;
    dxLayoutControl1Group35: TdxLayoutGroup;
    cxLabel14: TcxLabel;
    dxLayoutControl1Item32: TdxLayoutItem;
    dxLayoutControl1Group36: TdxLayoutGroup;
    cxLabel15: TcxLabel;
    dxLayoutControl1Item46: TdxLayoutItem;
    dxLayoutControl1Group37: TdxLayoutGroup;
    cxLabel16: TcxLabel;
    dxLayoutControl1Item47: TdxLayoutItem;
    dxLayoutControl1Group38: TdxLayoutGroup;
    cxDBRadioGroup11: TcxDBRadioGroup;
    dxLayoutControl1Item48: TdxLayoutItem;
    cxDBRadioGroup12: TcxDBRadioGroup;
    dxLayoutControl1Item49: TdxLayoutItem;
    cxDBRadioGroup13: TcxDBRadioGroup;
    dxLayoutControl1Item50: TdxLayoutItem;
    cxDBRadioGroup14: TcxDBRadioGroup;
    dxLayoutControl1Item51: TdxLayoutItem;
    cxButton2: TcxButton;
    dxLayoutControl1Item4: TdxLayoutItem;
    dxLayoutControl1Group39: TdxLayoutGroup;
    cxDBRadioGroup15: TcxDBRadioGroup;
    dxLayoutControl1Item31: TdxLayoutItem;
    cxDBRadioGroup16: TcxDBRadioGroup;
    dxLayoutControl1Item28: TdxLayoutItem;
    cxDBRadioGroup17: TcxDBRadioGroup;
    dxLayoutControl1Item33: TdxLayoutItem;
    PrintAutoCheckBox: TcxCheckBox;
    TabSheetDiag: TcxTabSheet;
    visit3: TMenuItem;
    otherVisitLabXrayCDS: TClientDataSet;
    otherVisitLabXrayDS: TDataSource;
    ResultLabXrayButton: TcxButton;
    cxTabSheet6: TcxTabSheet;
    cxGrid10: TcxGrid;
    cxGridDBTableView4: TcxGridDBTableView;
    cxGridDBColumn11: TcxGridDBColumn;
    cxGridDBColumn18: TcxGridDBColumn;
    cxGridDBColumn19: TcxGridDBColumn;
    cxGridDBColumn20: TcxGridDBColumn;
    cxGridDBColumn21: TcxGridDBColumn;
    cxGridDBColumn22: TcxGridDBColumn;
    cxGridDBColumn23: TcxGridDBColumn;
    cxGridDBColumn24: TcxGridDBColumn;
    cxGridDBColumn25: TcxGridDBColumn;
    cxGridLevel4: TcxGridLevel;
    cxDBLookupComboBox4: TcxDBLookupComboBox;
    dxLayoutItem1: TdxLayoutItem;
    DoctorCDS: TClientDataSet;
    DoctorDS: TDataSource;
    dxLayoutAutoCreatedGroup1: TdxLayoutAutoCreatedGroup;
    dxLayoutAutoCreatedGroup3: TdxLayoutAutoCreatedGroup;
    dxLayoutAutoCreatedGroup2: TdxLayoutAutoCreatedGroup;
    cxDBRadioGroup18: TcxDBRadioGroup;
    dxLayoutItem2: TdxLayoutItem;
    cxDBRadioGroup19: TcxDBRadioGroup;
    dxLayoutItem3: TdxLayoutItem;
    cxDBRadioGroup20: TcxDBRadioGroup;
    dxLayoutItem4: TdxLayoutItem;
    cxLabel17: TcxLabel;
    dxLayoutItem5: TdxLayoutItem;
    cxLabel18: TcxLabel;
    dxLayoutItem6: TdxLayoutItem;
    cxLabel19: TcxLabel;
    dxLayoutItem7: TdxLayoutItem;
    cxLabel20: TcxLabel;
    dxLayoutItem8: TdxLayoutItem;
    cxLabel21: TcxLabel;
    dxLayoutItem9: TdxLayoutItem;
    cxLabel22: TcxLabel;
    dxLayoutItem10: TdxLayoutItem;
    cxButton6: TcxButton;
    dxLayoutItem11: TdxLayoutItem;
    cxDBLookupComboBox5: TcxDBLookupComboBox;
    dxLayoutItem12: TdxLayoutItem;
    dxLayoutItem13: TdxLayoutItem;
    cxLabel23: TcxLabel;
    cxLabel24: TcxLabel;
    dxLayoutItem16: TdxLayoutItem;
    cxLabel25: TcxLabel;
    dxLayoutItem17: TdxLayoutItem;
    TabMedicationOrder: TcxTabSheet;
    dxLayoutSplitterItem1: TdxLayoutSplitterItem;
    dxLayoutSplitterItem2: TdxLayoutSplitterItem;
    BodyChartGroupBox1: TdxLayoutGroup;
    cxPagecontrol: TcxPageControl;
    BodyChartGroupBox: TdxLayoutItem;
    PEGroupBox: TcxTabSheet;
    PatientHistoryTabSheet: TcxTabSheet;
    SpecializedTabsheet: TcxTabSheet;
    cxPageControl1: TcxPageControl;
    cxTabSheet9: TcxTabSheet;
    cxTabSheet10: TcxTabSheet;
    cxGrid3: TcxGrid;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBTableView2Column1: TcxGridDBColumn;
    cxGridDBTableView2Column2: TcxGridDBColumn;
    cxGridDBTableView2Column4: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBTableView2Column3: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBColumn9: TcxGridDBColumn;
    cxGridDBTableView2Column5: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    LabGroub: TcxGroupBox;
    cxDBMemo4: TcxDBMemo;
    Panel3: TPanel;
    cxLabel5: TcxLabel;
    labNormalRadio: TcxRadioButton;
    labAbNormalRadio: TcxRadioButton;
    TabDigitalCert: TcxTabSheet;
    JvFormStorage1: TJvFormStorage;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure CloseButtonClick(Sender: TObject);
    procedure cxGridDBColumn5GetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure cxGrid1DBTableView1Column1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure cxGridDBColumn1GetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure MedicalCDSBeforePost(DataSet: TDataSet);
    procedure FormDestroy(Sender: TObject);
    procedure ScreenCDSBeforePost(DataSet: TDataSet);
    procedure MedProgramCDsBeforePost(DataSet: TDataSet);
    procedure SaveButtonClick(Sender: TObject);
    procedure cxGridDBTableView2CustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure cxGridDBTableView2Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure checkupOVSTCDSBeforePost(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure cxButton7Click(Sender: TObject);
    procedure cxGridDBTableView2Column4GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure visit1Click(Sender: TObject);
    procedure Visit2Click(Sender: TObject);
    procedure cxGrid4DBTableView1Column1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure ScreenOtherCDSBeforePost(DataSet: TDataSet);
    procedure cxTabSheet7Show(Sender: TObject);
    procedure cxTabSheet8Show(Sender: TObject);
    procedure cxGrid5DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure ScreenCheckCDSBeforePost(DataSet: TDataSet);
    procedure cxDBCurrencyEdit3KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBCurrencyEdit7KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBCurrencyEdit4KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBCurrencyEdit5KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBCurrencyEdit6KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBCurrencyEdit2KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBCurrencyEdit8KeyPress(Sender: TObject; var Key: Char);
    procedure PageControlPackageNewTabCreate(Sender: TObject; AIndex: Integer);
    procedure cxDBCurrencyEdit1KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBCurrencyEdit10KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBTextEdit1KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBTextEdit23KeyPress(Sender: TObject; var Key: Char);
    procedure cxDBCheckBox1KeyPress(Sender: TObject; var Key: Char);
    procedure cxTabSheet2Show(Sender: TObject);
    procedure cxDBCheckBox1Click(Sender: TObject);
    procedure cxDBCheckBox3Click(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure cxDBCheckBox21Click(Sender: TObject);
    procedure cxDBCheckBox2Click(Sender: TObject);
    procedure cxDBCheckBox6Click(Sender: TObject);
    procedure cxDBCheckBox27Click(Sender: TObject);
    procedure cxDBCheckBox28Click(Sender: TObject);
    procedure cxDBCheckBox12Click(Sender: TObject);
    procedure cxDBCheckBox26Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure cxGrid7DBTableView1Column1GetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure cxButton3Click(Sender: TObject);
    procedure cxGrid7Enter(Sender: TObject);
    procedure OutLabXrayCDSBeforePost(DataSet: TDataSet);
    procedure cxButton4Click(Sender: TObject);
    procedure cxDBCheckBox22Click(Sender: TObject);
    procedure cxDBCheckBox19Click(Sender: TObject);
    procedure cxButton5Click(Sender: TObject);
    procedure cxGrid8DBTableView1Column1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure cxGrid9DBTableView1Column1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure cxGrid8Enter(Sender: TObject);
    procedure cxGrid9Enter(Sender: TObject);
    procedure AdmitCDSBeforePost(DataSet: TDataSet);
    procedure OperatorCDSBeforePost(DataSet: TDataSet);
    procedure TabSheetDiagShow(Sender: TObject);
    procedure visit3Click(Sender: TObject);
    procedure cxButton6Click(Sender: TObject);
    procedure TabMedicationOrderShow(Sender: TObject);
    procedure PatientHistoryTabSheetShow(Sender: TObject);
    procedure SpecializedTabsheetShow(Sender: TObject);
    procedure cxTabSheet10Show(Sender: TObject);
    procedure TabDigitalCertShow(Sender: TObject);
  private
    fVitalSignFrame : TFrame;
    fHistoryWorkFrame : TFrame;
    FMedicationOrderFrame  : TFrame;
    FDoctorWorkBenchPhysicalExaminationEntryFrame : TFrame;
    FHOSxPPatientHistoryEntryFrame    : TFrame;
    FHOSxPCheckupSpecializedFrame : TFrame;
    FHOSxPCheckupSummaryLabFrame : TFrame;
    FDigitalCertFrame  : TFrame;

    FHN: string;
    FVN: string;
    FMedicalVisitID : integer;
    FProgramListID: string;
    FScreenID : integer;
    FnowVN : string;
    fDxFrame : TFrame;
    HOSxPSubModuleOneStopServiceDM : TDataModule;
    fLabFrame,fXrayFrame : TFrame;
    fLabList ,fxRayList : string;
    FOneStopServiceDM: TOneStopServiceDM;

    procedure setHN(const Value: string);
    procedure setVN(const Value: string);
    procedure setProgramListID(const Value: String);
    procedure AddMedProgram(mProgramID,VisitID : integer;  dataset : TClientDataSet);

    procedure AddTabBody(MedVisitID,ProgID : integer);
    procedure ShowDiagTab;
    procedure ShowLabTab;
    procedure ShowXrayTab;

    { Private declarations }
  public
    { Public declarations }
    procedure VisibleButton;
    property OneStopServiceDM: TOneStopServiceDM read FOneStopServiceDM;
    property VN :string read FVN write setVN;
    property HN : string read FHN write setHN;
    property ProgramListID : string read FProgramListID write setProgramListID;

  end;

var
  CheckupMedicalForm: TCheckupMedicalForm;


implementation

uses  BMSCheckupDMU,
  CheckupLabXrayResultOtherVisitFormUnit, HOSxPCheckupToothEntryFrameUnit,
  HOSxPCheckupEyeEntryFrameUnit, HOSxPCheckupEarEntryFrameUnit ,
  HOSxPCheckupHistoryEntryFromUnit, HOSxPCheckupScreenBPFormUnit,
  HOSxPCheckupLeadFrameUnit, HOSxPCheckupCapacityLungFrameUnit,
  HOSxPCheckupVitalSignEntryFrameUnit,BMSApplicationConstUnit;

{$R *.dfm}

{ TCheckupMedicalForm }
var FHOSxPCheckupToothEntryFrame : THOSxPCheckupToothEntryFrame  ;
    fHOSxPCheckupEyeEntryFrame : THOSxPCheckupEyeEntryFrame;
    fHOSxPCheckupEarEntryFrame : THOSxPCheckupEarEntryFrame;
    fHOSxPCheckupCapacityLungFrame : THOSxPCheckupCapacityLungFrame;
    fHOSxPCheckupLeadFrame : THOSxPCheckupLeadFrame;

procedure TCheckupMedicalForm.AddMedProgram(mProgramID, visitID: integer; dataset : TClientDataSet);
var tc, LabgroupCDS : TClientDataSet;
   str : string;
begin
     str := '';
    LabgroupCDS := TClientDataSet.Create(nil);
//   if GetSQLData('select count(*) from lab_head where vn = '''+FVN+''' '+
//             ' and form_name like ''CHECKUP%'' ' ) = 0 then
//        str := ',2,3';
//
//   if GetSQLData('select count(*) from xray_head where vn = '''+FVN+''' ') = 0 then
//        str := str+',4';
//
//   str1 := GetSQLSubQueryData('select lab_code from lab_order_service '+
//   ' where vn = '''+FVN+'''  ');
//
//   str2 :=  GetSQLSubQueryData('select xray_items_code from xray_report '+
//   ' where vn = '''+FVN+'''  ');

      dataset.DisableControls;
      tc := TClientDataSet.Create(nil);
//      tc.Data := HOSxP_GetDataSet('select pt.nondrug_icode, ' +
//    ' pt.ckup_prog_detail_items_code, pt.ckup_prog_detail_type_id '+
//    ' from ckup_prog_detail pt '+
//    ' where pt.ckup_prog_id = '''+IntToStr(mProgramID)+'''  '+
//    ' and pt.ckup_prog_detail_items_code in ('+str1+') '+
//    ' ');
    tc.Data := HOSxP_GetDataSet('select s.* from lab_order_service s '+
   ' left outer join lab_head h on  s.lab_order_number = h.lab_order_number '+
   ' where h.vn = '''+FVN+'''  '+
   ' and h.form_name like "CHECKUP%" '+
   ' and s.lab_code in ('+
          ' select pt.ckup_prog_detail_items_code '+
          ' from ckup_prog_detail pt '+
          ' where pt.ckup_prog_id = '''+IntToStr(mProgramID)+''' '+
          ' and ckup_prog_detail_type_id in (2,3) ) ');

    try
      tc.First;
      while not tc.eof do
      begin
          if tc.FieldByName('lab_order_type').AsString = 'PROFILE' then
          begin

              LabgroupCDS.Data := hosxp_getdataset('select s.lab_items_sub_group_code,   '+
          '  l.lab_items_code, s.group_icode, i.icode   '+
          '  from lab_items_sub_group_list l  '+
          '  left outer join lab_items_sub_group s on l.lab_items_sub_group_code = s.lab_items_sub_group_code  '+
          '  inner join lab_items i on l.lab_items_code = i.lab_items_code  '+
          '  where s.lab_items_sub_group_code = "'+tc.FieldByName('lab_code').AsString+'" ');

             LabgroupCDS.First;
             while not LabgroupCDS.Eof do
             begin
                 dataset.Append;
                 dataset.FieldByName('nondrug_icode').AsString := LabgroupCDS.FieldByName('icode').AsString ;
                 dataset.FieldByName('ckup_prog_id').Asinteger := mProgramID;
                 dataset.FieldByName('ckup_prog_detail_type_id').Asinteger := 3;
                 dataset.FieldByName('nondrug_group_icode').AsString :=
                   tc.FieldByName('icode').AsString;
                 dataset.FieldByName('ckup_med_serv_items_code').AsInteger :=
                    LabgroupCDS.FieldByName('lab_items_code').AsInteger;
                 dataset.FieldByName('ckup_medical_visit_id').Asinteger := VisitID;
                 dataset.post;
                 LabgroupCDS.Next;
             end;

          end else
          begin
             dataset.Append;
             dataset.FieldByName('nondrug_icode').AsString := tc.FieldByName('icode').AsString ;
             dataset.FieldByName('ckup_med_serv_items_code').AsInteger := tc.FieldByName('lab_code').AsInteger;
             dataset.FieldByName('ckup_prog_id').Asinteger := mProgramID;
             dataset.FieldByName('ckup_prog_detail_type_id').Asinteger := 2;
             dataset.FieldByName('ckup_medical_visit_id').Asinteger := VisitID;
             dataset.post;
          end;

          tc.Next;

      end;


        tc.Data := HOSxP_GetDataSet('select * from xray_report '+
        ' where vn = '''+FVN+'''  '+
        ' and xray_items_code in ('+
          ' select pt.ckup_prog_detail_items_code '+
          ' from ckup_prog_detail pt '+
          ' where pt.ckup_prog_id = '''+IntToStr(mProgramID)+''' '+
          ' and ckup_prog_detail_type_id = 4 ) ');

        tc.First;
        while not tc.eof do
        begin
         dataset.Append;
         dataset.FieldByName('ckup_med_serv_items_code').AsInteger :=
                tc.FieldByName('xray_items_code').AsInteger;
         dataset.FieldByName('nondrug_icode').AsString := getsqldata('select icode from xray_items '+
                ' where xray_items_code = '''+ tc.FieldByName('xray_items_code').Asstring+''' ') ;
         dataset.FieldByName('ckup_prog_id').Asinteger := mProgramID;
         dataset.FieldByName('ckup_prog_detail_type_id').Asinteger := 4;
         dataset.FieldByName('ckup_medical_visit_id').Asinteger := VisitID;
         dataset.post;
         tc.Next;
        end;


    finally
      tc.Free;
      dataset.EnableControls;
    end;

   // AddTabBody(FMedicalVisitID,mProgramID);
end;

procedure TCheckupMedicalForm.AddTabBody(MedVisitID,ProgID : integer);
begin
 if ProgID > 0 then
 begin

  ThootTabSheet.TabVisible := getsqldata(' select count(ps.ckup_prog_id) from ckup_prog_service ps   '+
'         left outer join sys_var vr on concat(ps.ckup_service_id,"") = trim(vr.sys_value)     '+
'         where vr.sys_name = ''checkup_service_tooth''            '+
'         and ps.ckup_prog_id = '''+inttostr(ProgID)+''' ') > 0;

  EyeTabSheet.TabVisible := getsqldata('select count(ps.ckup_prog_id) from ckup_prog_service ps       '+
'         left outer join sys_var vr on concat(ps.ckup_service_id,"") = trim(vr.sys_value)     '+
'         where  vr.sys_name = ''checkup_service_eye''                '+
'         and ps.ckup_prog_id =  '''+inttostr(ProgID)+''' ') > 0;

  EarTabSheet.TabVisible := getsqldata('  select count(ps.ckup_prog_id) from ckup_prog_service ps   '+
'       left outer join sys_var vr on concat(ps.ckup_service_id,"") = trim(vr.sys_value)     '+
'       where  vr.sys_name = ''checkup_service_ear'' '+
'       and ps.ckup_prog_id = '''+inttostr(ProgID)+''' ') > 0;

  LeadSheet.TabVisible := getsqldata('  select count(ps.ckup_prog_id) from ckup_prog_service ps   '+
'        left outer join sys_var vr on concat(ps.ckup_service_id,"") = trim(vr.sys_value)     '+
'        where  vr.sys_name = ''checkup_service_lead'' '+
'        and ps.ckup_prog_id = '''+inttostr(ProgID)+''' ') > 0;

  LungSheet.TabVisible := getsqldata('  select count(ps.ckup_prog_id) from ckup_prog_service ps   '+
'        left outer join sys_var vr on concat(ps.ckup_service_id,"") = trim(vr.sys_value)     '+
'        where  vr.sys_name = ''checkup_service_lung'' '+
'        and ps.ckup_prog_id = '''+inttostr(ProgID)+''' ') > 0;

 end;

 {if getsqldata('select ckup_medical_stamp_check from ckup_medical_stamp '+
       ' where ckup_prog_id = '''+IntToStr(Progid)+''' '+
       ' and trim(ckup_service_id) = '''+vartostr(getsqldata('select trim(sys_value) from sys_var '+
         ' where sys_name = ''checkup_service_screen'' '))+''' '+
       ' and ckup_medical_stamp_first_vn = '''+FVN+''' ') > 0 then    }


 if  ThootTabSheet.TabVisible then
 begin

     if ThootTabSheet.ControlCount > 0 then
        ThootTabSheet.Controls[0].Free;

      fHOSxPCheckupToothEntryFrame := THOSxPCheckupToothEntryFrame.Create(
        ThootTabSheet);

      fHOSxPCheckupToothEntryFrame.VN := FnowVN;
      fHOSxPCheckupToothEntryFrame.ProgramID := ProgID;
      fHOSxPCheckupToothEntryFrame.MedicalVisitID := MedVisitID;
      fHOSxPCheckupToothEntryFrame.Parent := ThootTabSheet;

     if getsqldata('select ckup_medical_stamp_check from ckup_medical_stamp '+
       ' where ckup_prog_id = '''+IntToStr(Progid)+''' '+
       ' and (ckup_service_id) = '''+vartostr(getsqldata('select trim(sys_value) from sys_var '+
         ' where sys_name = ''checkup_service_tooth'' '))+''' '+
       ' and ckup_medical_stamp_first_vn = '''+FVN+''' ') = 'Y' then
           ThootTabSheet.ImageIndex := 1;
 end;

 if EyeTabSheet.TabVisible then
 begin

     if EyeTabSheet.ControlCount > 0 then
        EyeTabSheet.Controls[0].Free;

     fHOSxPCheckupEyeEntryFrame := THOSxPCheckupEyeEntryFrame.Create(
       EyeTabSheet);

     fHOSxPCheckupEyeEntryFrame.VN := FnowVN;
     fHOSxPCheckupEyeEntryFrame.ProgramID := progid;
     fHOSxPCheckupEyeEntryFrame.MedicalVisitID := MedVisitID;
     fHOSxPCheckupEyeEntryFrame.Parent := EyeTabSheet;

      if getsqldata('select ckup_medical_stamp_check from ckup_medical_stamp '+
       ' where ckup_prog_id = '''+IntToStr(Progid)+''' '+
       ' and (ckup_service_id) = '''+vartostr(getsqldata('select trim(sys_value) from sys_var '+
         ' where sys_name = ''checkup_service_eye'' '))+''' '+
       ' and ckup_medical_stamp_first_vn = '''+FVN+''' ') = 'Y' then
           EyeTabSheet.ImageIndex := 1;
 end;

 if EarTabSheet.TabVisible then
 begin
     if EarTabSheet.ControlCount > 0 then
        EarTabSheet.Controls[0].Free;

      fHOSxPCheckupEarEntryFrame := THOSxPCheckupEarEntryFrame.Create(
        EarTabSheet);
      fHOSxPCheckupEarEntryFrame.VN := FnowVN;
      fHOSxPCheckupEarEntryFrame.ProgramID := ProgID;
      fHOSxPCheckupEarEntryFrame.MedicalVisitID := MedVisitID;
      fHOSxPCheckupEarEntryFrame.Parent := EarTabSheet;

       if getsqldata('select ckup_medical_stamp_check from ckup_medical_stamp '+
       ' where ckup_prog_id = '''+IntToStr(Progid)+''' '+
       ' and (ckup_service_id) = '''+vartostr(getsqldata('select trim(sys_value) from sys_var '+
         ' where sys_name = ''checkup_service_ear'' '))+''' '+
       ' and ckup_medical_stamp_first_vn = '''+FVN+''' ') = 'Y' then
           EarTabSheet.ImageIndex := 1;
 end;

 if LeadSheet.TabVisible then
 begin
     if LeadSheet.ControlCount > 0 then
        LeadSheet.Controls[0].Free;

      fHOSxPCheckupLeadFrame := THOSxPCheckupLeadFrame.Create(
        LeadSheet);
      fHOSxPCheckupLeadFrame.ProgID := ProgID;
      fHOSxPCheckupLeadFrame.MedVisitID := MedVisitID;
      fHOSxPCheckupLeadFrame.VN := FnowVN;
      fHOSxPCheckupLeadFrame.Parent := LeadSheet;

      if getsqldata('select ckup_medical_stamp_check from ckup_medical_stamp '+
       ' where ckup_prog_id = '''+IntToStr(Progid)+''' '+
       ' and (ckup_service_id) = '''+vartostr(getsqldata('select trim(sys_value) from sys_var '+
         ' where sys_name = ''checkup_service_lead'' '))+''' '+
       ' and ckup_medical_stamp_first_vn = '''+FVN+''' ') = 'Y' then
           LeadSheet.ImageIndex := 1;
 end;

 if LungSheet.TabVisible then
 begin
     if LungSheet.ControlCount > 0 then
        LungSheet.Controls[0].Free;

      fHOSxPCheckupCapacityLungFrame := THOSxPCheckupCapacityLungFrame.Create(
        LungSheet);

      fHOSxPCheckupCapacityLungFrame.ProgID := ProgID;
      fHOSxPCheckupCapacityLungFrame.MedVisitID := MedVisitID;
      fHOSxPCheckupCapacityLungFrame.VN := FnowVN;
      fHOSxPCheckupCapacityLungFrame.Parent := LungSheet;

       if getsqldata('select ckup_medical_stamp_check from ckup_medical_stamp '+
       ' where ckup_prog_id = '''+IntToStr(Progid)+''' '+
       ' and (ckup_service_id) = '''+vartostr(getsqldata('select trim(sys_value) from sys_var '+
         ' where sys_name = ''checkup_service_lung'' '))+''' '+
       ' and ckup_medical_stamp_first_vn = '''+FVN+''' ') = 'Y' then
           LungSheet.ImageIndex := 1;
 end;

end;


procedure TCheckupMedicalForm.AdmitCDSBeforePost(DataSet: TDataSet);
begin
  if DataSet.State in [dsinsert] then
  begin
      repeat
        DataSet.FieldByName('ckup_scr_his_admit_id').AsInteger
           := GetSerialNumber('ckup_scr_his_admit_id');
      until (GetSQLData('select count(*) from ckup_scr_his_admit '+
       ' where ckup_scr_his_admit_id = '''+DataSet.FieldByName('ckup_scr_his_admit_id').AsString+''' ') = 0);
  end;
  DataSet.FieldByName('vn').AsString := FVN;
  DataSet.FieldByName('patient_hn').AsString := FHN;
end;

procedure TCheckupMedicalForm.checkupOVSTCDSBeforePost(DataSet: TDataSet);

begin

     if dataset.Active then
     begin
       if labNormalRadio.Checked then
          DataSet.FieldByName('ckup_lab_result').AsString := 'Y'
       else if labAbNormalRadio.Checked then
          DataSet.FieldByName('ckup_lab_result').AsString := 'N';

       if xrayNornalRadio.Checked then
          DataSet.FieldByName('ckup_xray_result').AsString := 'Y'
       else if xrayAbNormalRadio.Checked then
          DataSet.FieldByName('ckup_xray_result').AsString := 'N';

        DataSet.FieldByName('staff').AsString := FUserLogin;
        DataSet.FieldByName('last_update').AsDateTime := DB_datetime;

     end;

end;

procedure TCheckupMedicalForm.CloseButtonClick(Sender: TObject);
begin
close;
end;

procedure TCheckupMedicalForm.SaveButtonClick(Sender: TObject);
var tc : TClientDataSet;
   ProgIDList, progid : string;
   i : integer;
   fForm : TForm;

begin

 Screen.Cursor := crHourGlass;
 Application.ProcessMessages;
 DoShowProgressDialog('กรุณารอสักครู่','กำลังบันทึกข้อมูล.. . .');
  if  ScreenCDS.State in [dsinsert,dsedit] then
      ScreenCDS.Post;

  if ScreenOtherCDS.State in [dsinsert, dsedit] then
      ScreenOtherCDS.Post;

  if ScreenCheckCDS.State in [dsinsert,dsedit] then
      ScreenCheckCDS.Post;

  if MedicalCDS.State in [dsInsert, dsedit] then
     MedicalCDS.Post;

  if MedProgramCDs.State in [dsinsert, dsedit] then
     MedProgramCDs.Post;

   if AdmitCDS.State in [dsinsert, dsedit] then
      AdmitCDS.Post;

   if OperatorCDS.State in [dsinsert, dsedit] then
      OperatorCDS.Post;



  if CheckInputData(ScreenCDS) then
        MedicalStamp(FVN,FVN,StrToInt(FProgramListID),'checkup_service_screen');

  if ScreenCDS.ChangeCount > 0 then
  begin

     HOSxP_UpdateDelta(ScreenCDS.Delta,'select * from ckup_scr '+
      ' where vn = '''+FVN+''' ');


  end;

  if AdmitCDS.ChangeCount > 0 then
  begin
    HOSxP_UpdateDelta_log(AdmitCDS,'select * from ckup_scr_his_admit '+
     ' where patient_hn ="'+FHN+'" ','','',FScreenID);

     AdmitCDS.MergeChangeLog;

  end;

  if OperatorCDS.ChangeCount > 0 then
  begin
    HOSxP_UpdateDelta_log(OperatorCDS,'select * from ckup_scr_his_operate '+
     ' where patient_hn ="'+FHN+'" ','','',FScreenID);

     OperatorCDS.MergeChangeLog;

  end;

  if ScreenOtherCDS.ChangeCount > 0 then
  begin
      HOSxP_UpdateDelta_log(ScreenOtherCDS,'select * from ckup_scr_other '+
     ' where ckup_scr_id ="'+IntToStr(FScreenID)+'" ','','',FScreenID);

     ScreenOtherCDS.MergeChangeLog;

  end;

  if ScreenCheckCDS.ChangeCount > 0 then
  begin
      HOSxP_UpdateDelta_log(ScreenCheckCDS,'select * from ckup_scr_other_chk '+
     ' where ckup_scr_id ="'+IntToStr(FScreenID)+'" ','','',FScreenID);
      ScreenCheckCDS.MergeChangeLog;
  end;

  if MedicalCDS.ChangeCount > 0 then
  begin
     HOSxP_UpdateDelta_log(MedicalCDS,'select * from ckup_medical_visit '+
     ' where vn = "'+FVN+'" ','','',Fvn);
     MedicalCDS.MergeChangeLog;
  end;


  if MedProgramCDs.ChangeCount > 0 then
  begin
     HOSxP_UpdateDelta_log(MedProgramCDs,'select * from ckup_medical_service '+
     ' where ckup_medical_visit_id = '''+IntToStr(FMedicalVisitID)+'''','','',FMedicalVisitID)  ;
    MedProgramCDs.MergeChangeLog;
  end;

  if OutLabXrayCDS.State in [dsedit,dsinsert] then
     OutLabXrayCDS.Post;

  if OutLabXrayCDS.ChangeCount > 0 then
  begin
     HOSxP_UpdateDelta_log(OutLabXrayCDS,'select * from ckup_out_lab_xray '+
     ' where vn = '''+FVN+''' ','','',FVN);
     OutLabXrayCDS.MergeChangeLog;
  end;

  if otherVisitLabXrayCDS.State in [dsedit,dsinsert] then
     otherVisitLabXrayCDS.Post;

  if otherVisitLabXrayCDS.ChangeCount > 0 then
  begin
     HOSxP_UpdateDelta_log(otherVisitLabXrayCDS,'select * from ckup_other_visit_lab_xray '+
     ' where ckup_ovst_id = '''+checkupOVSTCDS.FieldByName('ckup_ovst_id').AsString+''' ','','',FVN);
     otherVisitLabXrayCDS.MergeChangeLog;
  end;


  if Assigned(FDoctorWorkBenchPhysicalExaminationEntryFrame) then
  ExecuteRTTIObjectMethod(FDoctorWorkBenchPhysicalExaminationEntryFrame, 'DoSaveData', []);


   if assigned(FHOSxPPatientHistoryEntryFrame) then
     ExecuteRTTIObjectMethod(FHOSxPPatientHistoryEntryFrame, 'DoSaveData', []);

  if assigned(FMedicationOrderFrame) then
     ExecuteRTTIObjectMethod(FMedicationOrderFrame, 'DoSaveData', []);


  if assigned(FHOSxPCheckupSpecializedFrame) then
     ExecuteRTTIObjectMethod(FHOSxPCheckupSpecializedFrame, 'DoSaveData', []);


  if assigned(FHOSxPCheckupSummaryLabFrame) then
  ExecuteRTTIObjectMethod(FHOSxPCheckupSummaryLabFrame, 'DoSaveData', []);


  if ThootTabSheet.TabVisible then
     fHOSxPCheckupToothEntryFrame.SaveData;

  if EyeTabSheet.TabVisible then
     fHOSxPCheckupEyeEntryFrame.SaveData;

  if EarTabSheet.TabVisible then
     fHOSxPCheckupEarEntryFrame.SaveData;

  if LeadSheet.TabVisible then
     fHOSxPCheckupLeadFrame.SaveData;

  if LungSheet.TabVisible then
     fHOSxPCheckupCapacityLungFrame.SaveData;


  if Assigned(HOSxPSubModuleOneStopServiceDM) then
  begin
    ExecuteRTTIObjectMethod(HOSxPSubModuleOneStopServiceDM,'SaveVisitData',[]);
  end;

  //  *******

   if (cxDBLookupComboBox4.EditValue <> '') and (cxDBLookupComboBox4.EditValue <> null) then
   begin

        checkupOVSTCDS.FieldByName('ckup_ovst_doctor').AsString :=  cxDBLookupComboBox4.EditValue;
//        checkupOVSTCDS.FieldByName('ckup_pre_visit_staff').AsString :=  cxDBLookupComboBox4.EditValue;
//        checkupOVSTCDS.FieldByName('ckup_ovst_doctor').AsString :=  GetSQLData('select officer_doctor_code from  officer '+
//                                   ' where officer_login_name = ''' + cxDBLookupComboBox4.EditValue + '''  ')  ;
   end;



  if checkupOVSTCDS.State in [dsedit,dsinsert] then
     checkupOVSTCDS.Post;

  if checkupOVSTCDS.ChangeCount > 0 then
  begin
    HOSxP_UpdateDelta_log(checkupOVSTCDS,'select * from ckup_ovst where ' +
       'vn ="'+FVN+'"','','',FVN);
    checkupOVSTCDS.MergeChangeLog;
  end;

  if PrintAutoCheckBox.Checked then
  begin

     SafeLoadPackage('ReportBuilderPackage.bpl');
     ExecuteRTTIFunction('HOSxPReportDocumentPrintFormUnit.THOSxPReportDocumentPrintForm',
       'DoShowForm',[FVN,'CHECKUP']);

  end;
  try
     ResyncVN(FVN);
  except
  end;

  Screen.Cursor := crDefault;
  DoHideProgressDialog;

  Close;

end;

procedure TCheckupMedicalForm.cxButton1Click(Sender: TObject);
begin
  ExecuteRTTIFunction('HOSxPCheckupHistoryEntryFromUnit.THOSxPCheckupHistoryEntryFrom','DoShowForm',[FHN]);
end;

procedure TCheckupMedicalForm.cxButton2Click(Sender: TObject);
begin
   if ScreenCDS.State in [dsedit, dsinsert] then
   begin
       ScreenCDS.FieldByName('ckup_scr_his_med_tb').AsVariant := Null;
       ScreenCDS.FieldByName('ckup_scr_heart').AsVariant := Null;
       ScreenCDS.FieldByName('ckup_scr_his_med_track').AsVariant := Null;
       ScreenCDS.FieldByName('ckup_scr_anemia').AsVariant := Null;
       ScreenCDS.FieldByName('ckup_scr_his_med_allergy').AsVariant := Null;
       ScreenCDS.FieldByName('ckup_scr_dm').AsVariant := Null;
       ScreenCDS.FieldByName('ckup_scr_ht').AsVariant := Null;
       ScreenCDS.FieldByName('ckup_scr_his_med_kidney').AsVariant := Null;
       ScreenCDS.FieldByName('ckup_scr_his_med_epilepsy').AsVariant := Null;
       ScreenCDS.FieldByName('ckup_scr_his_med_asthma').AsVariant := Null;
       ScreenCDS.FieldByName('ckup_scr_low_ht').AsVariant := Null;
       ScreenCDS.FieldByName('ckup_scr_his_med_sex').AsVariant := Null;
       ScreenCDS.FieldByName('ckup_scr_his_med_brain').AsVariant := Null;
       ScreenCDS.FieldByName('ckup_scr_leprosy').AsVariant := Null;
       ScreenCDS.FieldByName('ckup_scr_syphilis').AsVariant := Null;
       ScreenCDS.FieldByName('ckup_scr_filariasis').AsVariant := Null;
   end;
end;

procedure TCheckupMedicalForm.cxButton3Click(Sender: TObject);

begin
  SafeLoadPackage('EMRPackage.bpl');
  ExecuteRTTIFunction('PtEMRUnit.TPtEMRForm','ShowEMRHN',[FHN]);
end;

procedure TCheckupMedicalForm.cxButton4Click(Sender: TObject);
begin
  safeloadpackage('ReportBuilderPackage.bpl');
  ExecuteRTTIFunction(
        'HOSxPReportDocumentPrintFormUnit.THOSxPReportDocumentPrintForm',
        'DoShowForm',[FVN,'CHECKUP']);
end;

procedure TCheckupMedicalForm.cxButton5Click(Sender: TObject);
begin
 SafeLoadPackage('HOSxPUserManagerPackage.bpl');

  ExecuteRTTIFunction
    ('HOSxPUserManagerLogViewerFormUnit.THOSxPUserManagerLogViewerForm',
    'DoShowForm',
     ['"ckup_ovst"',
     checkupOVSTCDS.FieldByName('ckup_ovst_id').AsString]);
end;

procedure TCheckupMedicalForm.cxButton6Click(Sender: TObject);
var
  aTemplateResult,oldtext: String;
  ts : TStringList;
  i : integer;
begin
     aTemplateResult:=  ExecuteRTTIFunction('HOSxPCheckupRecommendSelectFormUnit.THOSxPCheckupRecommendSelectForm','DoShowForm',[]).AsString;
     if (checkupOVSTCDS.State in [dsBrowse]) then
    begin
      if (checkupOVSTCDS.RecordCount = 0) then
      begin
        checkupOVSTCDS.Append
      end else
      begin
        checkupOVSTCDS.Edit;
      end;
    end;
    if aTemplateResult<>'' then
    begin
     oldtext:=checkupOVSTCDS.FieldByName('ckup_result_recommend').AsString;
     ts:=TStringList.Create;
     try
       ts.CommaText:=aTemplateResult;
       if oldtext<>'' then
       checkupOVSTCDS.FieldByName('ckup_result_recommend').AsString := oldtext+ts.Text //oldtext+#13+ts.Text
       else
       checkupOVSTCDS.FieldByName('ckup_result_recommend').AsString := ts.Text;
     finally
      ts.Free;
     end;


    end;
end;

procedure TCheckupMedicalForm.cxButton7Click(Sender: TObject);
var paramPrint : TValueArray;
   ar:TValueArray;
begin
{  RPatientCDS.Data := HOSxP_GetDataSet(' select ptt.*, concat(ptt.pname, ptt.fname,"  ",ptt.lname)as ptname '+
  ' ,ptt.bloodgrp ,ptt.birthday     '+
  ' ,year(now())-year(ptt.birthday)as age, ptt.hometel                                '+
  ' ,ptt.cid, ptt.`name` as pttype_name, s.name as sex_name, r.`name` as religion_name           '+
  ' ,oc.`name` as occupation_name, ms.`name` as marrystatus_name                              '+
  ' ,ed.`name` as education_name, cc.`name` as citizenship_name                               '+
  ' ,nn.`name` as nationality_name, pim.image as p_img                                        '+
  ' ,concat("เลขที่ ",ptt.addrpart,"  หมู่ ",ptt.moopart,"  ",tt.full_name)as address_name  '+
  ' from patient pt                                                                            '+
  ' left outer join occupation oc on ptt.occupation = oc.occupation                             '+
  ' left outer join marrystatus ms on ptt.marrystatus = ms.code                                 '+
  ' left outer join education ed  on  ptt.educate = ed.education                                '+
  ' left outer join nationality cc on ptt.citizenship = cc.nationality                          '+
  ' left outer join nationality nn on ptt.nationality = nn.nationality                          '+
  ' left outer join sex   s  on ptt.sex = s.`code`                                              '+
  ' left outer join religion r  on ptt.religion = r.religion                                    '+
  ' left outer join pttype  pt  on ptt.pttype = ptt.pttype                                       '+
  ' left outer join patient_image pim on ptt.hn = pim.hn                                        '+
  ' left outer join thaiaddress tt  on CONCAT(ptt.chwpart,ptt.amppart,ptt.tmbpart) = tt.addressid     '+
  ' where ptt.hn = "'+FHN+'" ');  }
 // ppReport1.Print;


  setlength(ar,1);
  ar[0]:= tvalue.From(FVN);
  safeloadpackage('ReportBuilderPackage.bpl');
  ExecuteRTTIFunction('ReportPrintFormUnit.TReportPrintForm','PrintReportWithParamNoUI',
    ['XE-FORM-CHECKUP-Summary',tvalue.From(ar),cxComboBox1.text]);

end;

procedure TCheckupMedicalForm.cxDBCheckBox12Click(Sender: TObject);
begin
  if TcxDBCheckBox(Sender).Checked then
      NextEditText(Sender,#9)
  else NextEditText(Sender,#9);
end;

procedure TCheckupMedicalForm.cxDBCheckBox19Click(Sender: TObject);
begin
 if TcxDBCheckBox(Sender).Checked then
      NextEditText(Sender,#9)
  else NextEditText(Sender,#9);
end;

procedure TCheckupMedicalForm.cxDBCheckBox1Click(Sender: TObject);
begin
  if TcxDBCheckBox(Sender).Checked then
      NextEditText(Sender,#9)
  else NextEditText(Sender,#9);
end;

procedure TCheckupMedicalForm.cxDBCheckBox1KeyPress(Sender: TObject;
  var Key: Char);
begin
   NextEditText(Sender,key);
end;

procedure TCheckupMedicalForm.cxDBCheckBox21Click(Sender: TObject);
begin
  if TcxDBCheckBox(Sender).Checked then
      NextEditText(Sender,#9)
  else NextEditText(Sender,#9);
end;

procedure TCheckupMedicalForm.cxDBCheckBox22Click(Sender: TObject);
begin
 if TcxDBCheckBox(Sender).Checked then
      NextEditText(Sender,#9)
  else NextEditText(Sender,#9);
end;

procedure TCheckupMedicalForm.cxDBCheckBox26Click(Sender: TObject);
begin
  if TcxDBCheckBox(Sender).Checked then
      NextEditText(Sender,#9)
  else NextEditText(Sender,#9);
end;

procedure TCheckupMedicalForm.cxDBCheckBox27Click(Sender: TObject);
begin
  if TcxDBCheckBox(Sender).Checked then
      NextEditText(Sender,#9)
  else NextEditText(Sender,#9);
end;

procedure TCheckupMedicalForm.cxDBCheckBox28Click(Sender: TObject);
begin
  if TcxDBCheckBox(Sender).Checked then
      NextEditText(Sender,#9)
  else NextEditText(Sender,#9);
end;

procedure TCheckupMedicalForm.cxDBCheckBox2Click(Sender: TObject);
begin
  if TcxDBCheckBox(Sender).Checked then
      NextEditText(Sender,#9)
  else NextEditText(Sender,#9);
end;

procedure TCheckupMedicalForm.cxDBCheckBox3Click(Sender: TObject);
begin
 if TcxDBCheckBox(Sender).Checked then
      NextEditText(Sender,#9)
  else NextEditText(Sender,#9);

end;

procedure TCheckupMedicalForm.cxDBCheckBox6Click(Sender: TObject);
begin
  if TcxDBCheckBox(Sender).Checked then
      NextEditText(Sender,#9)
  else NextEditText(Sender,#9);
end;

procedure TCheckupMedicalForm.cxDBCurrencyEdit10KeyPress(Sender: TObject;
  var Key: Char);
begin
  NextEditText(Sender,key);
end;

procedure TCheckupMedicalForm.cxDBCurrencyEdit1KeyPress(Sender: TObject;
  var Key: Char);
begin
  NextEditText(Sender,key);
end;

procedure TCheckupMedicalForm.cxDBCurrencyEdit2KeyPress(Sender: TObject;
  var Key: Char);
begin
 NextEditText(Sender,key);
end;

procedure TCheckupMedicalForm.cxDBCurrencyEdit3KeyPress(Sender: TObject;
  var Key: Char);
begin
 NextEditText(Sender,key);
end;

procedure TCheckupMedicalForm.cxDBCurrencyEdit4KeyPress(Sender: TObject;
  var Key: Char);
begin
 NextEditText(Sender,key);
end;

procedure TCheckupMedicalForm.cxDBCurrencyEdit5KeyPress(Sender: TObject;
  var Key: Char);
begin
   NextEditText(Sender,key);
end;

procedure TCheckupMedicalForm.cxDBCurrencyEdit6KeyPress(Sender: TObject;
  var Key: Char);
begin
 NextEditText(Sender,key);
end;

procedure TCheckupMedicalForm.cxDBCurrencyEdit7KeyPress(Sender: TObject;
  var Key: Char);
begin
{   if Key = #13 then
       cxDBCurrencyEdit3.SetFocus;     }
       NextEditText(Sender,key);
end;

procedure TCheckupMedicalForm.cxDBCurrencyEdit8KeyPress(Sender: TObject;
  var Key: Char);
begin
  NextEditText(Sender,key);
end;

procedure TCheckupMedicalForm.cxDBTextEdit1KeyPress(Sender: TObject;
  var Key: Char);
begin
   NextEditText(Sender,key);
end;

procedure TCheckupMedicalForm.cxDBTextEdit23KeyPress(Sender: TObject;
  var Key: Char);
begin
 NextEditText(Sender,key);
end;

procedure TCheckupMedicalForm.cxGrid1DBTableView1Column1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  AText := IntToStr(ARecord.Index+1);
end;

procedure TCheckupMedicalForm.cxGrid4DBTableView1Column1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  AText := IntToStr(ARecord.Index+1);
end;

procedure TCheckupMedicalForm.cxGrid5DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  AText := IntToStr(ARecordIndex+1);
end;

procedure TCheckupMedicalForm.cxGrid7DBTableView1Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
 AText := IntToStr(ARecordIndex+1);
end;

procedure TCheckupMedicalForm.cxGrid7Enter(Sender: TObject);
begin
  if OutLabXrayCDS.Active then
      OutLabXrayCDS.Append;
end;

procedure TCheckupMedicalForm.cxGrid8DBTableView1Column1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  AText := IntToStr(ARecord.Index+1);
end;

procedure TCheckupMedicalForm.cxGrid8Enter(Sender: TObject);
begin
  if AdmitCDS.Active then
      AdmitCDS.Append;
end;

procedure TCheckupMedicalForm.cxGrid9DBTableView1Column1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
 AText := IntToStr(ARecord.Index+1);
end;

procedure TCheckupMedicalForm.cxGrid9Enter(Sender: TObject);
begin
  if OperatorCDS.Active then
      OperatorCDS.Append;
end;

procedure TCheckupMedicalForm.cxGridDBColumn1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
   AText := IntToStr(ARecord.Index+1);
end;

procedure TCheckupMedicalForm.cxGridDBColumn5GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  AText := inttostr(ARecord.Index+1);
end;

procedure TCheckupMedicalForm.cxGridDBTableView2Column1GetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
    if AText = '' then
       AText :='รายการเพิ่มเติม';
end;

procedure TCheckupMedicalForm.cxGridDBTableView2Column4GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
 if AText <> '' then
    AText := 'Lab Group : '+AText
 else if AText = '' then
    AText := 'รายการ อื่นๆ'
 else  AText := 'Lab Items ';
end;

procedure TCheckupMedicalForm.cxGridDBTableView2CustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
begin
     ACanvas.Font.Color := clBlack;
     ACanvas.Brush.Color := clSkyBlue;

end;

procedure TCheckupMedicalForm.cxTabSheet10Show(Sender: TObject);
begin

    if not assigned(FHOSxPCheckupSummaryLabFrame) then
    begin
    FHOSxPCheckupSummaryLabFrame:=TFrame(
    ExecuteRTTIFunction('HOSxPCheckupSummaryLabFrameUnit.THOSxPCheckupSummaryLabFrame','Create',[cxTabSheet10]).AsObject);
    FHOSxPCheckupSummaryLabFrame.parent:=cxTabSheet10;
    FHOSxPCheckupSummaryLabFrame.align:=alclient;
    SetRTTIObjectProperty(FHOSxPCheckupSummaryLabFrame,'MedicalVisitID',FMedicalVisitID);
    SetRTTIObjectProperty(FHOSxPCheckupSummaryLabFrame,'VN',FVN);
    end;
end;

procedure TCheckupMedicalForm.cxTabSheet2Show(Sender: TObject);
begin
  if PageControlPackage.Tag = 0 then
  begin
    PageControlPackage.ActivePage := cxTabSheet7;
    Application.ProcessMessages;

    PageControlPackage.Tag := 1;
  end;
end;

procedure TCheckupMedicalForm.cxTabSheet7Show(Sender: TObject);
begin
 ShowLabTab;
// if getsqldata('select count(*) from ckup_other_visit_lab_xray '+
// ' where ckup_ovst_id = '''+checkupOVSTCDS.FieldByName('ckup_ovst_id').AsString+''' ') > 0 then
// begin
//
//
// end else
// begin
// if ProgramNonDrugCDS.Active then
//  if (ProgramNonDrugCDS.RecordCount > 0)  then
//  begin
//   ProgramNonDrugCDS.Filtered := false;
//   ProgramNonDrugCDS.Filter := ' type_id < '+QuotedStr('4')+' ';
//   ProgramNonDrugCDS.Filtered := true;
//  end;
//
//  if MedProgramCDs.Active then
//  begin
//    MedProgramCDs.Filtered := false;
//    MedProgramCDs.Filter := ' ckup_prog_detail_type_id < '+QuotedStr('4')+' ';
//    MedProgramCDs.Filtered := true;
//  end;
// end;
end;

procedure TCheckupMedicalForm.cxTabSheet8Show(Sender: TObject);
begin
  ShowXrayTab;
//  if (ProgramNonDrugCDS.RecordCount > 0)  then
//  begin
//   ProgramNonDrugCDS.Filtered := false;
//   ProgramNonDrugCDS.Filter := ' type_id = '+QuotedStr('4')+'';
//   ProgramNonDrugCDS.Filtered := true;
//
//  end;
//
// if MedProgramCDs.Active then
// begin
//   MedProgramCDs.Filtered := false;
//   MedProgramCDs.Filter := ' ckup_prog_detail_type_id = '+QuotedStr('4')+' ';
//   MedProgramCDs.Filtered := true;
// end;

end;

procedure TCheckupMedicalForm.SpecializedTabsheetShow(Sender: TObject);
begin

    if not assigned(FHOSxPCheckupSpecializedFrame) then
    begin
    FHOSxPCheckupSpecializedFrame:=TFrame(
    ExecuteRTTIFunction('HOSxPCheckupSpecializedFrameUnit.THOSxPCheckupSpecializedFrame','Create',[SpecializedTabsheet]).AsObject);
    FHOSxPCheckupSpecializedFrame.parent:=SpecializedTabsheet;
    FHOSxPCheckupSpecializedFrame.align:=alclient;
    SetRTTIObjectProperty(FHOSxPCheckupSpecializedFrame,'VN',FVN);
    end;
end;

procedure TCheckupMedicalForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin

     FOneStopServiceDM.Free;

     if Assigned(FDoctorWorkBenchPhysicalExaminationEntryFrame) then
     FDoctorWorkBenchPhysicalExaminationEntryFrame.Free;

     if Assigned(FHOSxPPatientHistoryEntryFrame) then
     FHOSxPPatientHistoryEntryFrame.Free;

      if Assigned(FHOSxPCheckupSpecializedFrame) then
     FHOSxPCheckupSpecializedFrame.Free;


     if Assigned(FHOSxPCheckupSummaryLabFrame) then
     FHOSxPCheckupSummaryLabFrame.Free;




     action := cafree;




end;

procedure TCheckupMedicalForm.FormCreate(Sender: TObject);
begin
 siLangRT1.LangDispatcher :=
    ApplicationLanguageModule.ApplicationLangDispatcher;
  visitStatusCDS.Data := HOSxP_GetDataSet('select * from ckup_visit_status_type ');

  DoctorCDS.Data := hosxp_getdataset('select * from doctor where active = ''Y''');

  ScreenOtherListCDS.Data := HOSxP_GetDataSet_Cache('select * from ' +
    'ckup_scr_other_list_type',ScreenOtherListCDS);
  ScreenCheckTypeCDS.Data := HOSxP_GetDataSet_Cache('select * from ' +
    'ckup_scr_other_chk_type',ScreenCheckTypeCDS);

//  ProgramNonDrugCDS.Data := hosxp_getdataset(' select lab_items_code as items_code,  '+
//'   lab_items_name as name, 2 as type_id  '+
//'  from lab_items  '+
//'  UNION  '+
//'  select xray_items_code as items_code,  '+
//'   xray_items_name as name, 4 as type_id  '+
//'  from xray_items  '+
//'  UNION  '+
//'  select lab_items_sub_group_code as items_code,  '+
//'    lab_items_sub_group_name as name, 3 as type_id  '+
//'  from lab_items_sub_groDDoctorCDS


  ProgramNonDrugCDS.Data := HOSxP_GetDataSet_Cache(
   ' select * from nondrugitems '+
   ' where istatus = ''Y'' ');





  cxComboBox1.properties.items.assign(printer.Printers);


end;

procedure TCheckupMedicalForm.FormDestroy(Sender: TObject);
begin
{ EyeTabSheet.Controls[0].Free;
 ThootTabSheet.Controls[0].Free;
 EarTabSheet.Controls[0].Free;  }
 vnUnLock(FVN);
end;

procedure TCheckupMedicalForm.MedicalCDSBeforePost(DataSet: TDataSet);
var DetailType : integer;
   LabgroupCDS : TClientDataSet;
begin


 try
  Screen.Cursor := crHourGlass;
  Application.ProcessMessages;

    if DataSet.State = dsinsert then
    begin
     repeat
       FMedicalVisitID :=  GetSerialNumber('ckup_medical_visit_id') ;
     until getsqldata('select count(*) from ckup_medical_visit '+
     ' where ckup_medical_visit_id = '''+IntToStr(FMedicalVisitID)+''' ')=0 ;
    end
    else if  DataSet.State = dsEdit then
       FMedicalVisitID := MedicalCDS.FieldByName(
         'ckup_medical_visit_id').AsInteger;

  if DataSet.State in [dsInsert,dsEdit] then
  begin

    dataset.FieldByName('ckup_medical_visit_id').AsInteger :=
       FMedicalVisitID;
    DataSet.FieldByName('vn').AsString := FVN;

    DataSet.FieldByName('last_update').AsDateTime := DB_datetime;
    DataSet.FieldByName('staff').AsString   := FUserLogin;


    if not (DataSet.FieldByName('ckup_medical_visit_program').AsString = '') then
       Exit
    else DataSet.FieldByName('ckup_medical_visit_program').AsString := 'N';


     DetailType := checkProgDetailType(DataSet.FieldByName(
       'ckup_medical_icode').AsString).DetailTypeID;
    try
     Dataset.FieldByName('ckup_medical_visit_price').Asfloat :=
       GetSQLData('select price from nondrugitems where icode = ' +
          '"'+ DataSet.FieldByName('ckup_medical_icode').AsString+'" ');
    except

    end;
     DataSet.FieldByName('ckup_medical_visit_date').AsDateTime :=
       DB_datetime;
  end;

  if MedProgramCDs.RecordCount > 0 then
  begin
      MedProgramCDs.First;
      while not MedProgramCDs.Eof do
       begin

            if (MedProgramCDs.FieldByName('ckup_prog_detail_type_id').AsInteger = 2) or
               (MedProgramCDs.FieldByName('ckup_prog_detail_type_id').AsInteger = 3 ) then
               if CheckInputData(MedicalCDS) then
                   MedicalStamp(FnowVN,FVN,strtoint(FProgramListID),'LAB');
            if (MedProgramCDs.FieldByName('ckup_prog_detail_type_id').AsInteger = 4) then
               if CheckInputData(MedicalCDS) then
                   MedicalStamp(FnowVN,FVN,strtoint(FProgramListID),'XRAY');

            MedProgramCDs.Next;
       end;
  end;

 finally
   Screen.Cursor := crDefault;
   Application.ProcessMessages;
 end;



end;

procedure TCheckupMedicalForm.MedProgramCDsBeforePost(DataSet: TDataSet);

begin

   if DataSet.State in [dsInsert] then
  begin
     repeat
      DataSet.FieldByName('ckup_medical_service_id').AsInteger :=
        GetSerialNumber('ckup_medical_service_id');
     until getsqldata('select count(*) from ckup_medical_service '+
           ' where ckup_medical_service_id = '''+DataSet.FieldByName('ckup_medical_service_id').AsString+''' ') = 0 ;
  end;
    DataSet.FieldByName('last_update').AsDateTime := DB_datetime;
    DataSet.FieldByName('staff').AsString   := FUserLogin;

end;

procedure TCheckupMedicalForm.OperatorCDSBeforePost(DataSet: TDataSet);
begin
  if DataSet.State in [dsinsert] then
  begin
      repeat
        DataSet.FieldByName('ckup_scr_his_operate_id').AsInteger
           := GetSerialNumber('ckup_scr_his_operate_id');
      until (GetSQLData('select count(*) from ckup_scr_his_operate '+
       ' where ckup_scr_his_operate_id = '''+DataSet.FieldByName('ckup_scr_his_operate_id').AsString+''' ') = 0);
  end;
  DataSet.FieldByName('vn').AsString := FVN;
  DataSet.FieldByName('patient_hn').AsString := FHN;
end;

procedure TCheckupMedicalForm.OutLabXrayCDSBeforePost(DataSet: TDataSet);
begin
  if DataSet.State in [dsinsert] then
  begin
     repeat
         DataSet.FieldByName('ckup_out_lab_xray_id').AsInteger
           := GetSerialNumber('ckup_out_lab_xray_id');
     until (getsqldata('select count(*) from ckup_out_lab_xray '+
     ' where ckup_out_lab_xray_id = '''+DataSet.FieldByName('ckup_out_lab_xray_id').AsString+''' ')=0);
  end;
  DataSet.FieldByName('staff').AsString := username;
  DataSet.FieldByName('last_update').AsDateTime := DB_datetime;
  DataSet.FieldByName('vn').AsString := FVN;
  DataSet.FieldByName('ckup_medical_visit_id').AsInteger := FMedicalVisitID;


end;

procedure TCheckupMedicalForm.PageControlPackageNewTabCreate(Sender: TObject;
  AIndex: Integer);
     var tabNew : TcxTabSheet;
begin

 tabNew := TcxTabSheet(sender);
 tabNew.Caption := 'xxxx';
 //ShowMessage(inttostr(tabNew.TabIndex));
 //tabNew.Parent := PageControlPackage;
 PageControlPackage.Assign(tabNew);
end;

procedure TCheckupMedicalForm.PatientHistoryTabSheetShow(Sender: TObject);
begin
 SafeLoadPackage('OPDRegistryPackage.bpl');
    if not assigned(FHOSxPPatientHistoryEntryFrame) then
    begin
    FHOSxPPatientHistoryEntryFrame:=TFrame(
    ExecuteRTTIFunction('HOSxPPatientHistoryEntryFrameUnit.THOSxPPatientHistoryEntryFrame','Create',[PatientHistoryTabSheet]).AsObject);
    FHOSxPPatientHistoryEntryFrame.parent:=PatientHistoryTabSheet;
    FHOSxPPatientHistoryEntryFrame.align:=alclient;
    SetRTTIObjectProperty(FHOSxPPatientHistoryEntryFrame,'HN',fhn);
    end;
end;

procedure TCheckupMedicalForm.ScreenCDSBeforePost(DataSet: TDataSet);
var tc : TClientDataSet;
begin

    DataSet.FieldByName('last_update').AsDateTime := GetServerDateTime;
    DataSet.FieldByName('staff').AsString   := username;

  tc := TClientDataSet.Create(nil);
  tc.Data := HOSxP_GetDataSet('select * from opdscreen where vn ='''+FVN+''' ');
  if tc.RecordCount > 0 then
  begin
     tc.Edit;
//     if tc.FieldByName('bpd').IsNull then
//        tc.FieldByName('bpd').AsFloat := DataSet.FieldByName('ckup_scr_bpd').AsFloat;
//     if tc.FieldByName('bps').IsNull then
//        tc.FieldByName('bps').AsFloat := DataSet.FieldByName('ckup_scr_bps').AsFloat;
     if tc.FieldByName('bw').IsNull then
        tc.FieldByName('bw').AsFloat := DataSet.FieldByName('ckup_scr_weight').AsFloat;
     if tc.FieldByName('height').IsNull then
        tc.FieldByName('height').AsFloat := DataSet.FieldByName('ckup_scr_height').AsFloat;
//     if tc.FieldByName('pulse').IsNull then
//        tc.FieldByName('pulse').AsFloat := DataSet.FieldByName('ckup_scr_pulse').AsFloat;
//     if tc.FieldByName('temperature').IsNull then
//        tc.FieldByName('temperature').AsFloat := DataSet.FieldByName('ckup_scr_temperature').AsFloat;
//
  end else
  begin
     tc.Append;
     tc.FieldByName('hos_guid').AsString := GetNewGUID;
     tc.FieldByName('vstdate').AsDateTime := getsqldata('select vstdate from ovst where vn = '''+FVN+''' ');
     tc.FieldByName('vsttime').AsDateTime := getsqldata('select vsttime from ovst where vn = '''+FVN+''' ');

//     if tc.FieldByName('bpd').IsNull then
//        tc.FieldByName('bpd').AsFloat := DataSet.FieldByName('ckup_scr_bpd').AsFloat;
//     if tc.FieldByName('bps').IsNull then
//        tc.FieldByName('bps').AsFloat := DataSet.FieldByName('ckup_scr_bps').AsFloat;
     if tc.FieldByName('bw').IsNull then
        tc.FieldByName('bw').AsFloat := DataSet.FieldByName('ckup_scr_weight').AsFloat;
     if tc.FieldByName('height').IsNull then
        tc.FieldByName('height').AsInteger := DataSet.FieldByName('ckup_scr_height').AsInteger;
//     if tc.FieldByName('pulse').IsNull then
//        tc.FieldByName('pulse').AsFloat := DataSet.FieldByName('ckup_scr_pulse').AsFloat;
//     if tc.FieldByName('temperature').IsNull then
//        tc.FieldByName('temperature').AsFloat := DataSet.FieldByName('ckup_scr_temperature').AsFloat;
//
     tc.FieldByName('vn').AsString := FVN;
     tc.FieldByName('hn').AsString := FHN;

  end;

  if tc.State in [dsedit, dsedit] then
     tc.Post;

  if tc.ChangeCount > 0 then
  begin
     HOSxP_UpdateDelta_log(tc,'select * from opdscreen where vn ='''+FVN+''' ',
       '','',FVN);
     tc.MergeChangeLog;
  end;
  tc.Free;
end;

procedure TCheckupMedicalForm.ScreenCheckCDSBeforePost(DataSet: TDataSet);
begin
  if DataSet.State in [dsinsert] then
  begin
    repeat
     dataset.FieldByName('ckup_scr_other_chk_id').AsInteger :=
             GetSerialNumber('ckup_scr_other_chk_id');
    until getsqldata('select count(*) from ckup_scr_other_chk '+
          ' where ckup_scr_other_chk_id = '+IntToStr(dataset.FieldByName('ckup_scr_other_chk_id').AsInteger)+' ') = 0;
  end;

    DataSet.FieldByName('ckup_scr_id').AsInteger := FScreenID;
    DataSet.FieldByName('staff').AsString := FUserLogin;
    DataSet.FieldByName('last_update').AsDateTime := DB_datetime;
end;

procedure TCheckupMedicalForm.ScreenOtherCDSBeforePost(DataSet: TDataSet);
begin
 if DataSet.State in [dsinsert] then
    dataset.FieldByName('ckup_scr_other_id').AsInteger :=
             GetSerialNumber('ckup_scr_other_id');
    DataSet.FieldByName('ckup_scr_id').AsInteger := FScreenID;
    DataSet.FieldByName('staff').AsString := FUserLogin;
    DataSet.FieldByName('last_update').AsDateTime := DB_datetime;

end;

procedure TCheckupMedicalForm.setHN(const Value: string);
begin
  FHN := Value;
  ExecuteRTTIFunction('PatientInformationFormUnit.TPatientInformationFrame'
   ,'DoAddFrame',[PanelInform,FHN]);
end;

procedure TCheckupMedicalForm.setProgramListID(const Value: String);

begin
  FProgramListID := Value;
  cxGridDBTableView2Column1.GroupBy(1,true);
  cxGridDBTableView2Column2.GroupBy(1,true);
  cxGridDBTableView2Column4.GroupBy(2,true);

  cxGridDBTableView2Column1.Visible := false;
  cxGridDBTableView2Column2.Visible := false;
  cxGridDBTableView2Column4.Visible := false;

  cxGridDBColumn5.GroupBy(1,true);
  cxGridDBColumn10.GroupBy(1,true);

  cxGridDBColumn5.Visible := false;
  cxGridDBColumn10.Visible := false;



//  ThootTabSheet.TabVisible := false;
//  EyeTabSheet.TabVisible := false;
//  EarTabSheet.TabVisible  := false;

end;

procedure TCheckupMedicalForm.setVN(const Value: string);
var  hosOpdSc : TClientDataSet;
     pvdoctor : string;
     PageControl : TcxPageControl;
     cxgroup1 : TcxGroupBox;
     i: integer;

begin
  FVN := Value;
  if FVN = '' then
      Exit;
  
  Screen.Cursor := crHourGlass;
  FMedicalVisitID := 0;


  vnLock(FVN);
  cxPageControl2.ActivePageIndex := 0;
  hosOpdSc := TClientDataSet.Create(nil);



  if Assigned(Self.FOneStopServiceDM) then Exit;
  Self.FOneStopServiceDM := TOneStopServiceDM.Create(nil);
 // FOneStopServiceDM.FCheckDiagDoctor := True;
  TOneStopServiceDM.AssignDatamoduleToDataSource(Self, FOneStopServiceDM);

   SiMain.LogDebug('checkup_specialize:'+GetHOSVariable('checkup_specialize'));

   if GetHOSVariable('checkup_specialize')='Y' then
   PageControlPackage.Pages[8].TabVisible := true
   else
     PageControlPackage.Pages[8].TabVisible := false;

   if GetHOSVariable('checkup_doctor_hpi')<>'Y' then
   cxPagecontrol.Pages[1].TabVisible := false;

  SafeLoadPackage('HOSxPDoctorWorkbenchPackage.bpl');
  if (not Assigned(FDoctorWorkBenchPhysicalExaminationEntryFrame)) then
  begin
    FDoctorWorkBenchPhysicalExaminationEntryFrame :=
    TFrame(ExecuteRTTIFunction('DoctorWorkBenchPhysicalExaminationEntryFrameUnit.TDoctorWorkBenchPhysicalExaminationEntryFrame',
    'Create', [PEGroupBox]).AsObject);
    FDoctorWorkBenchPhysicalExaminationEntryFrame.Parent := PEGroupBox;
    FDoctorWorkBenchPhysicalExaminationEntryFrame.Align := alClient;

     PageControl:=Tcxpagecontrol(FDoctorWorkBenchPhysicalExaminationEntryFrame.FindComponent('cxPageControl1'));

     cxgroup1:=TcxGroupBox(FDoctorWorkBenchPhysicalExaminationEntryFrame.FindComponent('cxGroupBox1'));
      if Assigned(cxgroup1) then
      cxgroup1.Caption:='';

      if Assigned(PageControl) then
      begin

        PageControl.Pages[0].Caption:='';
       for i := 0  to PageControl.PageCount-1 do
       begin

           if i>0 then
           PageControl.Pages[i].TabVisible := false;
       end;

      end;
  end;

    SetRTTIObjectProperty(FDoctorWorkBenchPhysicalExaminationEntryFrame, 'VN', Self.FVN);
    SetRTTIObjectProperty(FDoctorWorkBenchPhysicalExaminationEntryFrame, 'OneStopServiceDM', FOneStopServiceDM);



  FnowVN := VarToStr(getsqldata('select vn from ovst where hn = '''+FHN+''' '+
 ' and '+DateFieldSQL('vstdate')+' = '''+formatdatetime('yyyy-mm-dd',DB_datetime)+''' '));

 if FnowVN = '' then
    FnowVN := FVN;

  ScreenCDS.Data := HOSxP_GetDataSet('select * from ckup_scr where vn ="'+FVN+'" ');

  if ScreenCDS.FieldByName('ckup_scr_id').AsInteger > 0 then
  begin
     ScreenCDS.Edit;
     FScreenID := ScreenCDS.FieldByName('ckup_scr_id').AsInteger;

  end else
  begin
     repeat
     FScreenID := GetSerialNumber('ckup_scr_id');
     until getsqldata('select count(*) from ckup_scr '+
     ' where ckup_scr_id = '''+IntToStr(FScreenID)+''' ') = 0;


     ScreenCDS.Append;
     ScreenCDS.FieldByName('ckup_scr_id').AsInteger := FScreenID;
     ScreenCDS.FieldByName('ckup_scr_date').AsDateTime := DB_datetime;
     ScreenCDS.FieldByName('ckup_scr_time').AsDateTime := DB_datetime;
     ScreenCDS.FieldByName('vn').AsString := FVN;


  end;

  SaveButton.Enabled := CanOfficerTaskAccess('CHECKUP_REPORT','EDIT') or
      CanOfficerTaskAccess('CHECKUP_REPORT','ADD');

  AdmitCDS.Data := hosxp_getdataset('select * from ckup_scr_his_admit '+
   ' where patient_hn = '''+FHN+''' ');

  OperatorCDS.Data := hosxp_getdataset('select * from ckup_scr_his_operate '+
  ' where patient_hn = '''+FHN+''' ');

// cxDBTextEdit1.Enabled := ScreenCDS.FieldByName('ckup_scr_smoke').AsString = 'Y';
// cxDBTextEdit2.Enabled := ScreenCDS.FieldByName('ckup_scr_drink').AsString =
//   'Y';
 cxDBTextEdit3.Enabled := ScreenCDS.FieldByName('ckup_scr_exercise').AsString =
   'Y';
 cxDBTextEdit4.Enabled := ScreenCDS.FieldByName('ckup_scr_nutrition').AsString =
   'Y';
 cxDBTextEdit15.Enabled := ScreenCDS.FieldByName('ckup_scr_operate').AsString =
   'Y';
 cxDBTextEdit22.Enabled := ScreenCDS.FieldByName('ckup_scr_food_fried').AsString =
   'Y';
// cxDBTextEdit16.Enabled := ScreenCDS.FieldByName('ckup_scr_drugs').AsString =
//   'Y';
 cxDBTextEdit23.Enabled := ScreenCDS.FieldByName('ckup_scr_coffee').AsString =
   'Y';
 cxDBLookupComboBox3.Enabled :=
   ScreenCDS.FieldByName('ckup_scr_women_no_menses').AsString = 'Y';
 cxDBTextEdit21.Enabled :=
   ScreenCDS.FieldByName('ckup_scr_women_hormon').AsString = 'Y';

 cxDBTextEdit10.Enabled :=
   ScreenCDS.FieldByName('ckup_scr_women_hormon').AsString = 'Y';

 cxDBTextEdit12.Enabled :=
   ScreenCDS.FieldByName('ckup_scr_women_hormon').AsString = 'Y';
 cxDBTextEdit11.Enabled :=
   ScreenCDS.FieldByName('ckup_scr_women_hormon').AsString = 'Y';

  if not Assigned(fVitalSignFrame) then
  begin
     fVitalSignFrame := TFrame(ExecuteRTTIFunction(
     'HOSxPCheckupVitalSignEntryFrameUnit.THOSxPCheckupVitalSignEntryFrame'
     ,'Create',[VitalSignPanel]).AsObject);
     fVitalSignFrame.Align := alClient;
     fVitalSignFrame.AutoScroll := true;
     SetRTTIObjectProperty(fVitalSignFrame,'ScreenCDS',self.ScreenCDS);
     fVitalSignFrame.Parent := VitalSignPanel;

  end;
  if not Assigned(fHistoryWorkFrame) then
  begin
     fHistoryWorkFrame := TFrame(ExecuteRTTIFunction(
     'HOSxPCheckupScreenHistoryWorkFrameUnit.THOSxPCheckupScreenHistoryWorkFrame'
     ,'Create',[HistoryWorkPanel]).AsObject);
     fHistoryWorkFrame.Align := alClient;
     fHistoryWorkFrame.AutoScroll := true;
     SetRTTIObjectProperty(fHistoryWorkFrame,'ScreenCDS',self.ScreenCDS);
     fHistoryWorkFrame.Parent := HistoryWorkPanel;

  end;

   ScreenOtherCDS.Data := hosxp_getdataset('select * from ckup_scr_other '+
     ' where ckup_scr_id ="'+IntToStr(FScreenID)+'" ');
     if ScreenOtherCDS.RecordCount = 0 then
     begin
         ScreenOtherListCDS.First;
         while not ScreenOtherListCDS.Eof do
         begin
           ScreenOtherCDS.Append;
           ScreenOtherCDS.FieldByName('ckup_scr_other_list_type_id').AsInteger :=
             ScreenOtherListCDS.FieldByName('ckup_scr_other_list_type_id').AsInteger;
           ScreenOtherCDS.Post;
           ScreenOtherListCDS.Next;
         end;
     end;

     ScreenCheckCDS.Data := hosxp_getdataset('select * from ckup_scr_other_chk '+
     ' where ckup_scr_id ="'+IntToStr(FScreenID)+'" ');
     if ScreenCheckCDS.RecordCount = 0 then
     begin
         ScreenCheckTypeCDS.First;
         while not ScreenCheckTypeCDS.Eof do
         begin
           ScreenCheckCDS.Append;
           ScreenCheckCDS.FieldByName('ckup_scr_other_chk_type_id').AsInteger :=
             ScreenCheckTypeCDS.FieldByName('ckup_scr_other_chk_type_id').AsInteger;
           ScreenCheckCDS.Post;
           ScreenCheckTypeCDS.Next;
         end;
     end;

    if ScreenCDS.RecordCount = 0 then
    begin
      hosOpdSc.Data := HOSxP_GetDataSet('select * from opdscreen where vn ="'+FVN+'" ');
      if hosOpdSc.RecordCount > 0 then
      begin
          ScreenCDS.FieldByName('ckup_scr_bps').AsFloat :=
            hosOpdSc.FieldByName('bps').AsFloat ;
          ScreenCDS.FieldByName('ckup_scr_bpd').AsFloat :=
            hosOpdSc.FieldByName('bpd').AsFloat ;
          ScreenCDS.FieldByName('ckup_scr_pulse').AsFloat :=
            hosOpdSc.FieldByName('pulse').AsFloat ;
          ScreenCDS.FieldByName('ckup_scr_weight').AsFloat :=
            hosOpdSc.FieldByName('bw').AsFloat ;
          ScreenCDS.FieldByName('ckup_scr_height').AsInteger :=
            hosOpdSc.FieldByName('height').AsInteger ;
          ScreenCDS.FieldByName('ckup_scr_temperature').AsFloat :=
            hosOpdSc.FieldByName('temperature').AsFloat ;
          ScreenCDS.FieldByName('ckup_scr_waist').AsFloat :=
            hosOpdSc.FieldByName('waist').AsFloat ;
          ScreenCDS.FieldByName('ckup_scr_bmi').AsFloat :=
            hosOpdSc.FieldByName('bmi').AsFloat ;
          ScreenCDS.FieldByName('ckup_scr_physical_exam').AsString :=
            hosOpdSc.FieldByName('pe').AsString;
      end;
    end;

  MedicalCDS.Data := HOSxP_GetDataSet('select * from ckup_medical_visit '+
  ' where vn = "'+FVN+'" and ckup_prog_id ='''+trim(FProgramListID)+''' ');

  if (length(FProgramListID)>0) and ( MedicalCDS.RecordCount = 0) then
  begin

     MedicalCDS.append;
     MedicalCDS.FieldByName('ckup_medical_visit_date').Asdatetime := DB_datetime;
     MedicalCDS.FieldByName('ckup_prog_id').AsInteger := StrToInt(FProgramListID);
     MedicalCDS.FieldByName('ckup_medical_icode').AsString := VarToStr(
           GetSQLData('select ckup_prog_icode from ckup_prog where ckup_prog_id = ' +
            '"'+FProgramListID+'" '));
       try
         MedicalCDS.FieldByName('ckup_medical_visit_price').Asfloat := GetSQLData(
            'select ckup_prog_price from ckup_prog where ckup_prog_id = ' +
            '"'+FProgramListID+'" ');
       except

       end;
     MedicalCDS.FieldByName('ckup_medical_visit_program').asstring := 'Y';
     MedicalCDS.Post;

     MedProgramCDs.Data := HOSxP_GetDataSet('select * from ckup_medical_service '+
                          ' where ckup_medical_visit_id = '''+IntToStr(
                            FMedicalVisitID)+''' ');

     AddMedProgram(strtoint(FProgramListID),FMedicalVisitID,MedProgramCDs);


  end else if MedicalCDS.RecordCount > 0 then
  begin

     MedicalCDS.Edit;
     FMedicalVisitID := MedicalCDS.FieldByName(
       'ckup_medical_visit_id').AsInteger;

     MedProgramCDs.Data := HOSxP_GetDataSet('select * from ckup_medical_service '+
           ' where ckup_medical_visit_id = '''+IntToStr(FMedicalVisitID)+''' ');
//           +' and ckup_prog_detail_type_id = 1 ');

     MedProgramCDs.Filtered := false;
     MedProgramCDs.Filter := ' ckup_prog_detail_type_id in (2,3,4) ';
     MedProgramCDs.Filtered := true;

     if MedProgramCDs.RecordCount = 0 then
       AddMedProgram(strtoint(FProgramListID),FMedicalVisitID,MedProgramCDs)
     else begin
        MedProgramCDs.First;
        while not MedProgramCDs.Eof do
        begin

          if (MedProgramCDs.FieldByName('ckup_prog_detail_type_id').AsInteger = 2) or
             (MedProgramCDs.FieldByName('ckup_prog_detail_type_id').AsInteger = 3 ) then
          begin
             if CheckInputData(MedicalCDS) then
                 cxTabSheet7.ImageIndex := 1;

          end;

          if (MedProgramCDs.FieldByName('ckup_prog_detail_type_id').AsInteger = 4) then
          begin
             if CheckInputData(MedicalCDS) then
                 cxTabSheet8.ImageIndex := 1;
          end;

          MedProgramCDs.Next;
        end;
     end;

     MedProgramCDs.Filtered := false;
     MedProgramCDs.Filter := ' ckup_prog_detail_type_id in (1) ';
     MedProgramCDs.Filtered := true;

  end;

  AddTabBody(FMedicalVisitID
        ,strtoint(FProgramListID));

  OutLabXrayCDS.Data := hosxp_getdataset('select * from ckup_out_lab_xray '+
  ' where vn='''+FVN+''' ');

  if OutLabXrayCDS.RecordCount > 0 then
      OutLabXrayTabSheet.ImageIndex := 1;

  checkupOVSTCDS.Data := HOSxP_GetDataSet('select * from ckup_ovst '+
  ' where vn= '''+FVN+''' and ckup_prog_id = '''+FProgramListID+''' ');

  if checkupOVSTCDS.RecordCount > 0 then
  begin
     checkupOVSTCDS.Edit;

     if getsqldata('select count(pt.ckup_prog_detail_type_id) '+
    ' from ckup_prog_detail pt '+
    ' where pt.ckup_prog_id = '''+FProgramListID+'''  '+
    ' and pt.ckup_prog_detail_type_id in (2,3)') > 0 then
     begin
          checkupOVSTCDS.FieldByName('ckup_package_lab').AsString := 'Y' ;
          LabGroub.Visible := true;
          labNormalRadio.Checked :=
              checkupOVSTCDS.FieldByName('ckup_lab_result').AsString = 'Y';
          labAbNormalRadio.Checked :=
              checkupOVSTCDS.FieldByName('ckup_lab_result').AsString = 'N';

     end
     else begin
        checkupOVSTCDS.FieldByName('ckup_package_lab').AsString := 'N' ;
        LabGroub.Visible := false;

     end;

   if getsqldata('select count(pt.ckup_prog_detail_type_id) '+
    ' from ckup_prog_detail pt '+
    ' where pt.ckup_prog_id = '''+FProgramListID+'''  '+
    ' and pt.ckup_prog_detail_type_id = 4') > 0 then
   begin
       checkupOVSTCDS.FieldByName('ckup_package_xray').AsString := 'Y' ;
       XrayGroup.Visible := true;
       xrayNornalRadio.Checked :=
              checkupOVSTCDS.FieldByName('ckup_xray_result').AsString = 'Y';
       xrayAbNormalRadio.Checked :=
              checkupOVSTCDS.FieldByName('ckup_xray_result').AsString = 'N';

   end
   else begin
      checkupOVSTCDS.FieldByName('ckup_package_xray').AsString := 'N'  ;
      XrayGroup.Visible := false;
   end;

   try
        SiMain.LogWarning('ckup_ovst_id ...............===> '+checkupOVSTCDS.FieldByName('ckup_ovst_id').AsString );
    if not checkupOVSTCDS.FieldByName('ckup_ovst_id').IsNull then    //add doctor
    begin

     if GetSQLData('select count(ckup_pre_visit_doctor) from ckup_pre_visit ' +
                ' where ckup_ovst_id = ''' + checkupOVSTCDS.FieldByName('ckup_ovst_id').AsString+ ''' ') > 0 then
                begin

                  if  (checkupOVSTCDS.FieldByName('ckup_ovst_doctor').IsNull) or (checkupOVSTCDS.FieldByName('ckup_ovst_doctor').asstring ='')  then
                      begin
                        SiMain.LogWarning('Command : Ckup have Doctor');

                        checkupOVSTCDS.FieldByName('ckup_ovst_doctor').AsString :=  GetSQLData('select ckup_pre_visit_doctor from ckup_pre_visit ' +
                                              ' where ckup_ovst_id = ''' + checkupOVSTCDS.FieldByName('ckup_ovst_id').AsString+ ''' ');
                        checkupOVSTCDS.FieldByName('ckup_ovst_doctor_pe').AsString  := checkupOVSTCDS.FieldByName('ckup_ovst_doctor').AsString;
//                        pvdoctor :=  GetSQLData('select ckup_pre_visit_doctor from ckup_pre_visit ' +
//                                              ' where ckup_ovst_id = ''' + checkupOVSTCDS.FieldByName('ckup_ovst_id').AsString+ ''' ');
//
//                      checkupOVSTCDS.FieldByName('ckup_ovst_doctor').AsString := pvdoctor;
//
//                        checkupOVSTCDS.FieldByName('ckup_pre_visit_staff').AsString :=   GetSQLData('select officer_login_name from officer ' +
//                                                   ' where officer_doctor_code =  ''' + pvdoctor +''' ');
//
//                      cxDBLookupComboBox4.DataBinding.DataField := 'ckup_pre_visit_staff';       //
//                      end else
//                      begin
//                         SiMain.LogWarning('Command : Ckup have Doctor  II ');
//                         cxDBLookupComboBox4.DataBinding.DataField := 'ckup_pre_visit_staff';
//                         checkupOVSTCDS.FieldByName('ckup_pre_visit_staff').AsString :=  cxDBLookupComboBox4.EditValue;
//                         checkupOVSTCDS.FieldByName('ckup_ovst_doctor').AsString :=  GetSQLData('select officer_doctor_code from  officer '+
//                                              ' where officer_login_name = ''' + cxDBLookupComboBox4.EditValue + '''  ')  ;
                      end;

                end else
                    begin

                       checkupOVSTCDS.FieldByName('ckup_ovst_doctor').AsString:=fdoctor_code;
                        checkupOVSTCDS.FieldByName('ckup_ovst_doctor_pe').AsString:=fdoctor_code;
//                      if not checkupOVSTCDS.FieldByName('ckup_pre_visit_staff').IsNull then
//                        begin
//                             SiMain.LogWarning('Command : Nause or Doctor or (Ckup no doctor) II ');
//                            cxDBLookupComboBox4.DataBinding.DataField := 'ckup_pre_visit_staff';
//                            checkupOVSTCDS.FieldByName('ckup_pre_visit_staff').AsString :=  cxDBLookupComboBox4.EditValue;
//                            checkupOVSTCDS.FieldByName('ckup_ovst_doctor').AsString :=  GetSQLData('select officer_doctor_code from  officer '+
//                               ' where officer_login_name = ''' + cxDBLookupComboBox4.EditValue + '''  ')  ;
//                        end;

                           SiMain.LogWarning('Command : Nause or Doctor or (Ckup no doctor) ');

                    end;

    end;

   except on E: Exception do  simain.LogError('ERROR ckup_ovst_id in doctor : '+ E.Message);
   end;




  end else
  begin
//    checkupOVSTCDS.Append;
//    checkupOVSTCDS.FieldByName('ckup_ovst_doctor').AsString:=fdoctor_code;
//    checkupOVSTCDS.FieldByName('ckup_ovst_doctor_pe').AsString:=fdoctor_code;
  end;
  ShowLabTab;
  otherVisitLabXrayCDS.Data := hosxp_getdataset('select * from ckup_other_visit_lab_xray '+
  ' where ckup_ovst_id = '''+checkupOVSTCDS.FieldByName('ckup_ovst_id').AsString+''' ');
  
  Visit2Click(self);

  Screen.Cursor := crDefault;

 hosOpdSc.Free;
end;

procedure TCheckupMedicalForm.ShowDiagTab;
begin

   SafeLoadPackage('HOSxPSubModulePackage.bpl');

  if not Assigned(fDxFrame) then
  begin
    HOSxPSubModuleOneStopServiceDM := TDataModule(ExecuteRTTIFunction(
      'HOSxPSubModuleOneStopServiceDMU.THOSxPSubModuleOneStopServiceDM',
      'Create',[Self]).AsObject);
    fDxFrame := TFrame(ExecuteRTTIFunction(
      'HOSxPSubModuleOneStopServiceDiagnosisEntryUnit.THOSxPSubModuleOneStopServiceDiagnosisEntryFrame',
      'Create',[TabSheetDiag]).AsObject);
    fDxFrame.Parent := TabSheetDiag;
    fDxFrame.Align := alclient;
    SetRTTIObjectProperty(fDxFrame,'HOSxPSubModuleOneStopServiceDM',
        HOSxPSubModuleOneStopServiceDM);
  end;

  ExecuteRTTIObjectMethod(HOSxPSubModuleOneStopServiceDM,'PrepareVisitData',
    [FVN]);
end;

procedure TCheckupMedicalForm.ShowLabTab;

begin

   SafeLoadPackage('HOSxPLabOrderPackage.bpl');
   if not Assigned(fLabFrame) then
   begin
     fLabFrame := TFrame(ExecuteRTTIFunction(
        'HOSxPLabOrderHistoryListFrameUnit.THOSxPLabOrderHistoryListFrame',
        'Create',[cxTabSheet9]).AsObject);

     SetRTTIObjectProperty(fLabFrame,'VN',FVN);
     SetRTTIObjectProperty(fLabFrame,'HN',FHN);

//     if not CanOfficerTaskAccess('CHECKUP_REPORT','ADD') then
//     begin
         ExecuteRTTIObjectMethod(fLabFrame,'SetReadOnly',[]);
//     end;

     if checkupOVSTCDS.FieldByName('ckup_ovst_id').AsString <>'' then
     fLabList := GetSQLCommaListText('select lab_order_number from ckup_other_visit_lab_xray '+
    ' where ckup_ovst_id = '''+
    checkupOVSTCDS.FieldByName('ckup_ovst_id').AsString+''' ');

     if fLabList = '' then
        fLabList := '-999';

      if not checkupOVSTCDS.FieldByName('lab_order_number_list').IsNull then
         fLabList := fLabList+','+
           checkupOVSTCDS.FieldByName('lab_order_number_list').AsString
      else if not checkupOVSTCDS.FieldByName('lab_order_number').isnull then
        fLabList := fLabList+','+
           checkupOVSTCDS.FieldByName('lab_order_number').AsString;

   end;

   simain.logwarning('lab list :'+fLabList);
   with fLabFrame.FindComponent('LabHeadCDS') as TClientDataSet do
   begin
    Filtered := false;
    Filter := ' lab_order_number in ('+fLabList+')';
    filtered := true;

    if Assigned(FindField('confirm_report'))  then
       if FieldByName('confirm_report').AsString = 'Y' then
          cxTabSheet7.ImageIndex := 1;
   end;

   cxGrid3.Visible := false;

   fLabFrame.Parent := cxTabSheet9;
   fLabFrame.Align := alClient;
end;

procedure TCheckupMedicalForm.ShowXrayTab;

begin
  if not Assigned(fXrayFrame) then
  begin
   SafeLoadPackage('HOSxPRadiologyPackage.bpl');
   fXrayFrame := TFrame(ExecuteRTTIFunction('HOSxPXRayOrderHistoryListFrameUnit.THOSxPXRayOrderHistoryListFrame',
    'Create',[cxTabSheet8]).AsObject);

   SetRTTIObjectProperty(fXrayFrame,'VN',FVN);
   SetRTTIObjectProperty(fXrayFrame,'HN',FHN);
//   if not CanOfficerTaskAccess('CHECKUP_REPORT','ADD') then
//   begin
       ExecuteRTTIObjectMethod(fXrayFrame,'SetViewOnlyMode',[]);
//   end;
   cxGrid6.Visible := false;

   fxRayList := GetSQLCommaListText('select xn from ckup_other_visit_lab_xray '+
    ' where ckup_ovst_id = '''+
    checkupOVSTCDS.FieldByName('ckup_ovst_id').AsString+''' ');

    if fxRayList = '' then
      fxRayList := '-999';

    if not checkupOVSTCDS.FieldByName('xray_xn_list').IsNull then
    begin
      if fxRayList = '-999' then
        fxRayList := checkupOVSTCDS.FieldByName('xray_xn_list').AsString
      else
       fxRayList := fxRayList+','+
         checkupOVSTCDS.FieldByName('xray_xn_list').AsString;
    end;
  end;

    simain.logwarning('xray list :'+fxRayList);

  with TClientDataSet(fXrayFrame.FindComponent('XRayReportCDS')) do
  begin
     Filtered := false;
     filter := ' xn in ('+fxRayList+') ';
     filtered := true;

     if Assigned(FindField('confirm_radiology'))  then
       if FieldByName('confirm_radiology').AsString = 'Y' then
          cxTabSheet8.ImageIndex := 1;
  end;
   fXrayFrame.Parent := cxTabSheet8;
   fXrayFrame.Align := alClient;
end;

procedure TCheckupMedicalForm.TabDigitalCertShow(Sender: TObject);
begin

  if (not Assigned(FDigitalCertFrame)) then
  begin
    FDigitalCertFrame :=
    TFrame(ExecuteRTTIFunction('HOSxPCheckupDigitalCertListFrameUnit.THOSxPCheckupDigitalCertListFrame',
    'Create', [TabMedicationOrder]).AsObject);
    FDigitalCertFrame.Parent := TabDigitalCert;
    FDigitalCertFrame.Align := alclient;
  end;

  SetRTTIObjectProperty(FDigitalCertFrame, 'VN', Self.FVN);
  SetRTTIObjectProperty(FDigitalCertFrame, 'HN', Self.FHN);
  SetRTTIObjectProperty(FDigitalCertFrame, 'ProgramListID', checkupOVSTCDS.FieldByName('ckup_ovst_id').AsInteger);
end;

procedure TCheckupMedicalForm.TabMedicationOrderShow(Sender: TObject);
begin
   SafeLoadPackage('HOSxPMedicationOrderPackage.bpl');
  if (not Assigned(FMedicationOrderFrame)) then
  begin
    FMedicationOrderFrame :=
    TFrame(ExecuteRTTIFunction('HOSxPMedicationOrderFrameUnit.THOSxPMedicationOrderFrame',
    'Create', [TabMedicationOrder]).AsObject);
    FMedicationOrderFrame.Parent := TabMedicationOrder;
    FMedicationOrderFrame.Align := alclient;
  end;
  SetRTTIObjectProperty(FMedicationOrderFrame, 'VN', Self.FVN);
end;

procedure TCheckupMedicalForm.TabSheetDiagShow(Sender: TObject);
begin
  ShowDiagTab;
end;

procedure TCheckupMedicalForm.VisibleButton;
var i,j,k : integer;

begin

 try
  BorderStyle := bsNone;
  Align := alClient;
  cxGroupBox1.Visible := false;
  PanelInform.Visible := false;
  Panel2.Visible := false;
  SaveButton.Visible := false;
  CloseButton.Visible := false;
  cxGrid4DBTableView1.OptionsSelection.CellSelect := false;
  cxGrid5DBTableView1.OptionsSelection.CellSelect := false;

  cxGrid7DBTableView1.OptionsSelection.CellSelect := false;

  for j := 0 to dxLayoutControl2.ControlCount-1 do
  begin
     try
         TcxCustomTextEdit(dxLayoutControl2.Controls[j]).Properties
            .ReadOnly := true;
     except
     end;
  end;

  for i := 0 to dxLayoutControl1.ControlCount-1 do
  begin
    try
        TcxCustomTextEdit(dxLayoutControl1.Controls[i]).Properties.ReadOnly := true;
    except
    end;
  end;

  if ThootTabSheet.Visible then
     fHOSxPCheckupToothEntryFrame.ReadOnly;
  if EyeTabSheet.Visible then
     fHOSxPCheckupEyeEntryFrame.ReadOnly;
  if EarTabSheet.Visible then
     fHOSxPCheckupEarEntryFrame.ReadOnly;
  if LungSheet.Visible then
      fHOSxPCheckupCapacityLungFrame.ReadOnly;
  if LeadSheet.Visible then
      fHOSxPCheckupLeadFrame.ReadOnly;

  except

 end; vnUnLock(FVN);
end;

procedure TCheckupMedicalForm.visit1Click(Sender: TObject);
var ResultCDS : TClientDataSet;
 medicode : string;
 choiceIcode, choiceVN : string;
 typeid : integer;
begin

     try
       CheckupLabXrayResultOtherVisitForm := TCheckupLabXrayResultOtherVisitForm.Create(application);
       CheckupLabXrayResultOtherVisitForm.VN := FVN;
       CheckupLabXrayResultOtherVisitForm.HN := FHN;
       CheckupLabXrayResultOtherVisitForm.ShowModal;
       choiceIcode :=  CheckupLabXrayResultOtherVisitForm.icode;
       typeid := CheckupLabXrayResultOtherVisitForm.ordertypeid;
       choiceVN := CheckupLabXrayResultOtherVisitForm.VN;

     finally
       CheckupLabXrayResultOtherVisitForm.Free;
     end;

    if MedProgramCDs.RecordCount = 0 then
       Exit;
    if choiceVN = '' then
       Exit;
    if choiceIcode = '' then
       Exit;

   MedProgramCDs.DisableControls;
   ResultCDS := TClientDataSet.Create(nil);

      MedProgramCDs.Filtered := false;
        if typeid = 3 then
        begin
         MedProgramCDs.Filter := ' nondrug_group_icode = '+QuotedStr(
           choiceIcode);
        end else if typeid = 2  then
        begin
          MedProgramCDs.Filter := ' nondrug_icode = '+QuotedStr(
           choiceIcode);
        end else if typeid = 4  then
         MedProgramCDs.Filter := ' nondrug_icode = '+QuotedStr(
           choiceIcode);
      MedProgramCDs.Filtered := true;
      MedProgramCDs.First;
         while not MedProgramCDs.Eof do
         begin
           MedProgramCDs.Edit;
            medicode := MedProgramCDs.FieldByName(
                   'ckup_med_serv_items_code').AsString;
            case MedProgramCDs.FieldByName('ckup_prog_detail_type_id').AsInteger of
             2,3 : begin

                ResultCDS.data := HOSxP_GetDataSet(' select o.lab_items_code, i.icode, h.result_note '+
                  '  ,o.lab_order_result ,o.lab_order_remark, h.report_date    '+
                  ' from lab_head h     '+
                  ' inner join lab_order o on h.lab_order_number = o.lab_order_number  '+
                  ' inner join lab_items i on o.lab_items_code = i.lab_items_code '+
                  ' where h.vn = "'+choiceVN+'" and i.lab_items_code = "'+medicode+'" ');

                MedProgramCDs.FieldByName('ckup_med_serv_result').AsString
                   := ResultCDS.FieldByName('lab_order_result').AsString;
                try
                    MedProgramCDs.FieldByName('ckup_med_serv_result_date').AsDateTime
                   := ResultCDS.FieldByName('report_date').AsDateTime;
                except

                end;

                 MedProgramCDs.FieldByName('ckup_med_serv_note').AsString
                   := ResultCDS.FieldByName('lab_order_remark').AsString;

             end;
             4 : begin
                ResultCDS.Data := HOSxP_GetDataSet(' select h.vn, r.report_text, '+
                ' r.normal, r.xray_note, r.report_date '+
                ' from xray_head h '+
                ' inner join xray_report r on h.vn = r.vn   '+
                ' inner join xray_items i on r.xray_items_code = ' +
                 'i.xray_items_code ' +
                 ' where h.vn ="'+choiceVN+'" and i.xray_items_code ="'+medicode+'"');

                 MedProgramCDs.FieldByName('ckup_med_serv_result').AsString
                      := ResultCDS.FieldByName('report_text').AsString;
                 MedProgramCDs.FieldByName('ckup_med_serv_note').AsString
                      := ResultCDS.FieldByName('xray_note').AsString;
                 try
                   MedProgramCDs.FieldByName('ckup_med_serv_result_date').AsDateTime
                   := ResultCDS.FieldByName('report_date').AsDateTime;
                 except

                 end;

                   if ResultCDS.FieldByName('report_text').AsString = '' then
                    if ResultCDS.FieldByName('normal').AsString = 'Y' then
                         MedProgramCDs.FieldByName(
                           'ckup_med_serv_result').AsString  := 'ปกติ' ;
             end;

            end;

              MedProgramCDs.Post;
              MedProgramCDs.Next;
         end;
         MedProgramCDs.Filtered := false;
         ResultCDS.Free;

  if typeid = 4 then
     PageControlPackage.ActivePage := cxTabSheet8
  else PageControlPackage.ActivePage := cxTabSheet7;
  MedProgramCDs.EnableControls;
end;

procedure TCheckupMedicalForm.Visit2Click(Sender: TObject);
var ResultCDS : TClientDataSet;
 medicode : string;
begin
  MedProgramCDs.DisableControls;
    if MedProgramCDs.RecordCount = 0 then
       Exit;
  try
    ResultCDS := TClientDataSet.Create(nil);

     MedProgramCDs.First;
     while not MedProgramCDs.Eof do
     begin

        medicode := MedProgramCDs.FieldByName('ckup_med_serv_items_code').AsString;
       if MedProgramCDs.FieldByName(
          'ckup_med_serv_result_date').Asstring = '' then
       begin
          MedProgramCDs.Edit;
          case MedProgramCDs.FieldByName('ckup_prog_detail_type_id').AsInteger of
           2,3 : begin
              ResultCDS.data := HOSxP_GetDataSet(' select o.lab_items_code, i.icode, h.result_note '+
                '  ,o.lab_order_result ,o.lab_order_remark, h.report_date    '+
                ' from lab_head h     '+
                ' inner join lab_order o on h.lab_order_number = o.lab_order_number  '+
                ' inner join lab_items i on o.lab_items_code = i.lab_items_code '+
                ' where h.vn = "'+fvn+'" and i.lab_items_code = "'+medicode+'" ');

              if not ResultCDS.FieldByName('report_date').IsNull then
              begin
               MedProgramCDs.FieldByName('ckup_med_serv_result').AsString
                 := ResultCDS.FieldByName('lab_order_result').AsString;
                MedProgramCDs.FieldByName('ckup_med_serv_result_date').AsDateTime
                 := ResultCDS.FieldByName('report_date').AsDateTime;
               MedProgramCDs.FieldByName('ckup_med_serv_note').AsString
                 := ResultCDS.FieldByName('lab_order_remark').AsString;
                 cxTabSheet7.ImageIndex := 1;
              end;
           end;
           4 : begin
              ResultCDS.Data := HOSxP_GetDataSet(' select h.vn, r.report_text, '+
              ' r.normal, r.xray_note, r.report_date '+
              ' from xray_head h '+
               ' inner join xray_report r on h.vn = r.vn   '+
               ' inner join xray_items i on r.xray_items_code = i.xray_items_code ' +
               ' where h.vn ="'+fvn+'" and i.xray_items_code ="'+medicode+'"');
              if not ResultCDS.FieldByName('report_date').IsNull then
              begin
               MedProgramCDs.FieldByName('ckup_med_serv_result').AsString
                    := ResultCDS.FieldByName('report_text').AsString;
               MedProgramCDs.FieldByName('ckup_med_serv_note').AsString
                    := ResultCDS.FieldByName('xray_note').AsString;


               MedProgramCDs.FieldByName('ckup_med_serv_result_date').AsDateTime
                 := ResultCDS.FieldByName('report_date').AsDateTime;

                 if ResultCDS.FieldByName('report_text').AsString = '' then
                  if ResultCDS.FieldByName('normal').AsString = 'Y' then
                       MedProgramCDs.FieldByName(
                         'ckup_med_serv_result').AsString  := 'ปกติ' ;

                  cxTabSheet8.ImageIndex := 1;
              end;

           end;

          end;
          MedProgramCDs.Post;
       end;

          MedProgramCDs.Next;
     end;

  finally
       ResultCDS.Free;
  end;

  PageControlPackage.ActivePage := cxTabSheet7;

  MedProgramCDs.EnableControls;

end;

procedure TCheckupMedicalForm.visit3Click(Sender: TObject);
var useResult : TStringList;
begin
  useResult := TStringList.Create;
 try

  useResult.Delimiter := ';';
  useResult.DelimitedText := ExecuteRTTIFunction(
    'CheckupLabXrayResultOtherVisitFormUnit.TCheckupLabXrayResultOtherVisitForm',
    'DoShowFormUseOrder',[FHN]).AsString;
  if trim(useResult.Text) = '' then
     Exit;

  if ((useResult[0] = 'LAB') and (not otherVisitLabXrayCDS.Locate('lab_order_number',StrToInt(useResult[2]),[])))
    or ((useResult[0] = 'XRY') and (not otherVisitLabXrayCDS.Locate('xn',StrToInt(useResult[2]),[]))) then
  begin
     otherVisitLabXrayCDS.Append;
    repeat
      otherVisitLabXrayCDS.FieldByName('ckup_other_visit_lab_xray_id').AsInteger :=
        GetSerialNumber('ckup_other_visit_lab_xray_id');
    until getsqldata('select count(*) from ckup_other_visit_lab_xray '+
    ' where ckup_other_visit_lab_xray_id = '''+
    otherVisitLabXrayCDS.FieldByName('ckup_other_visit_lab_xray_id').AsString+''' ') = 0;
  end;

  otherVisitLabXrayCDS.FieldByName('other_order_type').AsString := useResult[0];
  otherVisitLabXrayCDS.FieldByName('use_vn').AsString := useResult[1];
  if useResult[0] = 'LAB' then
   otherVisitLabXrayCDS.FieldByName('lab_order_number').AsInteger := StrToInt(useResult[2])
  else
   otherVisitLabXrayCDS.FieldByName('xn').AsInteger := StrToInt(useResult[2]);
  otherVisitLabXrayCDS.FieldByName('staff').AsString := username;
  otherVisitLabXrayCDS.FieldByName('last_update').AsDateTime := GetServerDateTime;
  otherVisitLabXrayCDS.FieldByName('ckup_ovst_id').AsInteger := checkupOVSTCDS.FieldByName('ckup_ovst_id').AsInteger;
  otherVisitLabXrayCDS.Post;


  if useResult[0] = 'LAB' then
  begin
     fLabList := fLabList+','+otherVisitLabXrayCDS.FieldByName('lab_order_number').AsString;
     ShowLabTab;
  end
  else begin
    fxRayList := fxRayList+','+
      otherVisitLabXrayCDS.FieldByName('xn').AsString;
    ShowXrayTab;
  end;

 finally
   useResult.Free;
 end;

end;
   initialization
TCheckupMedicalForm.classname;
end.
