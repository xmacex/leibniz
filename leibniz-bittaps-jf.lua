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
P{bitdepth = 4}:range(1, 8)
P{jf       = '1st nibble'}:options{'disabled',
				   '1st nibble',
				   '2nd nibble',
				   '2nd nibble crumbs'}
P{sample   = 0}:type('@')
P{bits     = {0,0,0,0,0,0,0,0}}:type('@int') -- Updates to these also need to be broadcast

function init()
    input[2].mode('change', 1, 0.1, 'rising')
    input[2].change = function()
        P.sample = digitise(volttoint(input[1].volts))

        for i=1,P.bitdepth do
            local bit = (P.sample >> i-1) % 2
            P.update('bits', bit, i)
            P.broadcast('bits', bit, i) -- public variables are a bit unfinished innit?
	    -- crow output
	    if i <= 4 then
	       output[i].volts = bit * MAXV/2
	       if P.jf == '1st nibble' then
		  ii.jf.trigger(i, bit)
	       end
	    else
	       if P.jf == '2nd nibble' then
		  ii.jf.trigger(i-4+2, bit)
	       elseif P.jf == '2nd nibble crumbs' then
		  ii.jf.trigger(6-(P.bitdepth-i), bit)
	       end
	    end
	end

	for i=P.bitdepth+1,8 do
	   P.update('bits', "_", i)
	   P.broadcast('bits', "_", i)
	end
    end

    output[3].slew = SLEW
    output[4].slew = SLEW
end

function volttoint(v)  return math.floor((2^CBITS) / MAXV * v)  end
function digitise(i)   return math.floor(i >> CBITS-P.bitdepth) end
function inttovolts(i) return i / 2^P.bitdepth * MAXV           end
