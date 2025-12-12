void main(){

  num sum (List<num> arr){
    return arr.fold(0,(a,b)=> a+b);
  }

  print(sum([]));
  print(sum([1,2,3,4,5]));
  print(sum([1, 2, 3.4, 4.3]));
  print(sum([1, -3, 2, 3, 4, -1]));

List<int> oddOnesOut(List<int> nums) {
  final counts = <int, int>{};

  for (var n in nums) {
    counts[n] = (counts[n] ?? 0) + 1;
  }

  return nums.where((n) => counts[n]! % 2 == 0).toList();
}

print(oddOnesOut([1, 2, 3, 1, 3, 3]));
print(oddOnesOut([75, 68, 75, 47, 68]));
print(oddOnesOut([42, 72, 32, 4, 94, 82, 67, 67]) );


List<int> flattenAndSort(List<List<int>> nums) {
  return nums.expand((e) => e).toList()..sort();
}

print(flattenAndSort([]));
print(flattenAndSort([[]]));
print(flattenAndSort([[1, 3, 5], [100], [2, 4, 6]]));
print(flattenAndSort([[111, 999], [222], [333], [444], [888], [777], [666], [555]]));


int duplicateCount(String text) {
  final counts = <String, int>{};
  final lower = text.toLowerCase();

  for (var char in lower.split('')) {
    counts[char] = (counts[char] ?? 0) + 1;
  }

  return counts.values.where((count) => count > 1).length;
}
  print(duplicateCount(""));
  print(duplicateCount("abcde"));
  print(duplicateCount("aabbcde"));
  print(duplicateCount("aabBcde"));
  print(duplicateCount("Indivisibility"));

}
