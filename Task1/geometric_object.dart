class GeometricObject {
  String color;
  bool filled;

  GeometricObject() : color = 'white', filled = false;

  GeometricObject.withValues(this.color, this.filled);

  @override
  String toString() {
    return 'Color = $color, filled = $filled';
  }
}

class Triangle extends GeometricObject {
  double side1, side2, side3;

  Triangle() : side1 = 1.0, side2 = 1.0, side3 = 1.0;

  Triangle.withSides(this.side1, this.side2, this.side3);

  double getArea() {
    final s = getPerimeter() / 2;
    return (s * (s - side1) * (s - side2) * (s - side3)).sqrt();
  }

  double getPerimeter() => side1 + side2 + side3;

  @override
  String toString() {
    return 'Triangle: side1 = $side1, side2 = $side2, side3 = $side3';
  }
}

class Rectangle extends GeometricObject {
  double height, width;

  Rectangle() : height = 1.0, width = 1.0;

  Rectangle.withValues(this.width, this.height, String color, bool filled)
      : super.withValues(color, filled);

  double getArea() => width * height;

  double getPerimeter() => 2 * (width + height);

  @override
  String toString() {
    return 'Rectangle: height = $height, width = $width';
  }
}

extension on double {
  double sqrt() {
    if (this < 0) throw ArgumentError('Invalid triangle sides');
    var x = this;
    if (x == 0) return 0;
    var guess = x / 2;
    for (var i = 0; i < 20; i++) {
      guess = (guess + x / guess) / 2;
    }
    return guess;
  }
}
