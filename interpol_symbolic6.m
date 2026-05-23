t_known = [1, 2, 3, 4, 6, 7, 8, 10, 11, 12];
T_known = [10, 9, 18, 24, 21, 20, 18, 15, 13, 11];

p = polyfit(t_known, T_known, 9);
t_all = 1:12;
T_all = polyval(p, t_all);

disp([t_all', T_all']);

figure;
plot(t_known, T_known, 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r'); hold on;
plot(t_all, T_all, 'b-', 'LineWidth', 2);
grid on;
xlabel('Время (ч)');
ylabel('Температура (°C)');
hold off;
