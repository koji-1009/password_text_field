# password_text_field

PasswordTextField is a TextField that manages the toggle of obscure.

![PasswordTextFormField with the text obscured and visible](https://raw.githubusercontent.com/koji-1009/password_text_field/main/doc/images/password_text_field.png)

`PasswordTextField` and `PasswordTextFormField` have almost the same API as `TextField` and `TextFormField`, so they can be replaced as is.
The suffix icon toggles whether the text is obscured.

## How to use

### `TextField`(`PasswordTextField`)

```dart
class PasswordWidget extends StatelessWidget {
  const PasswordWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 8,
      children: [
        Text('TextField', style: Theme.of(context).textTheme.titleLarge),
        const PasswordTextField(
          decoration: InputDecoration(
            border: UnderlineInputBorder(),
            hintText: 'underline',
          ),
        ),
        const PasswordTextField(
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            hintText: 'outline',
          ),
        ),
      ],
    );
  }
}
```

### `TextFormField`(`PasswordTextFormField`)

![PasswordTextFormField showing a validation error](https://raw.githubusercontent.com/koji-1009/password_text_field/main/doc/images/password_text_form_field.png)

```dart
class PasswordFormWidget extends StatefulWidget {
  const PasswordFormWidget({super.key});

  @override
  State<PasswordFormWidget> createState() => _PasswordFormWidgetState();
}

class _PasswordFormWidgetState extends State<PasswordFormWidget> {
  final _formState = GlobalKey<FormState>();
  final _textFormFieldController = TextEditingController();

  @override
  void dispose() {
    _textFormFieldController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formState,
      child: Column(
        spacing: 8,
        children: [
          Text('TextFormField', style: Theme.of(context).textTheme.titleLarge),
          PasswordTextFormField(
            controller: _textFormFieldController,
            validator: (value) {
              if ((value?.length ?? 0) < 6) {
                return 'Password must be at least 6 characters';
              }

              return null;
            },
          ),
          OutlinedButton(
            onPressed: () {
              final state = _formState.currentState;
              if (state == null || !state.validate()) {
                return;
              }

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Password ${_textFormFieldController.text} is valid!',
                  ),
                ),
              );
            },
            child: const Text('Check'),
          ),
        ],
      ),
    );
  }
}
```

## Properties

In addition to the properties of `TextField` / `TextFormField`, both widgets have the following properties.

| Property           | Type         | Default                  | Description                                     |
| ------------------ | ------------ | ------------------------ | ----------------------------------------------- |
| `visibleIcon`      | `IconData`   | `Icons.visibility`       | Icon shown while the text is visible.           |
| `inVisibleIcon`    | `IconData`   | `Icons.visibility_off`   | Icon shown while the text is obscured.          |
| `initialObscurity` | `bool`       | `false`                  | Whether the text is obscured at first.          |
| `iconPadding`      | `EdgeInsets` | `EdgeInsets.zero`        | Padding around the icon.                        |

The suffix icon is set by the widget, so `decoration.suffixIcon` is replaced by the toggle icon.
