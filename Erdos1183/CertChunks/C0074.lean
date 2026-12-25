module

public import Erdos1183.CertCore

/-!
# Certificate chunk 74 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001011000100100` of word length 15: the colour-`false` ranks are the mask `28107` and the
colour-`true` ranks the mask `4660`.  It has 2 leaves, 1 nodes and depth 1.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 74: the subtree below the word `001011000100100`. -/
public def chunk74 : Cert :=
    (node
    (leaf (join 1 chain (join 2 chain (join 3 chain (double 1 (join 1 chain (join 6 (double 3 chain) chain)))))) chain)
    (leaf (join 1 chain (join 2 chain (join 3 chain (double 1 (join 1 chain (double 3 chain)))))) (join 2 chain (join 2 chain (join 1 chain (join 4 chain (double 3 chain)))))))

/-- **Chunk 74 passes the certificate test** at its node (word length 15, masks 28107 and
4660); kernel-evaluated. -/
theorem chunk74_ok : ok 15 28107 4660 chunk74 = true := by decide +kernel

/-- The depth of chunk 74: the longest branch below the root of the chunk has 1 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk74_depth : depth chunk74 = 1 := by decide +kernel

end Erdos1183.CertChunks
