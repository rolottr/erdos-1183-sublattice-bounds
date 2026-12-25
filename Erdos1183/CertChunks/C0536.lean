module

public import Erdos1183.CertCore

/-!
# Certificate chunk 536 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`011001110110101` of word length 15: the colour-`false` ranks are the mask `10521` and the
colour-`true` ranks the mask `22246`.  It has 2 leaves, 1 nodes and depth 1.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 536: the subtree below the word `011001110110101`. -/
public def chunk536 : Cert :=
    (node
    (leaf (join 3 chain (join 1 chain (join 4 chain (join 3 chain (double 2 chain))))) (join 1 chain (double 4 (double 4 chain))))
    (leaf chain (join 1 chain (double 5 (join 1 chain (join 3 chain (join 4 (double 2 chain) chain)))))))

/-- **Chunk 536 passes the certificate test** at its node (word length 15, masks 10521 and
22246); kernel-evaluated. -/
theorem chunk536_ok : ok 15 10521 22246 chunk536 = true := by decide +kernel

/-- The depth of chunk 536: the longest branch below the root of the chunk has 1 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk536_depth : depth chunk536 = 1 := by decide +kernel

end Erdos1183.CertChunks
