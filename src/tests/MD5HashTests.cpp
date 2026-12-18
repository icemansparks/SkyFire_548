/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*/

#include "MD5.h"

#include <cstdio>
#include <iostream>
#include <string>

namespace
{
    std::string Hex(uint8 const* digest)
    {
        std::string out;
        char buf[3];
        for (int i = 0; i < 16; ++i)
        {
            std::snprintf(buf, sizeof(buf), "%02x", digest[i]);
            out += buf;
        }
        return out;
    }

    // Hashes input the way AddonMgr hashes banned addon names and versions.
    std::string HashString(std::string const& input)
    {
        uint8 digest[16] = {};
        MD5Hash hash;
        hash.UpdateData(input);
        hash.Finalize(digest, sizeof(digest));
        return Hex(digest);
    }

    bool Expect(std::string const& input, std::string const& expected)
    {
        std::string const actual = HashString(input);
        if (actual == expected)
            return true;

        std::cerr << "MD5(\"" << input << "\") = " << actual << ", expected " << expected << "\n";
        return false;
    }
}

int main()
{
    bool ok = true;

    // RFC 1321 test suite: the same bytes the one-shot MD5() call produced.
    ok &= Expect("", "d41d8cd98f00b204e9800998ecf8427e");
    ok &= Expect("a", "0cc175b9c0f1b6a831c399e269772661");
    ok &= Expect("abc", "900150983cd24fb0d6963f7d28e17f72");
    ok &= Expect("message digest", "f96b697d7cb7938d525a2f31aaf161d0");
    ok &= Expect("abcdefghijklmnopqrstuvwxyz", "c3fcd3d76192e4007dfb496cca67e13b");
    ok &= Expect("12345678901234567890123456789012345678901234567890123456789012345678901234567890",
        "57edf4a22be3c955ac49da2e2107b67a");

    return ok ? 0 : 1;
}
