program Square;
uses CRT;

var
  choice: char;
  a, b, h, root: real;
  sTrap, sExact, absErr, relErr: real;

function Ishod(x:real):real; //Исходная функция
begin
  result:=x*x*x -2*x*x +x +2;
end;

function Pervo(x:real):real; //Первообразная
begin
  result:=x*x*x*x/4 -2*x*x*x/3 +x*x/2 +2*x;
end;

procedure FindRoot(var root: real); // Поиск корня
var
  left, right, mid, eps: real;
begin
  left := -1.0; right := 0.0; eps := 0.00001;
  
  while (right - left) > eps do
  begin
    mid := (left + right) / 2;
    if Ishod(left) * Ishod(mid) <= 0 then
      right := mid
    else
      left := mid;
  end;
  
  root := (left + right) / 2;
end;

function sTrapec(curX, h:real):real; // Площадь трапеции
var
  y1, y2:real;
begin
  y1:=Ishod(curX);
  y2:=Ishod(curX+h);
  result:=(y1 +y2)/2 *((curX+h) -curX);
end;

procedure calcul(a, b, h:real; var sTrap, sExact, absErr, relErr: real); // Основное вычисление
var
  curX:real;
begin
  curX:=a; sTrap:=0;
  
  while curX<b do
  begin
    if curX +h <=b then
    begin
      sTrap:= sTrap +sTrapec(curX, h);
      curX:= curX +h
    end else
    begin
        sTrap:= sTrap +sTrapec(curX, b - curX);
        curX:= curX +h
    end;
  end;

  sExact := Pervo(b) - Pervo(a);
  absErr := abs(sExact - sTrap);
  relErr := (absErr / abs(sExact)) * 100;
end;

begin
  sTrap:=0; sExact:=0; absErr:=0; relErr:=0;
  FindRoot(root);
  repeat
    ClrScr;
    writeln('- - - - - - - - - - МЕНЮ - - - - - - - - - -');
    writeln('Функция: f(x) = x*x*x -2*x*x +x +2 | Корень: x = ', root:0:4);
    writeln('1. Ввод пределов [a= ', a:0:4, ', b= ', b:0:4,']');
    writeln('2. Ввод шага интегрирования [h= ', h:0:4,']');
    writeln('3. Рассчет');
    writeln('0. Выход');
    writeln('= = = = = = = = = = = = = = = = = = = = = =');
    writeln('Методом трапеции: S= ', sTrap:0:4);
    writeln('Точное значение: S= ', sExact:0:4);
    writeln('Абс. погрешность: ',absErr:0:4);
    writeln('Отно. погрешность: ',relErr:0:4,' %');
    choice := ReadKey;
    
    case choice of
      '1':
      begin
        ClrScr;
        writeln('Текущие пределы: [a = ', a:0:4, ', b = ', b:0:4, ']');
        write('Введите пределы a и b через пробел: ');
        readln(a, b);
        if a>b then swap(a,b);
        if a=b then
        begin
          write('Пределы не должны совпадать. Нажмите любую клавишу...');
          a:=0; b:=0;
          ReadKey;
        end;
        if b <= root then
        begin
          a := 0; b := 0;
          writeln('Весь отрезок находится левее корня! Нажмите любую клавишу...');
          ReadKey;
        end
        else if a < root then
        begin
          a := root;
          writeln('Левый предел был сдвинут к корню (', root:0:4, '). Нажмите любую клавишу...');
          ReadKey;
        end;
        if (a < b) and (h > b - a) then
        begin
          h := b - a;
          writeln('Шаг превышал длину отрезка и был уменьшен до ', h:0:4, '. Нажмите любую клавишу...');
          ReadKey;
        end;
      end;
      
      '2':
      begin
        ClrScr;
        write('Введите шаг h: ');
        readln(h);
        if h<=0 then
        begin
          write('Шаг должен быть положительным. Нажмите любую клавишу...');
          h:=0;
          ReadKey;
        end;
        if (a < b) and (h > b - a) then
        begin
          h := b - a;
          writeln('Шаг превышал длину отрезка и был уменьшен до ', h:0:4, '. Нажмите любую клавишу...');
          ReadKey;
        end;
      end;
      
      '3':
      begin
        ClrScr;
        if (a = b) or (h = 0) then
        begin
          write('Сначала введите пределы и шаг интегрирования. Нажмите любую клавишу...');
          ReadKey
        end else
        begin
            calcul(a, b, h, sTrap, sExact, absErr, relErr);
        end;
      end;
      
      '0': write('Выход из программы.');
    else
      ClrScr; write('Ошибка: выберите пункт из списка. Нажмите любую клавишу...'); ReadKey;
    end;
    
    writeln;
  until choice = '0';
end.