import 'dart:ui' as ui show BoxHeightStyle, BoxWidthStyle;

import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:password_text_field/src/password_text_field.dart';

/// A [FormField] that contains a [PasswordTextField].
/// If you want to see the details of the API, check the [TextFormField].
///
/// It has almost the same API as [TextFormField], so it can be replaced.
class PasswordTextFormField extends StatefulWidget {
  /// Creates a [FormField] that contains a [PasswordTextField].
  const PasswordTextFormField({
    super.key,
    this.visibleIcon = Icons.visibility,
    this.inVisibleIcon = Icons.visibility_off,
    this.initialObscurity = false,
    this.iconPadding = EdgeInsets.zero,
    this.groupId = EditableText,
    this.controller,
    this.initialValue,
    this.focusNode,
    this.forceErrorText,
    this.decoration = const InputDecoration(),
    this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
    this.textInputAction,
    this.style,
    this.strutStyle,
    this.textDirection,
    this.textAlign = TextAlign.start,
    this.textAlignVertical,
    this.autofocus = false,
    this.readOnly = false,
    this.showCursor,
    this.obscuringCharacter = '•',
    this.autocorrect = true,
    this.smartDashesType,
    this.smartQuotesType,
    this.enableSuggestions = true,
    this.maxLengthEnforcement,
    this.maxLines = 1,
    this.minLines,
    this.expands = false,
    this.maxLength,
    this.onChanged,
    this.onTap,
    this.onTapAlwaysCalled = false,
    this.onTapOutside,
    this.onTapUpOutside,
    this.onEditingComplete,
    this.onFieldSubmitted,
    this.onSaved,
    this.validator,
    this.errorBuilder,
    this.inputFormatters,
    this.enabled,
    this.ignorePointers,
    this.cursorWidth = 2.0,
    this.cursorHeight,
    this.cursorRadius,
    this.cursorColor,
    this.cursorErrorColor,
    this.keyboardAppearance,
    this.scrollPadding = const EdgeInsets.all(20.0),
    this.enableInteractiveSelection,
    this.selectAllOnFocus,
    this.selectionControls,
    this.buildCounter,
    this.scrollPhysics,
    this.autofillHints,
    this.autovalidateMode,
    this.scrollController,
    this.restorationId,
    this.enableIMEPersonalizedLearning = true,
    this.mouseCursor,
    this.contextMenuBuilder = _defaultContextMenuBuilder,
    this.spellCheckConfiguration,
    this.magnifierConfiguration,
    this.undoController,
    this.onAppPrivateCommand,
    this.cursorOpacityAnimates,
    this.selectionHeightStyle,
    this.selectionWidthStyle,
    this.dragStartBehavior = DragStartBehavior.start,
    this.contentInsertionConfiguration,
    this.statesController,
    this.clipBehavior = Clip.hardEdge,
    this.stylusHandwritingEnabled =
        EditableText.defaultStylusHandwritingEnabled,
    this.canRequestFocus = true,
    this.hintLocales,
  });

  /// Displaying toggle icon(show).
  /// Defaults is [Icons.visibility].
  final IconData visibleIcon;

  /// Displaying toggle icon(hide).
  /// Defaults is [Icons.visibility_off].
  final IconData inVisibleIcon;

  /// The obscure feature is enabled by default.
  /// Default is `false`.
  final bool initialObscurity;

  /// Padding around the icon.
  /// Default is [EdgeInsets.zero].
  final EdgeInsets iconPadding;

  /// see [TextFormField.controller]
  final TextEditingController? controller;

  /// see [TextFormField.groupId]
  final Object groupId;

  /// see [TextFormField.initialValue]
  final String? initialValue;

  /// see [TextField.focusNode]
  final FocusNode? focusNode;

  /// see [TextFormField.forceErrorText]
  final String? forceErrorText;

  /// see [TextField.decoration]
  final InputDecoration decoration;

  /// see [TextField.keyboardType]
  final TextInputType? keyboardType;

  /// see [TextField.textCapitalization]
  final TextCapitalization textCapitalization;

  /// see [TextField.textInputAction]
  final TextInputAction? textInputAction;

  /// see [TextField.style]
  final TextStyle? style;

  /// see [TextField.strutStyle]
  final StrutStyle? strutStyle;

  /// see [TextField.textDirection]
  final TextDirection? textDirection;

  /// see [TextField.textAlign]
  final TextAlign textAlign;

  /// see [TextField.textAlignVertical]
  final TextAlignVertical? textAlignVertical;

  /// see [TextField.autofocus]
  final bool autofocus;

  /// see [TextField.readOnly]
  final bool readOnly;

  /// see [TextField.showCursor]
  final bool? showCursor;

