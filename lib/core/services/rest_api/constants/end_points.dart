// ignore_for_file: constant_identifier_names, non_constant_identifier_names

abstract class EndPoints {
  //##########  Base Url  ##########
  static const String baseUrl =
      'https://512310e4-6f1c-4d47-9dcd-bddcb6abed4b.mock.pstmn.io';

  //SECTION - Auth
  static const login = "/login";
  //!SECTION

  static const products = "/products";
  static String product(int id) => "/products/$id";
}
