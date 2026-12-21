#include <rocksdb/version.h>

int main() {
    return rocksdb::GetRocksVersionAsString().empty();
}