  /// see [TextField.obscuringCharacter]
  final String obscuringCharacter;

  /// see [TextField.autocorrect]
  final bool autocorrect;

  /// see [TextField.smartDashesType]
  final SmartDashesType? smartDashesType;

  /// see [TextField.smartQuotesType]
  final SmartQuotesType? smartQuotesType;

  /// see [TextField.enableSuggestions]
  final bool enableSuggestions;

  /// see [TextField.maxLengthEnforcement]
  final MaxLengthEnforcement? maxLengthEnforcement;

  /// see [TextField.maxLines]
  final int? maxLines;

  /// see [TextField.minLines]
  final int? minLines;

  /// see [TextField.expands]
  final bool expands;

  /// see [TextField.maxLength]
  final int? maxLength;

  /// see [TextFormField.onChanged]
  final ValueChanged<String>? onChanged;

  /// see [TextField.onTap]
  final GestureTapCallback? onTap;

  /// see [TextField.onTapAlwaysCalled]
  final bool onTapAlwaysCalled;

  /// see [TextField.onTapOutside]
  final TapRegionCallback? onTapOutside;

  /// see [TextField.onTapUpOutside]
  final TapRegionUpCallback? onTapUpOutside;

  /// see [TextField.onEditingComplete]
  final VoidCallback? onEditingComplete;

  /// see [TextField.onSubmitted]
  final ValueChanged<String>? onFieldSubmitted;

  /// see [TextFormField.onSaved]
  final FormFieldSetter<String>? onSaved;

  /// see [TextFormField.validator]
  final FormFieldValidator<String>? validator;

  /// see [TextFormField.errorBuilder]
  final FormFieldErrorBuilder? errorBuilder;

  /// see [TextField.inputFormatters]
  final List<TextInputFormatter>? inputFormatters;

  /// see [TextFormField.enabled]
  final bool? enabled;

  /// see [TextField.ignorePointers]
  final bool? ignorePointers;

  /// see [TextField.cursorWidth]
  final double cursorWidth;

  /// see [TextField.cursorHeight]
  final double? cursorHeight;

  /// see [TextField.cursorRadius]
  final Radius? cursorRadius;

  /// see [TextField.cursorColor]
  final Color? cursorColor;

  /// see [TextField.cursorErrorColor]
  final Color? cursorErrorColor;

  /// see [TextField.keyboardAppearance]
  final Brightness? keyboardAppearance;

  /// see [TextField.scrollPadding]
  final EdgeInsets scrollPadding;

  /// see [TextField.enableInteractiveSelection]
  final bool? enableInteractiveSelection;

  /// see [TextField.selectAllOnFocus]
  final bool? selectAllOnFocus;

  /// see [TextField.selectionControls]
  final TextSelectionControls? selectionControls;

  /// see [TextField.buildCounter]
  final InputCounterWidgetBuilder? buildCounter;

  /// see [TextField.scrollPhysics]
  final ScrollPhysics? scrollPhysics;

  /// see [TextField.autofillHints]
  final Iterable<String>? autofillHints;

  /// see [TextFormField.autovalidateMode]
  final AutovalidateMode? autovalidateMode;

  /// see [TextField.scrollController]
  final ScrollController? scrollController;

  /// see [TextFormField.restorationId]
  final String? restorationId;

  /// see [TextField.enableIMEPersonalizedLearning]
  final bool enableIMEPersonalizedLearning;

  /// see [TextField.mouseCursor]
  final MouseCursor? mouseCursor;

  /// see [TextField.contextMenuBuilder]
  final EditableTextContextMenuBuilder? contextMenuBuilder;

  /// see [TextField.spellCheckConfiguration]
  final SpellCheckConfiguration? spellCheckConfiguration;

  /// see [TextField.magnifierConfiguration]
  final TextMagnifierConfiguration? magnifierConfiguration;

  /// see [TextField.undoController]
  final UndoHistoryController? undoController;

  /// see [TextField.onAppPrivateCommand]
  final AppPrivateCommandCallback? onAppPrivateCommand;

  /// see [TextField.cursorOpacityAnimates]
  final bool? cursorOpacityAnimates;

  /// see [TextField.selectionHeightStyle]
  final ui.BoxHeightStyle? selectionHeightStyle;

  /// see [TextField.selectionWidthStyle]
  final ui.BoxWidthStyle? selectionWidthStyle;

  /// see [TextField.dragStartBehavior]
  final DragStartBehavior dragStartBehavior;

  /// see [TextField.contentInsertionConfiguration]
  final ContentInsertionConfiguration? contentInsertionConfiguration;

  /// see [TextField.statesController]
  final WidgetStatesController? statesController;

