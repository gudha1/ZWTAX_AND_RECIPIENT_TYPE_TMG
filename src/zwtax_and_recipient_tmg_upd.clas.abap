CLASS zwtax_and_recipient_tmg_upd DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES IF_OO_ADT_CLASSRUN .
 CLASS-METHODS UPLOADDATA .
 CLASS-METHODS deleteDATA .

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZWTAX_AND_RECIPIENT_TMG_UPD IMPLEMENTATION.


  METHOD deletedata.
  deLETE frOM zwt_an_re_ty_tab  .
  endMETHOD.


  METHOD if_oo_adt_classrun~main .

  ME->deletedata(  ) .
  ME->uploaddata(  ) .

  ENDMETHOD.


  METHOD UPLOADDATA .

  DATA : LTTABLE TYPE TABLE OF zwt_an_re_ty_tab.
         LTTABLE = VALUE #(
         ( withholding_tax_type = '1H' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = '1H' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = '1Z' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = '1Z' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = '3H' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = '3H' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = '3I' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = '3I' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = '4H' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = '4H' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = '4I' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = '4I' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = '4Q' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = '4Q' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = '5Q' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = '5Q' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = '6Y' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = '6Y' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'A1' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'A5' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'A5' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'A6' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'A6' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'AA' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'AB' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'AB' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'AC' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'AC' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'AP' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'AP' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'AQ' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'AQ' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'AS' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'AS' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'AT' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'AT' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'C0' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'C0' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'C5' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'C5' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'C7' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'C7' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'CB' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'CB' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'D0' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'D0' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'D3' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'D3' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'D5' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'D5' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'D7' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'D7' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'G0' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'G0' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'G5' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'G5' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'G6' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'G6' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'G7' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'G7' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'H1' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'H1' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'H2' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'H2' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'I0' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'I0' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'I1' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'I1' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'I5' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'I5' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'I6' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'I6' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'J0' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'J0' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'J3' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'J3' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'J4' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'J4' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'J5' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'J5' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'J7' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'J7' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'J8' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'J8' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'J9' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'J9' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'JA' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'JA' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'K3' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'K3' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'K4' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'K4' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'L0' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'L0' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'L1' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'L1' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'L5' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'L5' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'L6' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'L6' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'M0' recipient_type = '02'  text = 'Individual' )
         ( withholding_tax_type = 'M0' recipient_type = '03'  text = 'Hindu Undivided family' )
         ( withholding_tax_type = 'M0' recipient_type = '04'  text = 'AOP not consisting companies' )
         ( withholding_tax_type = 'M0' recipient_type = '05'  text = 'AOP consisting companies' )
         ( withholding_tax_type = 'M0' recipient_type = '06'  text = 'Co Op Society' )
         ( withholding_tax_type = 'M0' recipient_type = '07'  text = 'Firm' )
         ( withholding_tax_type = 'M0' recipient_type = '08'  text = 'Body of Individuals' )
         ( withholding_tax_type = 'M0' recipient_type = '09'  text = 'Artificial Judicial Person' )
         ( withholding_tax_type = 'M0' recipient_type = '10'  text = 'Others' )
         ( withholding_tax_type = 'M0' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'M0' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'M1' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'M1' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'M2' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'M2' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'M5' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'M5' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'M6' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'M6' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'M7' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'M7' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'RZ' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'RZ' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'SA' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'SA' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'SC' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'SC' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'Y6' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'Y6' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'Z1' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'Z1' recipient_type = 'OT'  text = 'Others' )
         ( withholding_tax_type = 'ZR' recipient_type = 'CO'  text = 'Company' )
         ( withholding_tax_type = 'ZR' recipient_type = 'OT'  text = 'Others' ) ).


         MODIFY zwt_an_re_ty_tab FROM TABLE @LTTABLE .
         COMMIT WORK AND WAIT .
  ENDMETHOD.
ENDCLASS.
