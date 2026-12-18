.define MACRO_LEN (start, end) ((end) - (start + 1))

.define MACRO_LEN_REPEAT (len) ($80 | (len - 1))
