#pragma once
#include <cstddef>
namespace nw {
enum class PayloadKind { Embedded, External, Empty };
struct PayloadEntry { const char* section; const char* name; PayloadKind kind; const unsigned char* data; unsigned long long size; const char* path; };
const PayloadEntry* Payloads();
std::size_t PayloadCount();
const PayloadEntry* FindPayload(const char* section);
} // namespace nw
