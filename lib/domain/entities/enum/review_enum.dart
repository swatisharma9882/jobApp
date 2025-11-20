enum ReviewEnum {
  hirer("hirer"),
  user("user");

  final String value;

  const ReviewEnum(this.value);

  /// Convert enum → String
  String toJson() => value;

  /// Human readable label
  // String get label {
  //   switch (this) {
  //     case SignUpEnum.manual:
  //       return "Manual Sign-Up";
  //     case SignUpEnum.social:
  //       return "Social Sign-Up";
  //   }
  // }
}