  /// see [TextField.clipBehavior]
  final Clip clipBehavior;

  /// see [TextField.stylusHandwritingEnabled]
  final bool stylusHandwritingEnabled;

  /// see [TextField.canRequestFocus]
  final bool canRequestFocus;

  /// see [TextField.hintLocales]
  final List<Locale>? hintLocales;

  static Widget _defaultContextMenuBuilder(
    BuildContext context,
    EditableTextState editableTextState,
  ) {
    return AdaptiveTextSelectionToolbar.editableText(
      editableTextState: editableTextState,
    );
  }

  @override
  State<PasswordTextFormField> createState() => _PasswordTextFormFieldState();
}

class _PasswordTextFormFieldState extends State<PasswordTextFormField> {
  late bool _obscure = widget.initialObscurity;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      key: widget.key,
      groupId: widget.groupId,
      controller: widget.controller,
      initialValue: widget.initialValue,
      focusNode: widget.focusNode,
      forceErrorText: widget.forceErrorText,
      decoration: widget.decoration.copyWith(
        suffixIcon: Padding(
          padding: widget.iconPadding,
          child: IconButton(
            icon: Icon(_obscure ? widget.inVisibleIcon : widget.visibleIcon),
            onPressed: () => setState(() {
              _obscure = !_obscure;
            }),
          ),
        ),
      ),
      keyboardType: widget.keyboardType,
      textCapitalization: widget.textCapitalization,
      textInputAction: widget.textInputAction,
      style: widget.style,
      strutStyle: widget.strutStyle,
      textDirection: widget.textDirection,
      textAlign: widget.textAlign,
      textAlignVertical: widget.textAlignVertical,
      autofocus: widget.autofocus,
      readOnly: widget.readOnly,
      showCursor: widget.showCursor,
      obscuringCharacter: widget.obscuringCharacter,
      obscureText: _obscure,
      autocorrect: widget.autocorrect,
      smartDashesType: widget.smartDashesType,
      smartQuotesType: widget.smartQuotesType,
      enableSuggestions: widget.enableSuggestions,
      maxLengthEnforcement: widget.maxLengthEnforcement,
      maxLines: widget.maxLines,
      minLines: widget.minLines,
      expands: widget.expands,
      maxLength: widget.maxLength,
      onChanged: widget.onChanged,
      onTap: widget.onTap,
      onTapAlwaysCalled: widget.onTapAlwaysCalled,
      onTapOutside: widget.onTapOutside,
      onTapUpOutside: widget.onTapUpOutside,
      onEditingComplete: widget.onEditingComplete,
      onFieldSubmitted: widget.onFieldSubmitted,
      onSaved: widget.onSaved,
      validator: widget.validator,
      errorBuilder: widget.errorBuilder,
      inputFormatters: widget.inputFormatters,
      enabled: widget.enabled,
      ignorePointers: widget.ignorePointers,
      cursorWidth: widget.cursorWidth,
      cursorHeight: widget.cursorHeight,
      cursorRadius: widget.cursorRadius,
      cursorColor: widget.cursorColor,
      cursorErrorColor: widget.cursorErrorColor,
      keyboardAppearance: widget.keyboardAppearance,
      scrollPadding: widget.scrollPadding,
      enableInteractiveSelection: widget.enableInteractiveSelection,
      selectAllOnFocus: widget.selectAllOnFocus,
      selectionControls: widget.selectionControls,
      buildCounter: widget.buildCounter,
      scrollPhysics: widget.scrollPhysics,
      autofillHints: widget.autofillHints,
      autovalidateMode: widget.autovalidateMode,
      scrollController: widget.scrollController,
      restorationId: widget.restorationId,
      enableIMEPersonalizedLearning: widget.enableIMEPersonalizedLearning,
      mouseCursor: widget.mouseCursor,
      contextMenuBuilder: widget.contextMenuBuilder,
      spellCheckConfiguration: widget.spellCheckConfiguration,
      magnifierConfiguration: widget.magnifierConfiguration,
      undoController: widget.undoController,
      onAppPrivateCommand: widget.onAppPrivateCommand,
      cursorOpacityAnimates: widget.cursorOpacityAnimates,
      selectionHeightStyle: widget.selectionHeightStyle,
      selectionWidthStyle: widget.selectionWidthStyle,
      dragStartBehavior: widget.dragStartBehavior,
      contentInsertionConfiguration: widget.contentInsertionConfiguration,
      statesController: widget.statesController,
      clipBehavior: widget.clipBehavior,
      stylusHandwritingEnabled: widget.stylusHandwritingEnabled,
      canRequestFocus: widget.canRequestFocus,
      hintLocales: widget.hintLocales,
    );
  }
}
