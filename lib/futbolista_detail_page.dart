import 'package:flutter/material.dart';
import 'futbolista_model.dart';


class FutbolistaDetailPage extends StatefulWidget {
  final Futbolista futbolista;
  const FutbolistaDetailPage(this.futbolista, {super.key});

  @override
  // ignore: library_private_types_in_public_api
  _FutbolistaDetailPageState createState() => _FutbolistaDetailPageState();
}

class _FutbolistaDetailPageState extends State<FutbolistaDetailPage> {
  final double futbolistaAvatarSize = 150.0;
  double _sliderValue = 10.0;
  // Vueltas que ha dado la foto (cada toque suma 1)
  double vueltas = 0;

  Widget get addYourRating {
    return Column(
      children: <Widget>[
        Container(
          padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Flexible(
                flex: 1,
                child: Slider(
                  activeColor: const Color(0xFF1B5E20),
                  min: 0.0,
                  max: 10.0,
                  value: _sliderValue,
                  onChanged: (newRating) {
                    setState(() {
                      _sliderValue = newRating;
                    });
                  },
                ),
              ),
              Container(
                  width: 50.0,
                  alignment: Alignment.center,
                  child: Text(
                    '${_sliderValue.toInt()}',
                    style: const TextStyle(color: Colors.black, fontSize: 25.0),
                  )),
            ],
          ),
        ),
        submitRatingButton,
      ],
    );
  }

  void updateRating() {
    if (_sliderValue < 5) {
      _ratingErrorDialog();
    } else {
      setState(() {
        widget.futbolista.rating = _sliderValue.toInt();
      });
    }
  }

  Future<void> _ratingErrorDialog() async {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('Error!'),
            content: const Text('¡Venga ya! Ponle al menos un 5'),
            actions: <Widget>[
              TextButton(
                child: const Text('Try Again'),
                onPressed: () => Navigator.of(context).pop(),
              )
            ],
          );
        });
  }

  Widget get submitRatingButton {
    return ElevatedButton(
      onPressed: () => updateRating(),
      child: const Text('Submit'),
    );
  }

  Widget get futbolistaImage {
    return Hero(
      tag: widget.futbolista,
      child: GestureDetector(
        // Al tocar la foto, sumamos una vuelta y se repinta
        onTap: () {
          setState(() {
            vueltas += 1;
          });
        },
        child: AnimatedRotation(
          turns: vueltas,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOutBack,
          child: Container(
            height: futbolistaAvatarSize,
            width: futbolistaAvatarSize,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: const [
                  BoxShadow(offset: Offset(1.0, 2.0), blurRadius: 2.0, spreadRadius: -1.0, color: Color(0x33000000)),
                  BoxShadow(offset: Offset(2.0, 1.0), blurRadius: 3.0, spreadRadius: 0.0, color: Color(0x24000000)),
                  BoxShadow(offset: Offset(3.0, 1.0), blurRadius: 4.0, spreadRadius: 2.0, color: Color(0x1f000000))
                ],
                image: DecorationImage(fit: BoxFit.cover, image: NetworkImage(widget.futbolista.imageUrl ?? ""))),
          ),
        ),
      ),
    );
  }

  Widget get rating {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        const Icon(
          Icons.star,
          size: 40.0,
          color: Colors.black,
        ),
        Text('${widget.futbolista.rating}/10', style: const TextStyle(color: Colors.black, fontSize: 30.0))
      ],
    );
  }

  Widget get futbolistaProfile {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 32.0),
      decoration: const BoxDecoration(
        color: Color(0xFFC8E6C9),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          futbolistaImage,
          Text(widget.futbolista.name, style: const TextStyle(color: Colors.black, fontSize: 32.0)),
          Text('${widget.futbolista.posicion}', style: const TextStyle(color: Colors.black, fontSize: 20.0)),
          Padding(
            padding: const EdgeInsets.only(top: 20.0),
            child: rating,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFC8E6C9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B5E20),
        title: Text(widget.futbolista.name),
      ),
      body: ListView(
        children: <Widget>[futbolistaProfile, addYourRating],
      ),
    );
  }
}
