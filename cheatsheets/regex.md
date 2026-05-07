# Regex Cheatsheet

## Anchors

| Pattern | Matches |
|---|---|
| `^` | Start of string (or line with multiline flag) |
| `$` | End of string (or line with multiline flag) |
| `\b` | Word boundary |
| `\B` | Not a word boundary |
| `\A` | Start of string (no multiline) |
| `\Z` | End of string (no multiline) |

---

## Character Classes

| Pattern | Matches |
|---|---|
| `.` | Any character except newline |
| `\d` | Digit `[0-9]` |
| `\D` | Non-digit |
| `\w` | Word character `[a-zA-Z0-9_]` |
| `\W` | Non-word character |
| `\s` | Whitespace `[ \t\n\r\f\v]` |
| `\S` | Non-whitespace |
| `[abc]` | a, b, or c |
| `[^abc]` | Any character except a, b, c |
| `[a-z]` | Lowercase letter |
| `[A-Z]` | Uppercase letter |
| `[0-9]` | Digit (same as `\d`) |
| `[a-zA-Z0-9]` | Alphanumeric |

---

## Quantifiers

| Pattern | Matches |
|---|---|
| `*` | 0 or more (greedy) |
| `+` | 1 or more (greedy) |
| `?` | 0 or 1 (greedy) |
| `{n}` | Exactly n times |
| `{n,}` | n or more times |
| `{n,m}` | Between n and m times |
| `*?` | 0 or more (lazy/non-greedy) |
| `+?` | 1 or more (lazy/non-greedy) |
| `??` | 0 or 1 (lazy/non-greedy) |

---

## Groups & Alternation

| Pattern | Meaning |
|---|---|
| `(abc)` | Capturing group |
| `(?:abc)` | Non-capturing group |
| `(?<name>abc)` | Named capturing group |
| `a\|b` | a or b |
| `\1` | Backreference to group 1 |
| `\k<name>` | Backreference to named group |

---

## Lookahead & Lookbehind

| Pattern | Meaning |
|---|---|
| `(?=abc)` | Positive lookahead: followed by abc |
| `(?!abc)` | Negative lookahead: not followed by abc |
| `(?<=abc)` | Positive lookbehind: preceded by abc |
| `(?<!abc)` | Negative lookbehind: not preceded by abc |

---

## Flags

| Flag | Meaning |
|---|---|
| `i` | Case-insensitive |
| `g` | Global (find all matches) |
| `m` | Multiline (^ and $ match line start/end) |
| `s` | Dotall (`.` matches newline too) |
| `x` | Extended (allow whitespace and comments) |

---

## Common Patterns

```regex
# Email address
^[a-zA-Z0-9._%+\-]+@[a-zA-Z0-9.\-]+\.[a-zA-Z]{2,}$

# URL
https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&\/=]*)

# IPv4 address
^((25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\.){3}(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)$

# Date (YYYY-MM-DD)
^\d{4}-(0[1-9]|1[0-2])-(0[1-9]|[12]\d|3[01])$

# Time (HH:MM:SS)
^([01]\d|2[0-3]):([0-5]\d):([0-5]\d)$

# Phone (US)
^(\+1)?[\s.-]?\(?\d{3}\)?[\s.-]?\d{3}[\s.-]?\d{4}$

# Hex color
^#?([a-fA-F0-9]{6}|[a-fA-F0-9]{3})$

# Credit card (Visa)
^4[0-9]{12}(?:[0-9]{3})?$

# UUID
^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$

# Slug
^[a-z0-9]+(?:-[a-z0-9]+)*$

# Strong password (min 8 chars, 1 upper, 1 lower, 1 digit, 1 special)
^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$

# Username (3-16 chars, letters/digits/underscores)
^[a-zA-Z0-9_]{3,16}$

# HTML tag
<([a-z]+)([^<]+)*(?:>(.*)<\/\1>|\s+\/>)

# IP in log line
\b(?:[0-9]{1,3}\.){3}[0-9]{1,3}\b

# Extract domain from URL
^(?:https?:\/\/)?(?:www\.)?([^\/\?]+)
```

---

## Quick Test (JavaScript)

```js
/pattern/.test(str)          // Returns boolean
str.match(/pattern/g)        // Returns array of matches
str.replace(/old/g, 'new')   // Replace
str.split(/,\s*/)            // Split on comma + optional space

// Named groups
const { year, month, day } = '2024-01-15'.match(
  /(?<year>\d{4})-(?<month>\d{2})-(?<day>\d{2})/
).groups;
```

---

## Quick Test (Python)

```python
import re

re.search(r'pattern', text)           # First match
re.findall(r'pattern', text)          # All matches as list
re.sub(r'old', 'new', text)           # Replace
re.split(r',\s*', text)               # Split

# Named groups
m = re.match(r'(?P<year>\d{4})-(?P<month>\d{2})', '2024-01')
m.group('year')  # '2024'
```
