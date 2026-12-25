module

public import Erdos1183.CertCore

/-!
# Certificate chunk 274 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010011000100100` of word length 15: the colour-`false` ranks are the mask `28109` and the
colour-`true` ranks the mask `4658`.  It has 2 leaves, 1 nodes and depth 1.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 274: the subtree below the word `010011000100100`. -/
public def chunk274 : Cert :=
    (node (leaf (join 2 chain (double 1 (double 4 (double 4 chain)))) chain)
    (leaf (join 2 chain (join 1 chain (join 3 chain (double 1 (join 1 chain (double 3 chain)))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (double 3 chain)))))))

/-- **Chunk 274 passes the certificate test** at its node (word length 15, masks 28109 and
4658); kernel-evaluated. -/
theorem chunk274_ok : ok 15 28109 4658 chunk274 = true := by decide +kernel

/-- The depth of chunk 274: the longest branch below the root of the chunk has 1 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk274_depth : depth chunk274 = 1 := by decide +kernel

end Erdos1183.CertChunks
