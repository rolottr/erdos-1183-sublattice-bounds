module

public import Erdos1183.CertCore

/-!
# Certificate chunk 45 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001001110110100010` of word length 18: the colour-`false` ranks are the mask `190747` and the
colour-`true` ranks the mask `71396`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 45: the subtree below the word `001001110110100010`. -/
public def chunk45 : Cert :=
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 3 chain (double 2 (double 2 chain))))))) (join 2 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) chain)))))

/-- **Chunk 45 passes the certificate test** at its node (word length 18, masks 190747 and
71396); kernel-evaluated. -/
theorem chunk45_ok : ok 18 190747 71396 chunk45 = true := by decide +kernel

/-- The depth of chunk 45: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk45_depth : depth chunk45 = 0 := by decide +kernel

end Erdos1183.CertChunks
