-- Установка leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

-- ========== БАЗОВЫЕ СОЧЕТАНИЯ КАК В VSCODE ==========

-- Сохранение и выход
keymap("n", "<C-s>", ":w<CR>", opts)                    -- Ctrl+S: Сохранить
keymap("i", "<C-s>", "<Esc>:w<CR>a", opts)              -- Ctrl+S в режиме вставки
keymap("n", "<C-w>", ":bd<CR>", opts)                   -- Ctrl+W: Закрыть буфер
keymap("n", "<C-q>", ":qa<CR>", opts)                   -- Ctrl+Q: Выйти из всех

-- Отмена/Повтор
keymap("n", "<C-z>", "u", opts)                         -- Ctrl+Z: Отменить
keymap("i", "<C-z>", "<Esc>ua", opts)                   -- Ctrl+Z в режиме вставки
keymap("n", "<C-y>", "<C-r>", opts)                     -- Ctrl+Y: Повторить

-- Копирование/Вставка/Вырезание (системный буфер)
keymap("v", "<C-c>", '"+y', opts)                       -- Ctrl+C: Копировать
keymap("n", "<C-v>", '"+p', opts)                       -- Ctrl+V: Вставить
keymap("i", "<C-v>", '<C-r>+', opts)                    -- Ctrl+V в режиме вставки
keymap("v", "<C-x>", '"+d', opts)                       -- Ctrl+X: Вырезать
keymap("n", "<C-a>", "ggVG", opts)                      -- Ctrl+A: Выделить всё

-- ========== НАВИГАЦИЯ ==========

-- Перемещение строк (Alt+стрелки)
keymap("n", "<A-Up>", ":m .-2<CR>==", opts)             -- Alt+Up: Переместить строку вверх
keymap("n", "<A-Down>", ":m .+1<CR>==", opts)           -- Alt+Down: Переместить строку вниз
keymap("i", "<A-Up>", "<Esc>:m .-2<CR>==gi", opts)      -- Alt+Up в режиме вставки
keymap("i", "<A-Down>", "<Esc>:m .+1<CR>==gi", opts)    -- Alt+Down в режиме вставки
keymap("v", "<A-Up>", ":m '<-2<CR>gv=gv", opts)         -- Alt+Up для выделения
keymap("v", "<A-Down>", ":m '>+1<CR>gv=gv", opts)       -- Alt+Down для выделения

-- Навигация по буферам
keymap("n", "<C-Tab>", ":bnext<CR>", opts)              -- Ctrl+Tab: Следующий буфер
keymap("n", "<C-S-Tab>", ":bprev<CR>", opts)            -- Ctrl+Shift+Tab: Предыдущий буфер
keymap("n", "<S-l>", ":bnext<CR>", opts)                -- Shift+L: Следующий буфер
keymap("n", "<S-h>", ":bprev<CR>", opts)                -- Shift+H: Предыдущий буфер

-- Навигация по окнам
keymap("n", "<C-h>", "<C-w>h", opts)                    -- Ctrl+H: Окно влево
keymap("n", "<C-j>", "<C-w>j", opts)                    -- Ctrl+J: Окно вниз
keymap("n", "<C-k>", "<C-w>k", opts)                    -- Ctrl+K: Окно вверх
keymap("n", "<C-l>", "<C-w>l", opts)                    -- Ctrl+L: Окно вправо

-- Изменение размера окон
keymap("n", "<C-Up>", ":resize +2<CR>", opts)           -- Ctrl+Up: Увеличить высоту
keymap("n", "<C-Down>", ":resize -2<CR>", opts)         -- Ctrl+Down: Уменьшить высоту
keymap("n", "<C-Left>", ":vertical resize -2<CR>", opts) -- Ctrl+Left: Уменьшить ширину
keymap("n", "<C-Right>", ":vertical resize +2<CR>", opts) -- Ctrl+Right: Увеличить ширину

-- ========== РЕДАКТИРОВАНИЕ ==========

-- Дублирование строк
keymap("n", "<S-A-Down>", "yyp", opts)                  -- Shift+Alt+Down: Дублировать вниз
keymap("n", "<S-A-Up>", "yyP", opts)                    -- Shift+Alt+Up: Дублировать вверх

-- Комментирование (требует плагин Comment.nvim)
keymap("n", "<C-/>", "gcc", { remap = true })           -- Ctrl+/: Закомментировать строку
keymap("v", "<C-/>", "gc", { remap = true })            -- Ctrl+/: Закомментировать выделение

-- Множественные курсоры (Ctrl+D для следующего совпадения)
keymap("n", "<C-d>", "*Ncgn", opts)                     -- Ctrl+D: Выделить следующее совпадение

-- Отступы
keymap("v", "<Tab>", ">gv", opts)                       -- Tab: Увеличить отступ
keymap("v", "<S-Tab>", "<gv", opts)                     -- Shift+Tab: Уменьшить отступ
keymap("n", "<Tab>", ">>", opts)                        -- Tab: Отступ вправо
keymap("n", "<S-Tab>", "<<", opts)                      -- Shift+Tab: Отступ влево

