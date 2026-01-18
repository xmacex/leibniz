---Leibniz/bittaps
-- Output bits of signal on sample
-- → 1 signal
-- → 2 sample
--   1 bit 1  →
--   2 bit 2  →
--   3 bit 3  →
--   4 bit 4  →
--
-- by @xmacex
--
-- Strong inspiration from the Xaoc Leibniz Binary Subsystem.
-- Respect for the innovative idea!

CBITS = 16                      -- crow bit depth
MAXV  = 10                      -- Eurorack spec
SLEW  = 0                       -- some of this can be nice

P          = public
P{bitdepth = 4}:range(1, 4)
P{jf       = 'true'}:options{'true', 'false'}
P{sample   = 0}:type('@')
P{bits     = {0,0,0,0}}:type('@int') -- Updates to these also need to be broadcast

function init()
    input[2].mode('change', 1, 0.5, 'rising')
    input[2].change = function()
        P.sample = digitise(volttoint(input[1].volts))

        for i=1,math.max(P.bitdepth, 4) do
            local b = (P.sample >> i-1) % 2
            P.update('bits', b, i)
            P.broadcast('bits', b, i) -- public variables are a bit unfinished innit?
            output[i].volts = b * MAXV/2
            if P.jf == 'true' then
                ii.jf.trigger(i, b)
            end
        end
    end

    output[3].slew = SLEW
    output[4].slew = SLEW
end

function volttoint(v)  return math.floor((2^CBITS) / MAXV * v)  end
function digitise(i)   return math.floor(i >> CBITS-P.bitdepth) end
function inttovolts(i) return i / 2^P.bitdepth * MAXV           end
