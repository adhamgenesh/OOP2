abstract class Shape {
  String color;

  Shape(this.color);

  double getArea();

  @override
  String toString() => 'Shape: color = $color';
}

class Rectangle extends Shape {
  int length;
  int width;

  Rectangle(super.color, this.length, this.width);

  @override
  double getArea() => (length * width).toDouble();

  @override
  String toString() =>
      'Rectangle: color = $color, length = $length, width = $width';
}

class Triangle extends Shape {
  int base;
  int height;

  Triangle(super.color, this.base, this.height);

  @override
  double getArea() => 0.5 * base * height;

  @override
  String toString() =>
      'Triangle: color = $color, base = $base, height = $height';
}

void main() {
  List<Shape> shapes = [
    Rectangle('red', 5, 3),
    Triangle('green', 4, 6),
  ];

  for (var s in shapes) {
    print(s);
    print('Area = ${s.getArea()}');
  }
}
