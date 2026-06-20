#include "base.hpp"



class GPIO : virtual public Peripheral {
    private:
        // GPIO specific members
        uint32_t port_base;
        uint32_t pin_mask;
    public:

        GPIO(uint32_t base, uint32_t mask) : port_base(base), pin_mask(mask) {}

        void init() override {
            // Initialize GPIO pins
        }

        void read() override {
            // Read from GPIO pins
        }

        void write(bool state){
            // Write to GPIO pins
            if (state) {
                // Set pin high
                *(volatile uint32_t*)(port_base + pin_mask) = pin_mask;
            } else {
                // Set pin low
                *(volatile uint32_t*)(port_base + pin_mask) = 0;
            }
        }
};



