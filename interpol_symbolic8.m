
x  = -3:0.5:3;
y  = 1 ./ atan(1 + 10*x.^2);
xx = linspace(-3, 3, 500);


pps = {interp1(x,y,'nearest','pp'),
       interp1(x,y,'linear', 'pp'),
       interp1(x,y,'pchip',  'pp'),
       spline(x,y)};

labels = {'nearest','linear','pchip','spline'};
colors = {'k','b','g','r'};

figure;
hold on;
plot(x, y, 'ms', 'MarkerFaceColor','m', 'MarkerSize',6);

for i = 1:4
    plot(xx, ppval(pps{i}, xx), colors{i}, 'LineWidth', 1.2);
end

legend(['Данные', labels]); grid on;
xlabel('x'); ylabel('y');
