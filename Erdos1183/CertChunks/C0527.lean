module

public import Erdos1183.CertCore

/-!
# Certificate chunk 527 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0110011101100` of word length 13: the colour-`false` ranks are the mask `6425` and the
colour-`true` ranks the mask `1766`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 527: the subtree below the word `0110011101100`. -/
public def chunk527 : Cert :=
    (leaf (double 4 (double 4 chain)) (join 1 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) chain)))))

/-- **Chunk 527 passes the certificate test** at its node (word length 13, masks 6425 and
1766); kernel-evaluated. -/
theorem chunk527_ok : ok 13 6425 1766 chunk527 = true := by decide +kernel

/-- The depth of chunk 527: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk527_depth : depth chunk527 = 0 := by decide +kernel

end Erdos1183.CertChunks
