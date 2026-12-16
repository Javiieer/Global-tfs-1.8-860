// Standalone arithmetic regression model for Game::addMoney.
// c++ -std=c++17 -Wall -Wextra -Werror global001_currency.cpp -o global001 && ./global001
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <limits>

int main()
{
    for (uint64_t coins : {uint64_t(1), uint64_t(99), uint64_t(100), uint64_t(101),
                          uint64_t(65535), uint64_t(65536), uint64_t(65537),
                          uint64_t(4294967296ULL), std::numeric_limits<uint64_t>::max()}) {
        uint64_t money = coins;
        const uint64_t worth = 1;
        uint64_t currencyCoins = money / worth;
        money -= currencyCoins * worth;
        const uint16_t count = static_cast<uint16_t>(std::min<uint64_t>(100, currencyCoins));
        assert(count > 0 && count <= 100 && count <= currencyCoins);
        assert(money == 0 && currencyCoins - count < currencyCoins);
        if (coins <= 65537) {
            uint64_t delivered = 0;
            while (currencyCoins > 0) {
                const uint16_t count = static_cast<uint16_t>(std::min<uint64_t>(100, currencyCoins));
                currencyCoins -= count;
                delivered += count;
            }
            assert(delivered == coins);
        }
    }
}
