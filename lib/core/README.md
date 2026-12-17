# core

Shared tools that any feature can use.

Features may import `core`, but `core` never imports a feature. Code that only
one feature needs stays in that feature.
