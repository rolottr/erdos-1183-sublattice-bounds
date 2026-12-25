module

public import Erdos1183.CertCore

/-!
# Certificate chunk 288 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01001100010110110` of word length 17: the colour-`false` ranks are the mask `75213` and the
colour-`true` ranks the mask `55858`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 288: the subtree below the word `01001100010110110`. -/
public def chunk288 : Cert :=
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (double 3 (double 3 chain)))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (double 3 chain))))))

/-- **Chunk 288 passes the certificate test** at its node (word length 17, masks 75213 and
55858); kernel-evaluated. -/
theorem chunk288_ok : ok 17 75213 55858 chunk288 = true := by decide +kernel

/-- The depth of chunk 288: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk288_depth : depth chunk288 = 0 := by decide +kernel

end Erdos1183.CertChunks
