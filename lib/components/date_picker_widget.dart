import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:flutter/material.dart';
import 'date_picker_model.dart';
export 'date_picker_model.dart';

class DatePickerWidget extends StatefulWidget {
  const DatePickerWidget({
    super.key,
    required this.datevalue,
    required this.refreshAction,
  });

  final String? datevalue;
  final Future Function(String date)? refreshAction;

  @override
  State<DatePickerWidget> createState() => _DatePickerWidgetState();
}

class _DatePickerWidgetState extends State<DatePickerWidget> {
  late DatePickerModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DatePickerModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: MediaQuery.sizeOf(context).height * 0.3,
      child: custom_widgets.DatePicker(
        width: double.infinity,
        height: MediaQuery.sizeOf(context).height * 0.3,
        dateTime: widget.datevalue!,
        refreshAction: (dateselected) async {
          logFirebaseEvent('DATE_PICKER_Container_bnlz0uzl_CALLBACK');
          logFirebaseEvent('DatePicker_bottom_sheet');
          Navigator.pop(context);
          logFirebaseEvent('DatePicker_execute_callback');
          await widget.refreshAction?.call(
            dateselected != null && dateselected != '' ? dateselected : '',
          );
        },
      ),
    );
  }
}
