module

public import Erdos1183.CertCore

/-!
# Certificate chunk 54 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001001110111` of word length 12: the colour-`false` ranks are the mask `283` and the
colour-`true` ranks the mask `3812`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 54: the subtree below the word `001001110111`. -/
public def chunk54 : Cert :=
    (leaf chain (join 2 chain (double 4 (join 3 chain (double 1 chain)))))

/-- **Chunk 54 passes the certificate test** at its node (word length 12, masks 283 and
3812); kernel-evaluated. -/
theorem chunk54_ok : ok 12 283 3812 chunk54 = true := by decide +kernel

/-- The depth of chunk 54: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk54_depth : depth chunk54 = 0 := by decide +kernel

end Erdos1183.CertChunks
