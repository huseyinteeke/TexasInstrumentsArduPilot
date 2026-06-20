#include <stdint.h>


class Peripheral {
    public:
        virtual void init() = 0;
        virtual void read() = 0;
        virtual void write() = 0;
        virtual ~Peripheral() = default;
};