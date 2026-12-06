function st = banner_step(st, dt)
%BANNER_STEP  Move all agents of the lab banner forward by dt seconds.
%   Same rules as the moving background of the website (assets/js/site.js).

rs = st.rs;
st.t = st.t + dt;

% --- Dictyostelium: a cAMP wave runs outwards from the centre every 6 s;
%     cells take a step inwards while the wave passes them
front = mod(st.t / 6, 1) * 1.25;
c = st.cell;
fr = c.free;
c.a(fr) = c.a(fr) + (rand(rs, nnz(fr), 1) - .5) * .4 * dt;
c.r(fr) = c.r(fr) - .015 * dt;
c.r(~fr) = c.r(~fr) - (.025 + .55 * exp(-((c.r(~fr) - front) / .08).^2)) * dt;
in = c.r < .05;                                   % reached the aggregate: start again outside
c.r(in) = .95 + rand(rs, nnz(in), 1) * .1;
c.free(in) = rand(rs, nnz(in), 1) < .12;
st.cell = c;

% --- fish: circle around the centre (inner fish turn faster), beat the tail
st.fish.th = st.fish.th + .55 * dt ./ st.fish.rho .^ .4;
st.fish.ph = st.fish.ph + 1.3 * dt;

% --- birds: beat the wings
st.bird.f = st.bird.f + 7 * dt * st.bird.s;

% --- locusts: march to the right with a little heading noise
l = st.loc;
l.h = l.h + (rand(rs, numel(l.h), 1) - .5) * 1.2 * dt - l.h * .8 * dt;
l.x = l.x + .045 * l.v .* cos(l.h) * dt;
l.y = l.y + .12 * l.v .* sin(l.h) * dt;
out = l.x > 1.05;                                  % left the band: come back on the left
l.x(out) = -.05;
l.y(out) = rand(rs, nnz(out), 1);
l.y = min(max(l.y, 0), 1);
st.loc = l;
end
