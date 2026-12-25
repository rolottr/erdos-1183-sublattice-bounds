module

public import Erdos1183.CertCore

/-!
# Certificate chunk 313 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010011011101` of word length 12: the colour-`false` ranks are the mask `1101` and the
colour-`true` ranks the mask `2994`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 313: the subtree below the word `010011011101`. -/
public def chunk313 : Cert :=
    (leaf chain (join 1 chain (join 3 chain (join 1 chain (double 2 (double 2 chain))))))

/-- **Chunk 313 passes the certificate test** at its node (word length 12, masks 1101 and
2994); kernel-evaluated. -/
theorem chunk313_ok : ok 12 1101 2994 chunk313 = true := by decide +kernel

/-- The depth of chunk 313: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk313_depth : depth chunk313 = 0 := by decide +kernel

end Erdos1183.CertChunks
