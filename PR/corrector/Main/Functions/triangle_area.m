function A = triangle_area(p1, p2, p3)
    format long e
    x1 = p1(1); y1 = p1(2);
    x2 = p2(1); y2 = p2(2);
    x3 = p3(1); y3 = p3(2);

    A = 0.5 * abs( x1*(y2 - y3) + x2*(y3 - y1) + x3*(y1 - y2) );
end
