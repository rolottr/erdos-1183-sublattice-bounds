module

public import Erdos1183.CertCore

/-!
# Certificate chunk 498 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`011001011101` of word length 12: the colour-`false` ranks are the mask `1113` and the
colour-`true` ranks the mask `2982`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 498: the subtree below the word `011001011101`. -/
public def chunk498 : Cert :=
    (leaf chain (join 1 chain (join 1 chain (join 3 chain (double 2 (double 2 chain))))))

/-- **Chunk 498 passes the certificate test** at its node (word length 12, masks 1113 and
2982); kernel-evaluated. -/
theorem chunk498_ok : ok 12 1113 2982 chunk498 = true := by decide +kernel

/-- The depth of chunk 498: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk498_depth : depth chunk498 = 0 := by decide +kernel

end Erdos1183.CertChunks
