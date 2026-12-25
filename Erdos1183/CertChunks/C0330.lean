module

public import Erdos1183.CertCore

/-!
# Certificate chunk 330 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010011101001001` of word length 15: the colour-`false` ranks are the mask `13965` and the
colour-`true` ranks the mask `18802`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 330: the subtree below the word `010011101001001`. -/
public def chunk330 : Cert :=
    (leaf (join 2 chain (join 1 chain (join 4 chain (double 3 chain)))) (join 1 chain (join 3 chain (join 1 chain (double 3 (double 3 chain))))))

/-- **Chunk 330 passes the certificate test** at its node (word length 15, masks 13965 and
18802); kernel-evaluated. -/
theorem chunk330_ok : ok 15 13965 18802 chunk330 = true := by decide +kernel

/-- The depth of chunk 330: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk330_depth : depth chunk330 = 0 := by decide +kernel

end Erdos1183.CertChunks
