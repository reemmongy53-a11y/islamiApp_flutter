class MyStack<E> {
  final _list = <E>[];

  void push(E value) => _list.add(value);

  E pop() {
    if (_list.isEmpty) {
      throw StateError('Cannot pop from an empty stack.');
    }
    return _list.removeLast();
  }

  E get peek {
    if (_list.isEmpty) {
      throw StateError('Cannot peek into an empty stack.');
    }
    return _list.last;
  }

  bool get isEmpty => _list.isEmpty;

  bool get isNotEmpty => _list.isNotEmpty;

  int get length => _list.length;

  @override
  String toString() => _list.toString();
}

void main() {
  final myStack = MyStack<int>();

  myStack.push(10);
  myStack.push(20);
  myStack.push(30);

  print('Stack: $myStack'); // Output: Stack: [10, 20, 30]
  print(
    'Top element (peek): ${myStack.peek}',
  ); // Output: Top element (peek): 30

  final poppedValue = myStack.pop();
  print('Popped value: $poppedValue'); // Output: Popped value: 30
  print('Stack after pop: $myStack'); // Output: Stack after pop: [10, 20]

  print('Is stack empty? ${myStack.isEmpty}'); // Output: Is stack empty? false
}
