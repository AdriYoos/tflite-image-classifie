# TF Lite Flutter Demo

App móvil en Flutter que ejecuta inferencia *on-device* con **TensorFlow Lite** (MobileNet v1 224x224). Permite seleccionar una imagen desde la galería o tomar una foto, correr el modelo y mostrar la **predicción** y su **confianza**.

## Qué hace

- Carga el modelo `assets/models/mobilenet_v1_1.0_224.tflite` al iniciar.
- Permite **Seleccionar Imagen** (galería) o **Tomar Foto** (cámara).
- Preprocesa la imagen a `224x224` y normaliza RGB a `[0,1]`.
- Ejecuta el modelo y muestra `Predicción` + `Confianza` usando `assets/models/labels.txt`.

## Capturas

![Pantalla principal](assets/docs/screen_main.png)

![Resultado de inferencia](/assets/docs/screen_result.png)

## Ejecutar

```bash
flutter pub get
flutter run
```

## Notas

- Código principal: `lib/main.dart`
- Servicio de inferencia: `lib/service.dart`
