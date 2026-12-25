module

public import Erdos1183.CertCore

/-!
# Certificate chunk 284 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01001100010011` of word length 14: the colour-`false` ranks are the mask `3533` and the
colour-`true` ranks the mask `12850`.  It has 3 leaves, 2 nodes and depth 2.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 284: the subtree below the word `01001100010011`. -/
public def chunk284 : Cert :=
    (node
    (leaf (join 2 chain (double 4 (double 4 chain))) (join 1 chain (double 4 (double 4 chain))))
    (node
    (leaf (join 2 chain (double 4 (double 4 chain))) (join 1 chain (join 12 (double 4 (double 4 chain)) chain)))
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) chain)))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (double 1 (double 1 chain))))))))))

/-- **Chunk 284 passes the certificate test** at its node (word length 14, masks 3533 and
12850); kernel-evaluated. -/
theorem chunk284_ok : ok 14 3533 12850 chunk284 = true := by decide +kernel

/-- The depth of chunk 284: the longest branch below the root of the chunk has 2 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk284_depth : depth chunk284 = 2 := by decide +kernel

end Erdos1183.CertChunks
