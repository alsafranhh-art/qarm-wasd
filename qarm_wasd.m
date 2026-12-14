function qarm_wasd(mode)
%QARM_WASD  Drive the Quanser QArm with the laptop keyboard.
%
%   qarm_wasd          drive the real arm (USB plugged in, arm powered on)
%   qarm_wasd('sim')   practice mode: no arm needed, nothing moves
%   qarm_wasd('test')  quick self-check of the movement maths
%
%   Click the window first so it gets the keys, then HOLD a key to move:
%     A / D    turn the base left / right
%     W / S    lean the arm forward / back      (shoulder)
%     Q / E    lift / lower the forearm         (elbow)
%     Space    open / close the gripper
%     H        go back home slowly (all joints to 0)
%     Esc      stop and quit (or just close the window)
%
%   Needs MATLAB with QUARC (not needed for 'sim').
%   Close any Simulink/QUARC model or qarm_bridge that is using the arm first.

    if nargin < 1, mode = 'arm'; end
    if strcmpi(mode, 'test'), selfTest(); return; end
    sim = strcmpi(mode, 'sim');

    % ------------------------------------------------ settings (tune here)
    SPEED_DEG   = 30;        % joint speed while a key is held, degrees per second
    DIR         = [1 1 1];   % base, shoulder, elbow: set to -1 if a key moves the wrong way
    GRIP_CLOSED = 0.8;       % 0 = open, 1 = fully closed. Lower it if it squeezes too hard
    KEY_TIMEOUT = 1.0;       % s. Safety: a key counts as released if Windows stops repeating it
    d2r = pi / 180;
    LIM_MIN = [-165 -80 -90 -155] * d2r;   % 5 deg inside Quanser's QArm limits
    LIM_MAX = [ 165  80  70  155] * d2r;   % (base, shoulder, elbow, wrist)

    KEYS  = {'a', 'd', 'w', 's', 'q', 'e'};
    JOINT = [ 1   1   2   2   3   3 ];
    SIGN  = [ 1  -1   1  -1  -1   1 ] .* DIR(JOINT);

    % ------------------------------------------------------------ open arm
    board = [];
    if sim
        q = [0 0 0 0];
        grip = 0;
        fprintf('Practice mode: no arm connected, nothing will move.\n');
    else
        if isempty(which('hil_open'))
            error('qarm_wasd:quarc', ['QUARC is not installed or not on the MATLAB path ' ...
                '(hil_open not found). Use qarm_wasd(''sim'') to practise without the arm.']);
        end
        fprintf('Opening QArm...\n');
        board = hil_open('qarm_usb', '0');
        closer = onCleanup(@() closeBoard(board)); %#ok<NASGU>
        % Position mode on all joints and the gripper (same options Quanser uses).
        hil_set_card_specific_options(board, [ ...
            'j0_mode=0;j1_mode=0;j2_mode=0;j3_mode=0;gripper_mode=0;' ...
            'j0_profile_config=0;j0_profile_velocity=1.5708;j0_profile_acceleration=1.0472;' ...
            'j1_profile_config=0;j1_profile_velocity=1.5708;j1_profile_acceleration=1.0472;' ...
            'j2_profile_config=0;j2_profile_velocity=1.5708;j2_profile_acceleration=1.0472;' ...
            'j3_profile_config=0;j3_profile_velocity=1.5708;j3_profile_acceleration=1.0472;']);
        [q, grip] = readArm(board);
        fprintf('QArm open. Joint angles (deg): %s\n', mat2str(round(q / d2r, 1)));
    end
    cmd = q;                      % start exactly where the arm is: no jump

    % ------------------------------------------------------------- window
    clk = tic;
    lastSeen = -inf(1, numel(KEYS));
    gripClosed = grip > 0.4;
    spaceDown = false;
    homing = false;
    quit = false;

    fig = figure('Name', 'QArm keyboard control', 'NumberTitle', 'off', 'MenuBar', 'none', ...
        'ToolBar', 'none', 'Position', [100 100 560 300], 'Color', 'w', ...
        'KeyPressFcn', @onKeyDown, 'KeyReleaseFcn', @onKeyUp, 'CloseRequestFcn', @onClose);
    lbl = uicontrol(fig, 'Style', 'text', 'Units', 'normalized', 'Position', [.03 .03 .94 .94], ...
        'FontName', 'Consolas', 'FontSize', 12, 'BackgroundColor', 'w', ...
        'HorizontalAlignment', 'left', 'Enable', 'inactive', 'String', 'Starting...');
    if sim, modeText = 'PRACTICE MODE (no arm)'; else, modeText = 'ARM CONNECTED - keep the area clear'; end

    % --------------------------------------------------------------- loop
    period = 0.02;                % 50 Hz, same as the booth bridge
    lastTick = tic;
    lastLabel = tic;
    while ~quit
        loopStart = tic;
        step = SPEED_DEG * d2r * min(toc(lastTick), 0.1);
        lastTick = tic;

        held = (toc(clk) - lastSeen) < KEY_TIMEOUT;
        delta = zeros(1, 4);
        for k = find(held)
            delta(JOINT(k)) = delta(JOINT(k)) + SIGN(k) * step;
        end
        if any(delta), homing = false; end
        if homing
            delta = min(max(-cmd, -step), step);
            if all(abs(cmd) < 1e-3), homing = false; end
        end
        cmd = moveJoints(cmd, delta, LIM_MIN, LIM_MAX);
        grip = GRIP_CLOSED * gripClosed;

        if sim
            q = cmd;
        else
            writeArm(board, cmd, grip, [0 1 0]);
            q = readArm(board);
        end

        if toc(lastLabel) > 0.15
            if gripClosed, g = 'CLOSED'; else, g = 'open'; end
            set(lbl, 'String', sprintf([ ...
                '%s\nClick this window first, then HOLD a key.\n\n' ...
                '  Base     %7.1f deg     A / D\n' ...
                '  Shoulder %7.1f deg     W / S\n' ...
                '  Elbow    %7.1f deg     Q / E\n' ...
                '  Gripper  %-7s         Space\n\n' ...
                '  H = home      Esc = stop and quit'], ...
                modeText, q(1) / d2r, q(2) / d2r, q(3) / d2r, g));
            lastLabel = tic;
        end
        drawnow;
        pause(max(0, period - toc(loopStart)));
    end
    delete(fig);
    fprintf('Stopped. Arm holds where it is.\n');

    % ------------------------------------------------------- key callbacks
    function onKeyDown(~, evt)
        k = find(strcmp(evt.Key, KEYS), 1);
        if ~isempty(k)
            lastSeen(k) = toc(clk);            % Windows repeats this while the key is held
        elseif strcmp(evt.Key, 'space')
            if ~spaceDown, gripClosed = ~gripClosed; end
            spaceDown = true;
        elseif strcmp(evt.Key, 'h')
            homing = true;
        elseif strcmp(evt.Key, 'escape')
            quit = true;
        end
    end

    function onKeyUp(~, evt)
        k = find(strcmp(evt.Key, KEYS), 1);
        if ~isempty(k), lastSeen(k) = -inf; end
        if strcmp(evt.Key, 'space'), spaceDown = false; end
    end

    function onClose(~, ~)
        quit = true;
    end
