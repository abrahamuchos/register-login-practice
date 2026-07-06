import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:register_login_practice/common/bloc/button/button_cubit.dart';

class BasicAppButton extends StatelessWidget {
  const BasicAppButton({
    super.key,
    required this.onPressed,
    this.width,
    this.height,
    this.title = 'button',
    this.type = 'primary',
  });

  final VoidCallback onPressed;
  final String title;
  final double? width;
  final double? height;
  final String? type;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
      child: BlocBuilder<ButtonCubit, ButtonState>(
        builder: (context, state) {
          if (state is ButtonLoadingState) {
            return _loading(context);
          } else {
            return _initial(context);
          }
        },
      ),
    );
  }

  ElevatedButton _loading(BuildContext context) {
    return ElevatedButton(
      onPressed: null,
      style: ElevatedButton.styleFrom(
        disabledBackgroundColor: Colors.grey,
        minimumSize: Size(
          width ?? MediaQuery.of(context).size.width,
          height ?? 60,
        ),
      ),
      child:  CircularProgressIndicator(color: _circularColor()),
    );
  }

   Color _circularColor() {
    if (type == 'primary') {
      return Colors.white70;

    } else if (type == 'secondary') {
      return Colors.blueAccent;

    } else {
      return Colors.blueAccent;
    }
  }

  ElevatedButton _initial(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: _buttonStyle(context),
      child: Text(title, style: _buttonTextStyle()),
    );
  }

  TextStyle _buttonTextStyle() {
    if (type == 'primary') {
      return TextStyle(color: Colors.white, fontWeight: FontWeight.bold);

    } else if (type == 'secondary') {
      return TextStyle(color: const Color(0xff3461FD), fontWeight: FontWeight.bold);

    } else {
      return TextStyle(color: Colors.white, fontWeight: FontWeight.bold);
    }
  }

  ButtonStyle _buttonStyle(BuildContext context) {
    if (type == 'primary') {
      return ElevatedButton.styleFrom(
        backgroundColor: const Color(0xff3461FD),
        minimumSize: Size(
          width ?? MediaQuery.of(context).size.width,
          height ?? 60,
        ),
      );
    } else if (type == 'secondary') {
      return ElevatedButton.styleFrom(
        side: BorderSide(color: Color(0xff3461FD)),
        minimumSize: Size(
          width ?? MediaQuery.of(context).size.width,
          height ?? 60,
        ),
      );
    } else {
      return ElevatedButton.styleFrom(
        backgroundColor: const Color(0xff3461FD),
        minimumSize: Size(
          width ?? MediaQuery.of(context).size.width,
          height ?? 60,
        ),
      );
    }
  }
}
