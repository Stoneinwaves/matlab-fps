% Run from the repository root with MATLAB R2023a.
ids = [88 4 24];
positions = fps.Grid.pack(ids,4,3);
assert(isequal(positions,[1 1 0;3 1 0;3 3 0]));
assert(~fps.Grid.fits(ids,positions,4,3,1,[3 3 0]));
assert(isempty(fps.Grid.find(ids,positions,4,3,1)));
assert(isequal(fps.Grid.find([],zeros(0,3),3,2,88),[1 1 1]));
disp('Grid checks passed')