end

% ================================================================ helpers
function cmd = moveJoints(cmd, delta, lo, hi)
    % Apply a move but stop at the limits. A joint already past a limit
    % never jumps back; it may only move back toward the safe range.
    cmd = min(max(cmd + delta, min(lo, cmd)), max(hi, cmd));
end

function [q, g] = readArm(board)
    % Other channels 1000..1003 = joint angles (rad), 1004 = gripper (0.1 open .. 0.9 closed)
    [~, ~, ~, other] = hil_read(board, [], [], [], [1000 1001 1002 1003 1004]);
    other = double(other(:)');
    if numel(other) ~= 5 || any(~isfinite(other))
        error('qarm_wasd:read', 'Invalid reading from the QArm.');
    end
    q = other(1:4);
    g = min(max((other(5) - 0.1) / 0.8, 0), 1);
end

function writeArm(board, q, grip, led)
    % Other channels 1000..1003 joints (rad), 1004 gripper, 11005..11007 base LED (r g b)
    hil_write(board, [], [], [], [1000 1001 1002 1003 1004 11005 11006 11007], ...
        [], [], [], [q(:)' (0.1 + 0.8 * grip) led(:)']);
end

function closeBoard(board)
    try
        hil_close(board);
    catch
    end
end

function selfTest()
    lo = -ones(1, 4);
    hi = ones(1, 4);
    assert(isequal(moveJoints([0 0 0 0], [0.5 0 0 0], lo, hi), [0.5 0 0 0]));      % normal move
    assert(isequal(moveJoints([0.75 0 0 0], [0.5 0 0 0], lo, hi), [1 0 0 0]));     % stops at limit
    assert(isequal(moveJoints([0 -0.75 0 0], [0 -0.5 0 0], lo, hi), [0 -1 0 0]));  % lower limit too
    assert(isequal(moveJoints([1.5 0 0 0], [0.25 0 0 0], lo, hi), [1.5 0 0 0]));   % past limit: no further
    assert(isequal(moveJoints([1.5 0 0 0], [-0.25 0 0 0], lo, hi), [1.25 0 0 0])); % but may come back
    assert(isequal(moveJoints([1.5 0 0 0], [0 0 0 0], lo, hi), [1.5 0 0 0]));      % and never jumps
    disp('qarm_wasd self-test passed.');
end
