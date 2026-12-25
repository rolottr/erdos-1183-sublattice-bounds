module

public import Erdos1183.CertCore

/-!
# Certificate chunk 140 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001100010011` of word length 12: the colour-`false` ranks are the mask `883` and the
colour-`true` ranks the mask `3212`.  It has 3 leaves, 2 nodes and depth 2.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 140: the subtree below the word `001100010011`. -/
public def chunk140 : Cert :=
    (node (leaf (double 4 (double 4 chain)) chain) (node
    (leaf (double 4 (double 4 chain)) (join 2 chain (join 1 chain (join 4 chain (join 3 chain (double 1 chain))))))
    (leaf (join 1 chain (join 3 chain (join 2 (double 1 chain) chain))) (join 2 chain (join 1 chain (join 4 chain (join 3 chain (double 1 (double 1 chain)))))))))

/-- **Chunk 140 passes the certificate test** at its node (word length 12, masks 883 and
3212); kernel-evaluated. -/
theorem chunk140_ok : ok 12 883 3212 chunk140 = true := by decide +kernel

/-- The depth of chunk 140: the longest branch below the root of the chunk has 2 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk140_depth : depth chunk140 = 2 := by decide +kernel

end Erdos1183.CertChunks
