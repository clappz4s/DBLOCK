import 'package:flutter/material.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/api_requests/api_manager.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:csv/csv.dart';
import 'package:synchronized/synchronized.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    secureStorage = FlutterSecureStorage();
    await _safeInitAsync(() async {
      _cartTotalPrice =
          await secureStorage.getDouble('ff_cartTotalPrice') ?? _cartTotalPrice;
    });
    await _safeInitAsync(() async {
      _distance = await secureStorage.getString('ff_distance') ?? _distance;
    });
    await _safeInitAsync(() async {
      _eta = await secureStorage.getString('ff_eta') ?? _eta;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late FlutterSecureStorage secureStorage;

  /// (Stores Email in App)
  String _StoreEmail = '';
  String get StoreEmail => _StoreEmail;
  set StoreEmail(String value) {
    _StoreEmail = value;
  }

  /// Stores App Password
  String _StorePassword = '';
  String get StorePassword => _StorePassword;
  set StorePassword(String value) {
    _StorePassword = value;
  }

  List<CountryStruct> _CountryCode = [
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Afeganistão\",\"DialCode\":\"+93\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/qix9yzuhcag0/flag-af.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Albânia\",\"DialCode\":\"+355\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/gny2ydkuo87x/flag-al.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Argélia\",\"DialCode\":\"+213\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/4abi1vwt8lwf/flag-dz.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Samoa Americana\",\"DialCode\":\"+1684\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/o4thx56kktr4/flag-as.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Andorra\",\"DialCode\":\"+376\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/ivztutu90qiq/flag-ad.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Angola\",\"DialCode\":\"+244\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/q6g1lsvfadw6/flag-ao_2.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Argentina\",\"DialCode\":\"+54\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/8f2pucusg8au/flag-ar.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Armênia\",\"DialCode\":\"+374\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/12v3k3rllsv0/flag-bb.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Aruba\",\"DialCode\":\"+297\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/mmreh53t14i4/flag-aw.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Austrália\",\"DialCode\":\"+61\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/99495tjz7omp/flag-au.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Áustria\",\"DialCode\":\"+43\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/56csz1qni0wu/flag-at.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Azerbaijão\",\"DialCode\":\"+994\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/23scjmldrygp/flag-az.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Bahamas\",\"DialCode\":\"1242\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/siq84jh9v7qu/flag-bs.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Bahrein\",\"DialCode\":\"+973\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/91szjge3itk8/flag-bh.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Bangladesh\",\"DialCode\":\"+880\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/vjyuwlyq9e0t/flag-bd.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Barbados\",\"DialCode\":\"+1246\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/12v3k3rllsv0/flag-bb.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Bielorrússia\",\"DialCode\":\"+375\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/gmqmewo11xkx/flag-by.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Bélgica\",\"DialCode\":\"+32\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/v3459gicx8bf/flag-be.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Belize\",\"DialCode\":\"+501\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/hlgg3d1pmgfh/flag-bz.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Benim\",\"DialCode\":\"+229\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/9fx4bmfqernf/flag-bj.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Bermudas\",\"DialCode\":\"+1441\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/2drqun89jps1/flag-bm.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Butão\",\"DialCode\":\"+975\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/0hqbfrvov462/flag-bt.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Bolívia\",\"DialCode\":\"+591\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/1i9sduv608g4/flag-bo.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Bósnia e Herzegovina\",\"DialCode\":\"+387\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/b6uvct46pki5/flag-ba.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Brazil (Brasil)\",\"DialCode\":\"+55\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/d4d7qfjg5oi4/flag-br.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Território Britânico do Oceano Índico\",\"DialCode\":\"+246\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/3bog1xekv9v7/flag-io.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Ilhas Virgens Britânicas\",\"DialCode\":\"+246\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/id9yzy2b0wrq/flag-vg.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Brunei Darussalam\",\"DialCode\":\"+673\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/bpgaqrdrdgdv/flag-bn.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Bulgária\",\"DialCode\":\"+359\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/wrtd4di1m4eb/flag-bg.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Burkina Faso\",\"DialCode\":\"+226\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/crc2rpx1wlou/flag-bf.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Burundi\",\"DialCode\":\"+257\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/ntv4qgivg39u/flag-bi.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Camboja\",\"DialCode\":\"+855\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/q9tco7gn4s6r/flag-kh.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Camarões\",\"DialCode\":\"+237\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/zt12q6r2qp2v/flag-cm.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Canadá\",\"DialCode\":\"+1\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/bz9wh1ql0nzy/flag-ca.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Cabo Verde\",\"DialCode\":\"+238\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/h3k8dxo6dcf9/flag-cv.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Ilhas Cayman\",\"DialCode\":\"+1345\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/m3bwg816hwz5/flag-ky.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"República Centro-Africana\",\"DialCode\":\"+236\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/xjj1orikokho/flag-cf.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Chade\",\"DialCode\":\"+235\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/shymtgvzr2tl/flag-td.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Chile\",\"DialCode\":\"+56\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/yig4qmmp3cv7/flag-cl_(1).png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"China\",\"DialCode\":\"+86\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/9b9ua8uyeqm8/cn.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Ilha Christmas\",\"DialCode\":\"+61\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/aaw1hgmcpwhu/flag-cx.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Ilhas Cocos (Keeling)\",\"DialCode\":\"+61\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/ctxzf0l2p7uq/flag-cc.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Colômbia\",\"DialCode\":\"+57\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/anhem1ewtjbw/flag-co.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Comores\",\"DialCode\":\"+269\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/uw54ecwp3nn3/flag-km.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"República Democrática do Congo\",\"DialCode\":\"+243\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/h521wifjewou/flag-cd.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"República do Congo\",\"DialCode\":\"+242\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/1u70q36d5tbp/flag-cg.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Ilhas Cook\",\"DialCode\":\"+682\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/bx6d83lxhes2/flag-ck.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Costa Rica\",\"DialCode\":\"+506\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/r3mmy5i5m6jf/flag-cr.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Costa do Marfim\",\"DialCode\":\"+225\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/80177qr7s30i/flag-ci.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Croácia\",\"DialCode\":\"+385\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/1q03gchkhceo/flag-hr.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Cuba\",\"DialCode\":\"+53\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/05meuoy7hgdx/flag-cu.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Curaçao\",\"DialCode\":\"+599\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/bxtwjsey7w2b/flag-cw.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Chipre\",\"DialCode\":\"+357\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/zcmrzpq901d4/flag-cy.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"República Tcheca\",\"DialCode\":\"+420\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/fvfa0wfibe9x/flag-cz_(1).png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Dinamarca\",\"DialCode\":\"+45\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/oqui2ex82ji4/flag-dk.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Djibuti\",\"DialCode\":\"+253\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/2dlqp2ndpxkw/flag-dj.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Dominica\",\"DialCode\":\"+1767\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/sh8b56dpa2ef/flag-dm.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"República Dominicana\",\"DialCode\":\"+1\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/qhft9nn0u7ia/flag-do.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Equador\",\"DialCode\":\"+593\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/wf28pzo97qtk/flag-ec.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Egito\",\"DialCode\":\"+20\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/4dvob2y71574/flag-eg.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"El Salvador\",\"DialCode\":\"+503\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/5y8geqy6a2s4/flag-sv.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Guiné Equatorial\",\"DialCode\":\"+240\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/ne115hrmcm5e/flag-gq.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Eritreia\",\"DialCode\":\"+291\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/d419e8zrf9x7/flag-er.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Estónia\",\"DialCode\":\"+372\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/1nxq8t8hayoh/flag-ee.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Etiópia\",\"DialCode\":\"+251\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/6g2tf64x2ig4/flag-et.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Ilhas Malvinas\",\"DialCode\":\"+500\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/5bcoprgv9zu4/flag-fk.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Ilhas Faroé\",\"DialCode\":\"+298\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/gv7yjvik5bff/flag-fo.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Fiji\",\"DialCode\":\"+679\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/kn1em1pgaytz/flag-fj.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Finlândia\",\"DialCode\":\"+358\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/3d1zrns5uiv2/flag-fi.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"França\",\"DialCode\":\"+33\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/0v9wwd1swga5/fr.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Guiana Francesa\",\"DialCode\":\"+594\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/ju794zbazgq3/flag-gf.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Polinésia Francesa\",\"DialCode\":\"+689\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/aqzyiok7i8bp/flag-pf.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Gabão\",\"DialCode\":\"+241\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/2v40ycsxaq3b/flag-ga.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Gâmbia\",\"DialCode\":\"+220\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/768fjexpdjly/flag-gm.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Geórgia\",\"DialCode\":\"+995\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/v88qjbys98wo/flag-ge.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Alemanha\",\"DialCode\":\"+49\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/xhd8v5wzcsza/de.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Gana\",\"DialCode\":\"+233\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/l7fwn7kn28ax/flag-gh.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Gibraltar\",\"DialCode\":\"+350\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/03n73kaah6fg/flag-gi.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Grécia\",\"DialCode\":\"+30\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/51ydygqkh82m/flag-gr.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Groenlândia\",\"DialCode\":\"+299\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/taz3vefu1bcz/flag-gl.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Granada\",\"DialCode\":\"+1473\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/3e8q0n3j2nsp/flag-gd.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Guadalupe\",\"DialCode\":\"+590\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/rm57zamoboz4/flag-gp.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Guam\",\"DialCode\":\"+1671\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/0w1egqou0tz5/flag-gu.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Guatemala\",\"DialCode\":\"+502\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/lwnufyovjorl/flag-gt.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Guernsey\",\"DialCode\":\"+44\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/44lhptkeo5yt/flag-gg.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Guiné\",\"DialCode\":\"+224\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/q7ibbqre1q6g/flag-gn.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Guiné-Bissau\",\"DialCode\":\"+245\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/qw1ztma5q4ko/flag-gw.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Guiana\",\"DialCode\":\"+592\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/ns9f8p1ebf4g/flag-gy.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Haiti\",\"DialCode\":\"+509\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/v3k774r0f44u/flag-ht.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Honduras\",\"DialCode\":\"+504\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/7a02msrocbh2/flag-hn.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Hong Kong \",\"DialCode\":\"+852\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/t9if15k2r6iz/flag-hk.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Hungria\",\"DialCode\":\"+36\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/25i8zv0kt4sa/flag-hu_2.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Islândia\",\"DialCode\":\"+354\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/bpao0sfk7puf/flag-is.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Índia\",\"DialCode\":\"+91\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/84pqoxcwruu1/flag-ie.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Indonésia\",\"DialCode\":\"+62\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/v0qcpctasakz/flag-id.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Irão\",\"DialCode\":\"+98\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/rdejw0mwn5s2/flag-ir.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Iraque\",\"DialCode\":\"+964\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/rqx5ups9linz/flag-iq.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Irlanda\",\"DialCode\":\"+353\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/84pqoxcwruu1/flag-ie.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Ilha de Man\",\"DialCode\":\"+44\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/4297du1d71wc/flag-im.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Israel\",\"DialCode\":\"+972\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/je3qcy7r2ycx/flag-il.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Itália\",\"DialCode\":\"+39\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/msqw1oc9evp6/it.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Jamaica\",\"DialCode\":\"+1\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/ps0jk3k3aawd/flag-jm.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Japão\",\"DialCode\":\"+81\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/7a51rohknscm/jp.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Jersey\",\"DialCode\":\"+44\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/zfr5es41f7mk/flag-je.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Jordânia\",\"DialCode\":\"+962\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/fjiv3caps2j8/flag-jo.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Cazaquistão\",\"DialCode\":\"+7\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/ct1rpu2oak9k/flag-kz.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Quénia\",\"DialCode\":\"+254\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/bs0froh0joao/flag-ke.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Quiribati\",\"DialCode\":\"+686\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/vm3ofrljx7am/flag-ki.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Kosovo\",\"DialCode\":\"+383\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/k291nb7pc9c5/flag-xk.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Kuwait\",\"DialCode\":\"+965\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/ukx61jcf7sxc/flag-kw.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Quirguistão\",\"DialCode\":\"+996\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/fhqm2a6kwk0x/flag-kg.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Laos\",\"DialCode\":\"+856\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/wuysy0iqwl8c/flag-la.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Letónia\",\"DialCode\":\"+371\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/x17qnz0otlpl/flag-lv.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Líbano\",\"DialCode\":\"+961\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/w3ps2fffwwig/flag-lb.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Libéria\",\"DialCode\":\"+231\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/h0j4e8ofd3tr/flag-lr.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Líbia\",\"DialCode\":\"+218\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/of24lcgwrdzf/flag-ly.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Liechtenstein\",\"DialCode\":\"+423\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/p9cu4ipzhwhb/flag-li.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Lituânia\",\"DialCode\":\"+370\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/uwoz1c9r4xzo/flag-lt.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Luxemburgo\",\"DialCode\":\"+352\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/oldk3d0sdvod/flag-lu.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Macau\",\"DialCode\":\"+853\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/7pqrrzbq7x0y/flag-mo.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Macedônia do Norte\",\"DialCode\":\"+389\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/x1b2dnxywbph/flag-mk.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Madagáscar\",\"DialCode\":\"+261\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/ja76lvqq3x9s/flag-mg.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Maláui\",\"DialCode\":\"+265\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/jajpcqzceynl/flag-mw.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Malásia\",\"DialCode\":\"+60\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/fhmeftcl2vqm/flag-my.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Maldivas\",\"DialCode\":\"+960\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/gx1aa6ewswsf/flag-mv.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Mali\",\"DialCode\":\"+223\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/dpqretovdzyo/flag-ml.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Malta\",\"DialCode\":\"+356\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/ah6tpzb2dw0q/flag-mt.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Ilhas Marshall\",\"DialCode\":\"+692\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/dpfb0sz7sbi0/flag-mh.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Martinica\",\"DialCode\":\"+596\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/h7v1zauivrcd/flag-mr.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Maurícia\",\"DialCode\":\"+230\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/psauo5soexki/flag-mu.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Maiote\",\"DialCode\":\"+262\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/5w67hhbuvfxr/flag-yt.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"México\",\"DialCode\":\"+52\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/iyvjyosbo08j/flag-mx.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Micronésia\",\"DialCode\":\"+691\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/9sdstq5z88bh/flag-fm.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Moldávia\",\"DialCode\":\"+373\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/xpkvmfhgf7uh/flag-md.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Mónaco\",\"DialCode\":\"+377\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/o3oc0385ux2d/flag-mc.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Mongólia\",\"DialCode\":\"+976\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/7uk5p12ohcyp/flag-mn.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Montenegro\",\"DialCode\":\"+382\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/8snqtgo99yg8/flag-me.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Montserrat\",\"DialCode\":\"+1664\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/4sqfvjcl9egv/flag-ms.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Marrocos\",\"DialCode\":\"+212\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/11r1rft9yruw/flag-ma.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Moçambique\",\"DialCode\":\"+258\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/19azlz4d0jlq/flag-mz.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Mianmar\",\"DialCode\":\"+95\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/ebu09xu4hcvd/flag-mm.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Namíbia\",\"DialCode\":\"+264\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/q40ix27dk57u/flag-na.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Nauru\",\"DialCode\":\"+674\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/vglqmesjhurw/flag-nr.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Nepal\",\"DialCode\":\"+977\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/fizacq1znibz/flag-np.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Países Baixos\",\"DialCode\":\"+31\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/rhe0gr01xbdz/flag-nl.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Nova Caledônia\",\"DialCode\":\"+687\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/7pe0l6y9ive6/flag-nc.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Nova Zelândia\",\"DialCode\":\"+64\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/dhaapwals6z4/flag-nz.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Nicarágua\",\"DialCode\":\"+505\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/47nn6m0blut7/flag-ni.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Níger\",\"DialCode\":\"+227\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/xt11lyq6kryc/flag-ne.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Nigéria\",\"DialCode\":\"+234\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/8m3xjc60nhxh/flag-ng.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Niue\",\"DialCode\":\"+683\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/483jc986beeq/flag-nu.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Ilha Norfolk\",\"DialCode\":\"+672\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/k8qhxpol2bd4/flag-nf.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Coreia do Norte\",\"DialCode\":\"+850\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/yr9wzn2x7vfl/flag-kp.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Ilhas Marianas do Norte\",\"DialCode\":\"+1670\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/o72fgun330y1/flag-mp.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Noruega\",\"DialCode\":\"+47\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/xlwxapnsh98o/flag-no.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Omã\",\"DialCode\":\"+968\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/86c5ofjptd6e/flag-om.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Paquistão\",\"DialCode\":\"+92\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/wjqs1rq8tl1l/flag-pk.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Palau\",\"DialCode\":\"+680\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/2ec823cdr757/flag-pw.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Palestina\",\"DialCode\":\"+970\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/90btlksb1jzk/flag-ps.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Panamá\",\"DialCode\":\"+507\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/0ydlexyp105k/flag-pa.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Papua-Nova Guiné\",\"DialCode\":\"+675\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/16uu170xmwdd/flag-pg.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Paraguai\",\"DialCode\":\"+595\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/zacmpt24j6b1/flag-py.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Peru\",\"DialCode\":\"+51\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/dn2lepx67rm1/flag-pe.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Filipinas\",\"DialCode\":\"+63\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/mv80pw2949ik/flag-ph.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Polónia\",\"DialCode\":\"+48\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/0me2v7k4l5i5/flag-pl.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Portugal\",\"DialCode\":\"+351\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/3acxdyd28mq1/flag-pt.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Porto Rico\",\"DialCode\":\"+1\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/f9v4okl5slgb/flag-pr.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Catar\",\"DialCode\":\"+974\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/x4w6nupzgjq7/flag-qa.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Reunião\",\"DialCode\":\"+261\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/m4uh78u9l80u/flag-re.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Romênia\",\"DialCode\":\"+40\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/helb19a7fsav/flag-ro.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Rússia\",\"DialCode\":\"+7\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/eci5tkbqh78k/ru.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Ruanda\",\"DialCode\":\"+250\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/u1xu0xes7yrh/flag-rw.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"São Bartolomeu\",\"DialCode\":\"+590\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/naket9w8xg1v/flag-bl.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Santa Helena\",\"DialCode\":\"+290\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/mn5ypbfvqyb2/flag-sh.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"São Cristóvão e Neve\",\"DialCode\":\"+1869\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/d18zuvprgbld/flag-sc.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Santa Lúcia\",\"DialCode\":\"+1758\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/5qzwuj53k6ll/flag-lc.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"São Martinho\",\"DialCode\":\"+590\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/6qlyltq34l91/flag-mf.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"São Pedro\",\"DialCode\":\"+508\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/kuro8q7mloof/flag-pm.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"São Vicente e Granadinas\",\"DialCode\":\"+1784\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/uc5vkps302wu/flag-vc.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Samoa\",\"DialCode\":\"+685\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/nbivpjld1dxb/flag-ws.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"São Marinho\",\"DialCode\":\"+378\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/kuro8q7mloof/flag-pm.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"São Tomé e Príncipe\",\"DialCode\":\"+239\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/gutdlrc4ayi6/flag-st.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Arábia Saudita\",\"DialCode\":\"+966\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/ldgyosdbqrje/flag-sa.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Senegal\",\"DialCode\":\"+221\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/rlt8oslpu1ji/flag-sn.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Sérvia\",\"DialCode\":\"+381\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/949803otlt4i/flag-rs.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Seicheles\",\"DialCode\":\"+248\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/d18zuvprgbld/flag-sc.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Serra Leoa\",\"DialCode\":\"+232\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/w8kg942cis5s/flag-sl.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Singapura\",\"DialCode\":\"+65\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/l3rurziifelu/flag-sg.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"São Martinho\",\"DialCode\":\"+1721\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/ssjo3ffa3usy/flag-sx.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Eslováquia\",\"DialCode\":\"+421\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/yfjm6f0tbbu4/flag-sk.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Eslovênia\",\"DialCode\":\"+386\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/6nkplapebd6s/flag-si.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Ilhas Salomão\",\"DialCode\":\"+677\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/662zeelowog6/flag-sb.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Somália\",\"DialCode\":\"+252\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/pa3y4wefl3gw/flag-so.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"África do Sul\",\"DialCode\":\"+27\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/wdkdupac0ol1/flag-za.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Coreia do Sul\",\"DialCode\":\"+82\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/tlkyfdpq3lfe/kr.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Sudão do Sul\",\"DialCode\":\"+211\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/btfe7515kv2o/flag-ss.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Espanha\",\"DialCode\":\"+34\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/57vat9bfvzbk/es.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Sri Lanca\",\"DialCode\":\"+94\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/d643m9l1465n/flag-lk.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Sudão\",\"DialCode\":\"+249\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/qm4fsk1r2ius/flag-sd.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Suriname\",\"DialCode\":\"+597\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/za49p3zb96mr/flag-sr.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Svalbard e Jan Mayen\",\"DialCode\":\"+47\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/bv4qgph44e9q/flag-sj.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Essuatíni\",\"DialCode\":\"+268\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/8zmz6uokpr8w/flag-sz.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Suécia\",\"DialCode\":\"+46\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/b2xh4q6er88q/flag-se.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Suíça\",\"DialCode\":\"+41\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/n4m5l3o87mx5/flag-ch.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Síria\",\"DialCode\":\"+963\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/k9bp1ti4eoxf/flag-sy.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Taiwan\",\"DialCode\":\"+886\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/7t2f6v7iaiv0/flag-tw.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Tajiquistão\",\"DialCode\":\"+992\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/55hndyulj45y/flag-tj.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Tanzânia\",\"DialCode\":\"+255\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/2lga889cdi7d/flag-tz.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Tailândia\",\"DialCode\":\"+66\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/em2pgusmcti5/flag-th.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Timor-Leste\",\"DialCode\":\"+670\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/e6q4bb9uxrg7/flag-tl.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Togo\",\"DialCode\":\"+228\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/u47i7273rk2r/flag-tg.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Toquelau\",\"DialCode\":\"+690\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/n6rrmooq2rk1/flag-tk.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Tonga\",\"DialCode\":\"+676\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/zn9rqr2gn5p0/flag-to.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Trinidad e Tobag\",\"DialCode\":\"+1868\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/p7gkbm5xjxk1/flag-tt.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Tunísia\",\"DialCode\":\"+216\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/ktvb5ktxz07b/flag-tn.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Turquia\",\"DialCode\":\"+90\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/rcok9iweqn1g/flag-tr.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Turquemenistão\",\"DialCode\":\"+993\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/r6swblvvk0ug/flag-tm.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Ilhas Turcas e Caicos\",\"DialCode\":\"+1649\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/ob9xtuopth7v/flag-tc.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Tuvalu\",\"DialCode\":\"+688\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/5fqlpw8iou44/flag-tv.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Ilhas Virgens Americanas\",\"DialCode\":\"+1340\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/0ixpzoey0c8q/flag-vi.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Uganda\",\"DialCode\":\"+256\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/wshcxu7kywrq/flag-ug.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Ucrânia\",\"DialCode\":\"+380\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/cpammynb702c/IMG_1045.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Emirados Árabes Unidos\",\"DialCode\":\"+971\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/tik15ukncz69/IMG_1046.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Reino Unido\",\"DialCode\":\"+44\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/uk3cbe5tdbqm/IMG_1047.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Estados Unidos\",\"DialCode\":\"+1\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/ncnkyblp2xiy/IMG_1048.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Uruguai\",\"DialCode\":\"+598\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/v7lv4gceozbh/IMG_1049.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Uzbequistão\",\"DialCode\":\"+998\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/h457z0wc9tzf/IMG_1050.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Vanuatu\",\"DialCode\":\"+678\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/br329aibnr2u/IMG_1051.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Cidade do Vaticano\",\"DialCode\":\"+39\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/1jon1bbpc4rm/IMG_1052.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Venezuela\",\"DialCode\":\"+58\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/xu0po2n9bvod/IMG_1053.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Vietnã\",\"DialCode\":\"+84\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/uei2ofweht87/IMG_1054.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Wallis e Futuna\",\"DialCode\":\"+681\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/hgkot7nvzl5m/IMG_1055.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Iémen\",\"DialCode\":\"+967\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/1q2z8i77bool/IMG_1056.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Zâmbia\",\"DialCode\":\"+260\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/1jadnmk31aaz/IMG_1057.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Zimbábue\",\"DialCode\":\"+263\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/poywyltal38j/IMG_1058.png\"}')),
    CountryStruct.fromSerializableMap(jsonDecode(
        '{\"Name\":\"Ilhas Åland\",\"DialCode\":\"+358\",\"Image\":\"https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/huber-eats-food-delivery-app-u-i-kit-4wcebo/assets/m922f58kl2fi/IMG_1059.png\"}'))
  ];
  List<CountryStruct> get CountryCode => _CountryCode;
  set CountryCode(List<CountryStruct> value) {
    _CountryCode = value;
  }

  void addToCountryCode(CountryStruct value) {
    CountryCode.add(value);
  }

  void removeFromCountryCode(CountryStruct value) {
    CountryCode.remove(value);
  }

  void removeAtIndexFromCountryCode(int index) {
    CountryCode.removeAt(index);
  }

  void updateCountryCodeAtIndex(
    int index,
    CountryStruct Function(CountryStruct) updateFn,
  ) {
    CountryCode[index] = updateFn(_CountryCode[index]);
  }

  void insertAtIndexInCountryCode(int index, CountryStruct value) {
    CountryCode.insert(index, value);
  }

  bool _Liked = false;
  bool get Liked => _Liked;
  set Liked(bool value) {
    _Liked = value;
  }

  List<MessageStruct> _Chat = [];
  List<MessageStruct> get Chat => _Chat;
  set Chat(List<MessageStruct> value) {
    _Chat = value;
  }

  void addToChat(MessageStruct value) {
    Chat.add(value);
  }

  void removeFromChat(MessageStruct value) {
    Chat.remove(value);
  }

  void removeAtIndexFromChat(int index) {
    Chat.removeAt(index);
  }

  void updateChatAtIndex(
    int index,
    MessageStruct Function(MessageStruct) updateFn,
  ) {
    Chat[index] = updateFn(_Chat[index]);
  }

  void insertAtIndexInChat(int index, MessageStruct value) {
    Chat.insert(index, value);
  }

  String _StoreFirstname = '';
  String get StoreFirstname => _StoreFirstname;
  set StoreFirstname(String value) {
    _StoreFirstname = value;
  }

  String _StoreSurname = '';
  String get StoreSurname => _StoreSurname;
  set StoreSurname(String value) {
    _StoreSurname = value;
  }

  String _Digits = '';
  String get Digits => _Digits;
  set Digits(String value) {
    _Digits = value;
  }

  String _currentCategory = '';
  String get currentCategory => _currentCategory;
  set currentCategory(String value) {
    _currentCategory = value;
  }

  int _cartCount = 0;
  int get cartCount => _cartCount;
  set cartCount(int value) {
    _cartCount = value;
  }

  String _selectedOrderMode = 'Entrega';
  String get selectedOrderMode => _selectedOrderMode;
  set selectedOrderMode(String value) {
    _selectedOrderMode = value;
  }

  int _initialPageIndex = 0;
  int get initialPageIndex => _initialPageIndex;
  set initialPageIndex(int value) {
    _initialPageIndex = value;
  }

  double _cartTotalPrice = 0.0;
  double get cartTotalPrice => _cartTotalPrice;
  set cartTotalPrice(double value) {
    _cartTotalPrice = value;
    secureStorage.setDouble('ff_cartTotalPrice', value);
  }

  void deleteCartTotalPrice() {
    secureStorage.delete(key: 'ff_cartTotalPrice');
  }

  String _activePage = '';
  String get activePage => _activePage;
  set activePage(String value) {
    _activePage = value;
  }

  double _ResDriverRatetipAmount = 0.0;
  double get ResDriverRatetipAmount => _ResDriverRatetipAmount;
  set ResDriverRatetipAmount(double value) {
    _ResDriverRatetipAmount = value;
  }

  double _MartDriverRateTipAmount = 0.0;
  double get MartDriverRateTipAmount => _MartDriverRateTipAmount;
  set MartDriverRateTipAmount(double value) {
    _MartDriverRateTipAmount = value;
  }

  bool _pickupPopupVisible = false;
  bool get pickupPopupVisible => _pickupPopupVisible;
  set pickupPopupVisible(bool value) {
    _pickupPopupVisible = value;
  }

  bool _hasShownPickupPopup = false;
  bool get hasShownPickupPopup => _hasShownPickupPopup;
  set hasShownPickupPopup(bool value) {
    _hasShownPickupPopup = value;
  }

  String _distance = '';
  String get distance => _distance;
  set distance(String value) {
    _distance = value;
    secureStorage.setString('ff_distance', value);
  }

  void deleteDistance() {
    secureStorage.delete(key: 'ff_distance');
  }

  String _eta = '';
  String get eta => _eta;
  set eta(String value) {
    _eta = value;
    secureStorage.setString('ff_eta', value);
  }

  void deleteEta() {
    secureStorage.delete(key: 'ff_eta');
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}

extension FlutterSecureStorageExtensions on FlutterSecureStorage {
  static final _lock = Lock();

  Future<void> writeSync({required String key, String? value}) async =>
      await _lock.synchronized(() async {
        await write(key: key, value: value);
      });

  void remove(String key) => delete(key: key);

  Future<String?> getString(String key) async => await read(key: key);
  Future<void> setString(String key, String value) async =>
      await writeSync(key: key, value: value);

  Future<bool?> getBool(String key) async => (await read(key: key)) == 'true';
  Future<void> setBool(String key, bool value) async =>
      await writeSync(key: key, value: value.toString());

  Future<int?> getInt(String key) async =>
      int.tryParse(await read(key: key) ?? '');
  Future<void> setInt(String key, int value) async =>
      await writeSync(key: key, value: value.toString());

  Future<double?> getDouble(String key) async =>
      double.tryParse(await read(key: key) ?? '');
  Future<void> setDouble(String key, double value) async =>
      await writeSync(key: key, value: value.toString());

  Future<List<String>?> getStringList(String key) async =>
      await read(key: key).then((result) {
        if (result == null || result.isEmpty) {
          return null;
        }
        return CsvToListConverter()
            .convert(result)
            .first
            .map((e) => e.toString())
            .toList();
      });
  Future<void> setStringList(String key, List<String> value) async =>
      await writeSync(key: key, value: ListToCsvConverter().convert([value]));
}
