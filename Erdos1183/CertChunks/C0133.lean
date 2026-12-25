module

public import Erdos1183.CertCore

/-!
# Certificate chunk 133 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0011000100101110000` of word length 19: the colour-`false` ranks are the mask `494451` and the
colour-`true` ranks the mask `29836`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 133: the subtree below the word `0011000100101110000`. -/
public def chunk133 : Cert :=
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (double 1 (double 1 chain))))))) (join 2 chain (join 1 chain (join 4 chain (join 3 chain (join 2 chain (double 1 chain)))))))

/-- **Chunk 133 passes the certificate test** at its node (word length 19, masks 494451 and
29836); kernel-evaluated. -/
theorem chunk133_ok : ok 19 494451 29836 chunk133 = true := by decide +kernel

/-- The depth of chunk 133: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk133_depth : depth chunk133 = 0 := by decide +kernel

end Erdos1183.CertChunks
