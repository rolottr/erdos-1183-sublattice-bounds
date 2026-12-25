module

public import Erdos1183.CertCore

/-!
# Certificate chunk 21 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001001110000` of word length 12: the colour-`false` ranks are the mask `3867` and the
colour-`true` ranks the mask `228`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 21: the subtree below the word `001001110000`. -/
public def chunk21 : Cert :=
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (double 1 (double 1 chain)))))) (join 2 chain (join 3 chain (double 1 chain))))

/-- **Chunk 21 passes the certificate test** at its node (word length 12, masks 3867 and
228); kernel-evaluated. -/
theorem chunk21_ok : ok 12 3867 228 chunk21 = true := by decide +kernel

/-- The depth of chunk 21: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk21_depth : depth chunk21 = 0 := by decide +kernel

end Erdos1183.CertChunks
