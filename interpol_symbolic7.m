t = 0:10;
T = [72.5 78.1 86.4 92.3 110.6 111.5 109.3 110.2 110.5 109.9 110.2];
tt = linspace(0,10,500);
Tl = interp1(t,T,tt,'linear');
Ts = interp1(t,T,tt,'spline');

% 1.
figure; plot(t,T,'ko','MarkerFaceColor','k'); hold on;
plot(tt,Tl,'b'); plot(tt,Ts,'r');
legend('Данные','Линейная','Сплайн'); grid on;
xlabel('t'); ylabel('T');

% 2.
tq = [0.6 2.5 4.7 8.9];
disp([interp1(t,T,tq,'linear'); interp1(t,T,tq,'spline')]');

fprintf('-----------------------------------\n');
% 3.
Tq = [75, 85, 90, 105];
pp = spline(t, T);

Td_lin = interp1(t, T, tt, 'linear');
Td_spl = ppval(pp, tt);

for i = 1:4
    [~, idx_lin] = min(abs(Td_lin - Tq(i)));
    [~, idx_spl] = min(abs(Td_spl - Tq(i)));
    disp([td(idx_lin), td(idx_spl)]);
end
