module

public import Erdos1183.CertCore

/-!
# Certificate chunk 529 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`011001110110100010` of word length 18: the colour-`false` ranks are the mask `190745` and the
colour-`true` ranks the mask `71398`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 529: the subtree below the word `011001110110100010`. -/
public def chunk529 : Cert :=
    (leaf (join 3 chain (join 1 chain (join 4 chain (join 3 chain (double 2 (double 2 chain)))))) (join 1 chain (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) chain))))))

/-- **Chunk 529 passes the certificate test** at its node (word length 18, masks 190745 and
71398); kernel-evaluated. -/
theorem chunk529_ok : ok 18 190745 71398 chunk529 = true := by decide +kernel

/-- The depth of chunk 529: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk529_depth : depth chunk529 = 0 := by decide +kernel

end Erdos1183.CertChunks