-- ========== ФАЙЛОВЫЙ МЕНЕДЖЕР ==========

-- Дерево файлов
keymap("n", "<C-b>", ":NvimTreeToggle<CR>", opts)       -- Ctrl+B: Показать/скрыть дерево
keymap("n", "<leader>e", ":NvimTreeFocus<CR>", opts)    -- Space+E: Фокус на дереве

-- ========== ПОИСК (TELESCOPE) ==========

-- Быстрый поиск файлов и текста
keymap("n", "<C-p>", ":Telescope find_files<CR>", opts)         -- Ctrl+P: Найти файл
keymap("n", "<C-S-p>", ":Telescope commands<CR>", opts)         -- Ctrl+Shift+P: Команды
keymap("n", "<C-S-f>", ":Telescope live_grep<CR>", opts)        -- Ctrl+Shift+F: Поиск в файлах
keymap("n", "<C-S-o>", ":Telescope lsp_document_symbols<CR>", opts) -- Ctrl+Shift+O: Символы
keymap("n", "<leader>fb", ":Telescope buffers<CR>", opts)       -- Space+FB: Список буферов
keymap("n", "<leader>fh", ":Telescope help_tags<CR>", opts)     -- Space+FH: Помощь

-- ========== LSP ==========

-- Навигация по коду
keymap("n", "gd", vim.lsp.buf.definition, opts)                 -- GD: Перейти к определению
keymap("n", "gD", vim.lsp.buf.declaration, opts)                -- GD: Перейти к объявлению
keymap("n", "gi", vim.lsp.buf.implementation, opts)             -- GI: Перейти к реализации
keymap("n", "gr", vim.lsp.buf.references, opts)                 -- GR: Найти ссылки
keymap("n", "K", vim.lsp.buf.hover, opts)                       -- K: Документация

-- Действия с кодом
keymap("n", "<leader>ca", vim.lsp.buf.code_action, opts)        -- Space+CA: Действия
keymap("n", "<F2>", vim.lsp.buf.rename, opts)                   -- F2: Переименовать
keymap("n", "<leader>rn", vim.lsp.buf.rename, opts)             -- Space+RN: Переименовать

-- Форматирование
keymap("n", "<S-A-f>", vim.lsp.buf.format, opts)                -- Shift+Alt+F: Форматировать
keymap("v", "<S-A-f>", vim.lsp.buf.format, opts)                -- Shift+Alt+F: Форматировать выделение

-- Диагностика
keymap("n", "[d", vim.diagnostic.goto_prev, opts)               -- [D: Предыдущая ошибка
keymap("n", "]d", vim.diagnostic.goto_next, opts)               -- ]D: Следующая ошибка
keymap("n", "<leader>d", vim.diagnostic.open_float, opts)       -- Space+D: Показать ошибку
keymap("n", "<leader>q", vim.diagnostic.setloclist, opts)       -- Space+Q: Список ошибок

-- ========== РАЗДЕЛЕНИЕ ОКОН ==========

keymap("n", "<C-\\>", ":vsplit<CR>", opts)                      -- Ctrl+\: Вертикальный сплит
keymap("n", "<C-S-\\>", ":split<CR>", opts)                     -- Ctrl+Shift+\: Горизонтальный сплит

-- ========== ТЕРМИНАЛ (TOGGLETERM) ==========

-- Основной терминал
keymap("n", "<C-`>", "<cmd>ToggleTerm<CR>", opts)                     -- Ctrl+`: Плавающий терминал
keymap("t", "<C-`>", "<cmd>ToggleTerm<CR>", opts)                     -- Ctrl+` в терминале

-- Разные типы терминалов
keymap("n", "<leader>tf", "<cmd>lua _FLOAT_TOGGLE()<CR>", opts)       -- Space+TF: Плавающий
keymap("n", "<leader>th", "<cmd>lua _HORIZONTAL_TOGGLE()<CR>", opts)  -- Space+TH: Горизонтальный
keymap("n", "<leader>tv", "<cmd>lua _VERTICAL_TOGGLE()<CR>", opts)    -- Space+TV: Вертикальный

-- LazyGit (если установлен)
keymap("n", "<leader>gg", "<cmd>lua _LAZYGIT_TOGGLE()<CR>", opts)     -- Space+GG: LazyGit

-- Навигация внутри терминала
keymap("t", "<Esc>", [[<C-\><C-n>]], opts)                            -- Esc: Выход в нормальный режим
keymap("t", "<C-h>", [[<Cmd>wincmd h<CR>]], opts)                     -- Ctrl+H: Окно влево
keymap("t", "<C-j>", [[<Cmd>wincmd j<CR>]], opts)                     -- Ctrl+J: Окно вниз
keymap("t", "<C-k>", [[<Cmd>wincmd k<CR>]], opts)                     -- Ctrl+K: Окно вверх
keymap("t", "<C-l>", [[<Cmd>wincmd l<CR>]], opts)                     -- Ctrl+L: Окно вправо
