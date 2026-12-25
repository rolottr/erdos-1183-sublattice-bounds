module

public import Erdos1183.CertCore

/-!
# Certificate chunk 144 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001100010110110` of word length 15: the colour-`false` ranks are the mask `18803` and the
colour-`true` ranks the mask `13964`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 144: the subtree below the word `001100010110110`. -/
public def chunk144 : Cert :=
    (leaf (join 1 chain (join 3 chain (join 1 chain (double 3 (double 3 chain))))) (join 2 chain (join 1 chain (join 4 chain (double 3 chain)))))

/-- **Chunk 144 passes the certificate test** at its node (word length 15, masks 18803 and
13964); kernel-evaluated. -/
theorem chunk144_ok : ok 15 18803 13964 chunk144 = true := by decide +kernel

/-- The depth of chunk 144: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk144_depth : depth chunk144 = 0 := by decide +kernel

end Erdos1183.CertChunks
