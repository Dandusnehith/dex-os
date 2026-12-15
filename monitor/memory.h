#pragma once
#include <QByteArray>
#include <QList>
#include <optional>
#include <limits>

struct Memory {
    qint64 total;
    qint64 available;
};

inline std::optional<Memory> parseMemory(const QByteArray &data)
{
    Memory result{-1, -1};
    for (const auto &line : data.split('\n')) {
        const auto fields = line.simplified().split(' ');
        if (fields.first() != "MemTotal:" && fields.first() != "MemAvailable:")
            continue;
        if (fields.size() != 3 || fields[2] != "kB")
            return {};
        bool ok;
        const auto kib = fields[1].toLongLong(&ok);
        if (!ok || kib < 0 || kib > std::numeric_limits<qint64>::max() / 1024)
            return {};
        (fields.first() == "MemTotal:" ? result.total : result.available) = kib * 1024;
    }
    if (result.total <= 0 || result.available < 0 || result.available > result.total)
        return {};
    return result;
}
