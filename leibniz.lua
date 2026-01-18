---Leibniz
-- Output digitised inputs and their binary AND and OR.
-- → 1 signal 1
-- → 2 signal 2
--   1 digital 1  →
--   2 digital 2  →
--   3 AND        →
--   4 OR         →
--
-- by @xmacex
--
-- Strong inspiration from the Xaoc Leibniz Binary Subsystem.
-- Respect for the innovative idea!

CBITS = 16                      -- crow bit depth
MAXV  = 10                      -- Eurorack spec
SLEW  = 0                       -- some of this can be nice

P          = public
P{bitdepth = 8}:range(1, CBITS)
P{a        = 0}:type('@')
P{b        = 0}:type('@')
P{AND      = 0}:type('@')
P{OR       = 0}:type('@')

function init()
    input[1].mode('stream', 1/2^8)
    input[1].stream = function(v)
        P.a = digitise(volttoint(v))
        P.b = digitise(volttoint(input[2].volts))

        output[1].volts = inttovolts(P.a)
        output[2].volts = inttovolts(P.b)

        P.AND = P.a & P.b
        output[3].volts = inttovolts(P.AND)

        P.OR  = P.a | P.b
        output[4].volts = inttovolts(P.OR)
    end

    output[3].slew = SLEW
    output[4].slew = SLEW
end

function volttoint(v)  return math.floor((2^CBITS) / MAXV * v)  end
function digitise(i)   return math.floor(i >> CBITS-P.bitdepth) end
function inttovolts(i) return i / 2^P.bitdepth * MAXV           end
