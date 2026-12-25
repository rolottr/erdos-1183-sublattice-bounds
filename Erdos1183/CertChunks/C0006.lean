module

public import Erdos1183.CertCore

/-!
# Certificate chunk 6 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001000111` of word length 9: the colour-`false` ranks are the mask `59` and the
colour-`true` ranks the mask `452`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 6: the subtree below the word `001000111`. -/
public def chunk6 : Cert :=
    (leaf (join 1 chain (join 2 chain (double 1 chain))) (join 2 chain (join 4 chain (double 1 chain))))

/-- **Chunk 6 passes the certificate test** at its node (word length 9, masks 59 and
452); kernel-evaluated. -/
theorem chunk6_ok : ok 9 59 452 chunk6 = true := by decide +kernel

/-- The depth of chunk 6: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk6_depth : depth chunk6 = 0 := by decide +kernel

end Erdos1183.CertChunks
