abstract class Shape {
  String color;

  Shape(this.color);

  double getArea();

  @override
  String toString() => 'Color: $color, Area: ${getArea()}';
}

class Rectangle extends Shape {
  int length;
  int width;

  Rectangle(this.length, this.width, String color) : super(color);

  @override
  double getArea() => (length * width).toDouble();

  @override
  String toString() => 'Rectangle: length = $length, width = $width, ${super.toString()}';
}

class Triangle extends Shape {
  int base;
  int height;

  Triangle(this.base, this.height, String color) : super(color);

  @override
  double getArea() => (base * height) / 2;

  @override
  String toString() => 'Triangle: base = $base, height = $height, ${super.toString()}';
}
