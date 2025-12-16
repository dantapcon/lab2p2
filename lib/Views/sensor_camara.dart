import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class sensor_camara extends StatefulWidget {
  const sensor_camara({super.key});

  @override
  State<sensor_camara> createState() => _sensor_camaraState();
}

class _sensor_camaraState extends State<sensor_camara> {
 File? _imageFile;
  _selectImage(ImageSource source) async {
    ImagePicker picker = ImagePicker();
    XFile? image = await picker.pickImage(source: source);
    if (image != null) {
      _imageFile = File(image.path);
    }
    setState(() {});
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SizedBox(
          width: double.infinity,
          child: Padding(
            padding:
                const EdgeInsets.symmetric(vertical: 14.0, horizontal: 7.0),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 10.0, horizontal: 50.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Stack(
                        alignment: AlignmentDirectional.bottomEnd,
                        children: [
                          Center(
                            child: SizedBox.square(
                              dimension: 150,
                              child: ClipOval(
                                child: _imageFile != null
                                    ? Image.file(_imageFile!)
                                    : Container(),
                              ),
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Tooltip(
                                message: "Tomar Foto",
                                child: ElevatedButton(
                                    onPressed: () {
                                      _selectImage(ImageSource.camera);
                                    },
                                    child: const Icon(Icons.camera)),
                              ),
                              Tooltip(
                                message: "Seleccionar Foto",
                                child: ElevatedButton(
                                    onPressed: () {
                                      _selectImage(ImageSource.gallery);
                                    },
                                    child: const Icon(Icons.image)),
                              ),
                            ],
                          )
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
