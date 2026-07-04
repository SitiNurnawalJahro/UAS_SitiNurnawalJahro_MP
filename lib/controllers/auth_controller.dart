import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';

class AuthController extends GetxController {
  final AuthService authService = AuthService();

  var isLoading = false.obs;
  var user = Rxn<User>();

  @override
  void onInit() {
    user.bindStream(authService.userStream);
    super.onInit();
  }

  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;

      await authService.login(email, password);

      Get.offAllNamed('/home'); // FIX NAVIGASI
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Login Gagal", e.message ?? "Error");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> register(String email, String password) async {
    try {
      isLoading.value = true;

      await authService.register(email, password);

      Get.snackbar("Sukses", "Register berhasil");
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Register Gagal", e.message ?? "Error");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await authService.logout();
    Get.offAllNamed('/login');
  }
}