// Automatic FlutterFlow imports
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:scratcher/scratcher.dart';

class ScratcherImage extends StatefulWidget {
  const ScratcherImage({
    super.key,
    this.width,
    this.height,
    this.id,
    this.refresh,
  });

  final double? width;
  final double? height;
  final String? id;
  final Future Function()? refresh;

  @override
  State<ScratcherImage> createState() => _ScratcherImageState();
}

class _ScratcherImageState extends State<ScratcherImage> {
  final scratchkey = GlobalKey<ScratcherState>();
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Align(
          alignment: AlignmentDirectional(0, 0),
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
                // color: FlutterFlowTheme.of(context).secondaryBackground,
                ),
            child: Align(
              alignment: AlignmentDirectional(0, 0),
              child: Scratcher(
                key: scratchkey,
                brushSize: 40,
                threshold: 50,
                onThreshold: () {
                  scratchkey.currentState
                      ?.reveal(duration: Duration(milliseconds: 2000));
                  Future.delayed(Duration(seconds: 1), () {
                    widget.refresh!();
                  });
                },
                // onChange: (value) => (value > 75) ? scratchkey.currentState ?.reveal(duration: Duration(milliseconds: 0)): print('$value %'),
                onChange: (value) {},
                // color: Color.fromARGB(255, 0, 95, 3),
                image: Image.network(
                  'https://erp.semja.in/web/image?model=scratch.card.lines&id=5&field=image',
                  width: 200,
                  height: 200,
                ),
                // image: Image.asset(
                //   'assets/images/Virat.png',
                //   width: 230,
                //   height: 230,
                // ),
                child: Image.network(
                  widget.id!,
                  width: 200,
                  height: 200,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
