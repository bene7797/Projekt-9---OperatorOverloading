class Coinstack {
  List<int> coins = [];

  Coinstack(List<int> newCoinStack);

  bool operator >(Coinstack other) {
    return getTotalAmount(this.coins) > getTotalAmount(other.coins);
  }

  bool operator <(Coinstack other) {
    return getTotalAmount(this.coins) > getTotalAmount(other.coins);
  }

  bool operator >=(Coinstack other) {
    return getTotalAmount(this.coins) >= getTotalAmount(other.coins);
  }

  bool operator <=(Coinstack other) {
    return getTotalAmount(this.coins) <= getTotalAmount(other.coins);
  }

  Coinstack operator +(Coinstack other) {
    List<int> newCoinStack = [...this.coins];
    newCoinStack.addAll(other.coins);

    return Coinstack(newCoinStack);
  }

  bool operator ==(Object other) {
    if (other is Coinstack) {
      return getTotalAmount(this.coins) == getTotalAmount(other.coins);
    } else
      return false;
  }

  int getTotalAmount(Coinstack) {
    return coins.reduce((value, element) => value + element);
  }

  Coinstack? operator -(Coinstack other) {
    List<int> resultList = [...this.coins];

    for (int coin in other.coins) {
      if (resultList.contains(coin)) {
        resultList.remove(coin);
      } else {
        return null;
      }
    }

    return Coinstack(resultList);
  }

  @override
  int get hashCode => coins.hashCode;
}
