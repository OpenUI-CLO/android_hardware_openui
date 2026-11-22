# hardware/openui

Codigo propio de OpenUI para el arbol QSSI 16 de tucana.

- interfaces/btconfigstore (1.0 y 2.0) y interfaces/capabilityconfigstore (1.0): copiadas de
  LineageOS android_vendor_qcom_opensource_interfaces (lineage-23.2, eb976d9d55f8; L3), sin cambios. Su
  hidl_package_root no fija ruta y toma la de su Android.bp. Las pide el Bluetooth del system (libbtconfigstore_qti) y libplatformconfig.
  No son las .hal originales de QTI: su hash no coincide con el de los blobs de la MIUI R. Se aceptan por
  metodos y se prueban en H8 (DV20 de docs/vendor-android16.md).
