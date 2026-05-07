# Vim Cheatsheet

## Modes

| Key | Mode |
|---|---|
| `Esc` or `Ctrl+[` | Normal mode |
| `i` | Insert before cursor |
| `I` | Insert at start of line |
| `a` | Insert after cursor |
| `A` | Insert at end of line |
| `o` | Open new line below |
| `O` | Open new line above |
| `v` | Visual character mode |
| `V` | Visual line mode |
| `Ctrl+v` | Visual block mode |
| `:` | Command mode |
| `R` | Replace mode |

---

## Navigation

```
h j k l     ← ↓ ↑ →
w           Next word start
b           Prev word start
e           Next word end
W B E       Same but WORD (whitespace-separated)
0           Start of line
^           First non-blank character of line
$           End of line
gg          First line of file
G           Last line of file
:42         Go to line 42
42G         Go to line 42
Ctrl+d      Half-page down
Ctrl+u      Half-page up
Ctrl+f      Full page down
Ctrl+b      Full page up
zz          Center current line on screen
H M L       High/middle/low of screen
%           Jump to matching bracket/paren
{ }         Jump to previous/next empty line (paragraph)
```

---

## Editing

```
x           Delete character
dd          Delete line
D           Delete to end of line
cc          Change line
C           Change to end of line
yy          Yank (copy) line
Y           Yank to end of line
p           Paste after cursor
P           Paste before cursor
r<char>     Replace single character
u           Undo
Ctrl+r      Redo
.           Repeat last change
~           Toggle case
>>          Indent line
<<          Dedent line
J           Join current line with next
```

---

## Motions with operators (d, c, y, v)

```
diw         Delete inner word
daw         Delete a word (incl. surrounding space)
di"         Delete inside quotes
da"         Delete a quoted string incl. quotes
di(         Delete inside parentheses
dap         Delete a paragraph
ct,         Change (delete + insert) up to comma
df,         Delete up to and including comma
d3w         Delete 3 words
```

The pattern: `[operator][count][motion]`
Examples: `3dd`, `5yy`, `d$`, `c2w`, `y%`

---

## Search & Replace

```
/pattern    Search forward
?pattern    Search backward
n           Next match
N           Previous match
*           Search for word under cursor (forward)
#           Search for word under cursor (backward)
:noh        Clear search highlights

# Replace in file
:%s/old/new/g           Replace all
:%s/old/new/gc          Replace with confirmation
:5,12s/old/new/g        Replace in lines 5-12
:'<,'>s/old/new/g       Replace in visual selection
:%s/\bword\b/new/g      Whole-word match
```

---

## Splits & Tabs

```
:sp file    Horizontal split (open file)
:vsp file   Vertical split (open file)
Ctrl+w s    Horizontal split
Ctrl+w v    Vertical split
Ctrl+w w    Cycle through windows
Ctrl+w h/j/k/l  Navigate windows
Ctrl+w =    Equalize window sizes
Ctrl+w _    Maximize height
Ctrl+w |    Maximize width
:q          Close window

:tabnew     New tab
:tabnew file  Open file in new tab
gt          Next tab
gT          Previous tab
:tabc       Close tab
```

---

## Buffers

```
:e file     Open file in current window
:ls         List open buffers
:b2         Switch to buffer 2
:bn         Next buffer
:bp         Previous buffer
:bd         Close buffer
:bufdo %s/old/new/g | w    Find/replace in all open buffers
```

---

## Macros

```
qa          Start recording macro into register 'a'
q           Stop recording
@a          Play macro 'a'
@@          Replay last macro
10@a        Play macro 'a' 10 times
:normal @a  Run macro on current line in normal mode
```

---

## Marks

```
ma          Set mark 'a' at current position
'a          Jump to line of mark 'a'
`a          Jump to exact position of mark 'a'
''          Jump to last position before jump
'.          Jump to last change
```

---

## Registers

```
"ayy        Yank line into register 'a'
"ap         Paste from register 'a'
"+y         Yank to system clipboard
"+p         Paste from system clipboard
:reg        List all registers
```

---

## File & Commands

```
:w          Save
:w file     Save as new file
:q          Quit
:q!         Quit without saving
:wq or ZZ   Save and quit
:x          Save if changed, then quit
:e!         Reload file (discard changes)
:r file     Insert file contents below cursor
:! cmd      Run shell command
:r! cmd     Insert command output
```

---

## Folding

```
zf{motion}  Create fold
zo          Open fold
zc          Close fold
za          Toggle fold
zR          Open all folds
zM          Close all folds
```
