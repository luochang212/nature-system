# nature-system

Model of wolf-moose-grass system.

Run 60 rounds in GNU Octave without opening plot windows:

```matlab
rng(377)
ecolab(30, 100, 5, 4, 60, false, false, false)
load results_nm_100_nw_5.mat
disp([find(IT_STATS.tot_f == 0, 1) - 1, IT_STATS.tot_r(end), sum(IT_STATS.eaten)])
% 41  651  143
```
