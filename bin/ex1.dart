import 'dart:math';

class GeometricObject {
  String color;
  bool filled;

  GeometricObject([this.color = 'white', this.filled = false]);

  @override
  String toString() => 'GeometricObject: color = $color, filled = $filled';
}

class Triangle extends GeometricObject {
  double side1;
  double side2;
  double side3;

  Triangle([
    this.side1 = 1.0,
    this.side2 = 1.0,
    this.side3 = 1.0,
    String color = 'white',
    bool filled = false,
  ]) : super(color, filled);

  double getArea() {
    double s = getPerimeter() / 2;
    return sqrt(s * (s - side1) * (s - side2) * (s - side3));
  }

  double getPerimeter() => side1 + side2 + side3;

  @override
  String toString() =>
      'Triangle: side1 = $side1, side2 = $side2, side3 = $side3';
}

class Rectangle extends GeometricObject {
  double height;
  double width;

  Rectangle([
    this.width = 1.0,
    this.height = 1.0,
    String color = 'white',
    bool filled = false,
  ]) : super(color, filled);

  double getArea() => width * height;

  double getPerimeter() => 2 * (width + height);

  @override
  String toString() => 'Rectangle: height = $height, width = $width';
}

void main() {
  var t1 = Triangle();
  var t2 = Triangle(3, 4, 5, 'red', true);
  print(t1);
  print('Area = ${t1.getArea()}, Perimeter = ${t1.getPerimeter()}');
  print(t2);
  print('Area = ${t2.getArea()}, Perimeter = ${t2.getPerimeter()}');
  print('Color = ${t2.color}, Filled = ${t2.filled}');

  var r1 = Rectangle();
  var r2 = Rectangle(5, 3, 'blue', false);
  print(r1);
  print('Area = ${r1.getArea()}, Perimeter = ${r1.getPerimeter()}');
  print(r2);
  print('Area = ${r2.getArea()}, Perimeter = ${r2.getPerimeter()}');
}
