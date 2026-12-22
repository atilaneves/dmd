/* Without -unittest the parser skips unittest bodies by counting braces.
 * Braces inside literals and comments must not be counted, and line
 * numbers must still be tracked.
 */

unittest
{
    auto a = "
}";
    auto b = 1r"\" ~ "}";
    /* } */
    // }
    /+ } /+ } +/ +/
    a__EOF__ = 1;
    ls = 1;     cr = 1;    crlf = 1;
}

static assert(__LINE__ == 20);
