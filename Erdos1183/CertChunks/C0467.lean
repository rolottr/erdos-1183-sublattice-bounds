module

public import Erdos1183.CertCore

/-!
# Certificate chunk 467 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01100010110110` of word length 14: the colour-`false` ranks are the mask `9401` and the
colour-`true` ranks the mask `6982`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 467: the subtree below the word `01100010110110`. -/
public def chunk467 : Cert :=
    (leaf (join 3 chain (join 1 chain (double 3 (double 3 chain)))) (join 1 chain (join 1 chain (join 4 chain (double 3 chain)))))

/-- **Chunk 467 passes the certificate test** at its node (word length 14, masks 9401 and
6982); kernel-evaluated. -/
theorem chunk467_ok : ok 14 9401 6982 chunk467 = true := by decide +kernel

/-- The depth of chunk 467: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk467_depth : depth chunk467 = 0 := by decide +kernel

end Erdos1183.CertChunks
