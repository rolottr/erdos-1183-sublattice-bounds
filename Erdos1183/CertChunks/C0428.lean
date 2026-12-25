module

public import Erdos1183.CertCore

/-!
# Certificate chunk 428 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01011010001110101` of word length 17: the colour-`false` ranks are the mask `41893` and the
colour-`true` ranks the mask `89178`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 428: the subtree below the word `01011010001110101`. -/
public def chunk428 : Cert :=
    (leaf (join 2 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) chain)))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 4 chain (double 2 (double 2 chain))))))))

/-- **Chunk 428 passes the certificate test** at its node (word length 17, masks 41893 and
89178); kernel-evaluated. -/
theorem chunk428_ok : ok 17 41893 89178 chunk428 = true := by decide +kernel

/-- The depth of chunk 428: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk428_depth : depth chunk428 = 0 := by decide +kernel

end Erdos1183.CertChunks
