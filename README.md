# Happy Kit

```bash
bash tool.sh
bash tool.sh /path/to/project
bash tool.sh -- ./-unusual-name
bash tool.sh --help
```

A read-only directory snapshot utility using only Bash builtins. Requires Bash 3.2 or newer; no installation or dependencies.

Prints the resolved directory path and counts of immediate files, directories, symlinks, and other entries. Includes hidden entries, does not recurse, and counts symlinks separately without following them.

Exits with `0` on success, `1` when entering the directory fails, or `2` for invalid arguments. Directory contents may change while counting.

By Kirana Pratama, Pekanbaru.
