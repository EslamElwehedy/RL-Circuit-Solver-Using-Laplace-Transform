function RL_Circuit_Solver()
    % Symbolic variables
    syms t s R L I0

    % User inputs
    V_s_input = input('Enter the time-domain input voltage V_s(t) (e.g., 10, sin(2*t), cos(3*t)): ', 's');
    V_s_time = str2sym(V_s_input);  % Convert input string to symbolic expression

    R_value = input('Enter the resistance value (R) in ohms: ');
    L_value = input('Enter the inductance value (L) in henries: ');
    I0_value = input('Enter the initial current (I(0)) in amps: ');

    % Compute the Laplace transform of V_s(t)
    V_s_laplace = laplace(V_s_time, t, s);

    % Solve for I(s) in the Laplace domain
    % Circuit equation in Laplace domain: L * s * I(s) - L * I(0) + R * I(s) = V_s(s)
    % Rearranging for I(s):
    % I(s) = (V_s(s) + L * I(0)) / (L * s + R)
    I_s = (V_s_laplace + L * I0) / (L * s + R);

    % Compute the inverse Laplace transform to get I(t)
    I_t = ilaplace(subs(I_s, {R, L, I0}, {R_value, L_value, I0_value}), s, t);

    % Display the result
    fprintf('\nCurrent through the inductor, I(t):\n');
    disp(I_t);

    % Numerical plotting
    % Define time vector (0 to 5 times the time constant)
    time_constant = L_value / R_value;
    time = linspace(0, 5 * time_constant, 1000);

    % Convert symbolic I(t) to a MATLAB function
    I_numeric = matlabFunction(I_t, 'Vars', t);

    % Evaluate I(t) for plotting
    I_values = I_numeric(time);

    % Plot the result
    figure;
    plot(time, I_values, 'b-', 'LineWidth', 1.5);
    grid on;
    title('Current Through Inductor in RL Circuit');
    xlabel('Time (s)');
    ylabel('Current (A)');
    legend('I(t)');
end
