import 'dart:async';
import 'package:collection/collection.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../../pure/essential/index.dart';

class InAppPurchaseManager {
  final InAppPurchase _inAppPurchase = InAppPurchase.instance;
  String? iapPaymentId;

  final List<ProductDetails> _products = [];

  StreamSubscription<List<PurchaseDetails>>? _subscription;

  Stream<List<PurchaseDetails>> get purchaseStream =>
      _inAppPurchase.purchaseStream;

  InAppPurchaseManager() {
    _subscription = purchaseStream.listen((List<PurchaseDetails> items) async {
      for (var e in items) {
        Logger.i('purchaseID ${e.purchaseID}');
        Logger.i('productID ${e.productID}');
        Logger.i(
            'verificationData localVerificationData ${e.verificationData.localVerificationData}');
        Logger.i(
            'verificationData serverVerificationData ${e.verificationData.serverVerificationData}');
        Logger.i('verificationData source ${e.verificationData.source}');
        Logger.i('transactionDate ${e.transactionDate}');
        Logger.i('status ${e.status}');
      }
    }, onDone: () {
      _subscription?.cancel();
    }, onError: (Object error) {
      Logger.e(error.toString());
    });
  }

  // 메모리 릭 방지를 위한 dispose 추가
  void dispose() {
    _subscription?.cancel();
  }

  /// 서버 검증 가상 함수 (백엔드 API 호출)
  Future<bool> _verifyPurchase(PurchaseDetails purchase) async {
    try {
      // purchase.verificationData.serverVerificationData 를
      // 백엔드로 보내서 영수증 검증을 수행합니다.
      // purchase.purchaseID 등도 함께 보냄

      // 예: await apiRepository.verifyReceipt(...)
      Logger.i(
        '서버 검증 데이터: ${purchase.verificationData.serverVerificationData}',
      );
      return true; // 테스트용 true
    } catch (e) {
      return false;
    }
  }

  /// 구매 확정 (소비) 처리
  Future<void> _completePurchase(PurchaseDetails purchase) async {
    if (purchase.pendingCompletePurchase) {
      await _inAppPurchase.completePurchase(purchase);
      Logger.i('구매 확정 및 소비 완료 (completePurchase)');
    }
  }

  /// 주문 요청 함수
  /// 리턴값: 요청 자체가 OS로 잘 넘어갔는지만 확인 (실제 성공 여부 X)
  Future<bool> requestPurchase({
    required String productId,
    String? orderId,
  }) async {
    final ProductDetails? product = _products.firstWhereOrNull(
      (element) => element.id == productId,
    );

    if (product == null) {
      Logger.e('상품 정보를 찾을 수 없음: $productId');
      return false;
    }

    final PurchaseParam purchaseParam = PurchaseParam(
      productDetails: product,
      applicationUserName: orderId,
    );

    try {
      final bool result = await _inAppPurchase.buyNonConsumable(
        purchaseParam: purchaseParam,
      );

      return result; // 결제 창이 떴으면 true
    } catch (e) {
      Logger.e('결제 요청 실패: $e');
      return false;
    }
  }

  Future<bool> get isAvailable async {
    return (await _inAppPurchase.isAvailable());
  }

  /// 플랫폼의 store에 등록된 product 가져오기
  Future<List<ProductDetails>> getProducts(Set<String> itemIds) async {
    ProductDetailsResponse response = (await _inAppPurchase.queryProductDetails(
      itemIds,
    ));

    // 에러 처리 추가
    if (response.error != null) {
      Logger.e("상품 조회 에러: ${response.error}");
      return [];
    }
    if (response.notFoundIDs.isNotEmpty) {
      Logger.w("찾을 수 없는 상품 IDs: ${response.notFoundIDs}");
    }

    _products.clear();
    _products.addAll(response.productDetails);
    return response.productDetails;
  }

  Future<void> completePurchase(PurchaseDetails purchase) async {
    if (purchase.status != PurchaseStatus.pending) {
      if (purchase.pendingCompletePurchase) {
        _inAppPurchase.completePurchase(purchase);
      }
    }
  }

  /// 주문
  /// 서버에 호출해서 주문서 준비 (postPurchase)
  /// 주문서가 정상적으로 준비되면 buyConsumable를 호출해 인앱결제 실행
  Future<bool> purchaseConsumable({
    required String accountId,
    required String groupId,
    required String sellerId,
    required String userName,
    required String coinId,
    required String packageId,
    required String productId,
    required String coinPreviewImageUrl,
    required String productName,
    required double price,
  }) async {
    final ProductDetails? product = _products.firstWhereOrNull(
      (element) => element.id == productId,
    );
    if (product == null) {
      return false;
    }

    // 주문서 준비
    // iapPaymentId

    if (iapPaymentId == null) {
      return false;
    }

    final purchaseParam = PurchaseParam(productDetails: product);

    bool isSuccess;
    try {
      isSuccess = (await _inAppPurchase.buyConsumable(
        purchaseParam: purchaseParam,
        autoConsume: true,
      ));
    } catch (e) {
      // Todo: 팬딩 상태라는 안내문구를 띄움
      isSuccess = false;
    }

    return isSuccess;
  }
}
