abstract class StoreKey {
  final String name;

  StoreKey({required this.name});
}

// Preference Store
abstract class PreferenceStoreKey implements StoreKey {
}

abstract class PreferenceStoreIntValueKey implements PreferenceStoreKey {
}

abstract class PreferenceStoreBoolValueKey implements PreferenceStoreKey {
}

abstract class PreferenceStoreStringValueKey implements PreferenceStoreKey {
}

abstract class PreferenceStoreObjectValueKey implements PreferenceStoreKey {
}

// Secure Store
abstract class SecureStoreKey implements StoreKey {
}

abstract class SecureStoreStringValueKey implements SecureStoreKey {
}

abstract class SecureStoreObjectValueKey implements SecureStoreKey {
}