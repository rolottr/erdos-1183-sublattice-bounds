module

public import Erdos1183.CertCore

/-!
# Certificate chunk 509 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0110011010101` of word length 13: the colour-`false` ranks are the mask `2713` and the
colour-`true` ranks the mask `5478`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 509: the subtree below the word `0110011010101`. -/
public def chunk509 : Cert :=
    (leaf (join 3 chain (join 1 chain (join 3 chain (double 2 chain)))) (join 1 chain (join 1 chain (join 3 chain (join 1 chain (double 2 (double 2 chain)))))))

/-- **Chunk 509 passes the certificate test** at its node (word length 13, masks 2713 and
5478); kernel-evaluated. -/
theorem chunk509_ok : ok 13 2713 5478 chunk509 = true := by decide +kernel

/-- The depth of chunk 509: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk509_depth : depth chunk509 = 0 := by decide +kernel

end Erdos1183.CertChunks
