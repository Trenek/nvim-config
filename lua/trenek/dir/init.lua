local goUp = require('trenek.dir.dirConfig.goUp')

vim.keymap.set('n', '-', goUp)
-- check `help CTRL-W` for nice window shortcuts
--
-- Few nice ones:
-- <C-w>v create one on left
-- <C-w></> resize
-- <C-w>| set size vertical
--
-- <C-w>s create on above
-- <C-w>+/- resize
-- <C-w>_ set size horizontal
--
-- <C-w>h/j/k/l move around
-- <C-w>H/J/K/L move around radically
--
-- <C-w>n new window
-- <C-w>q quit window
-- <C-w>o quit all windows except this one
-- <C-w>f open file
-- <C-w>T move to new tab
-- <C-w>r rotate
-- <C-w>= equalize sizes
