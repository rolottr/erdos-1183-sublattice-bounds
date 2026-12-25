module

public import Erdos1183.CertCore

/-!
# Certificate chunk 19 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0010011011101` of word length 13: the colour-`false` ranks are the mask `2203` and the
colour-`true` ranks the mask `5988`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 19: the subtree below the word `0010011011101`. -/
public def chunk19 : Cert :=
    (leaf (join 7 (double 3 chain) chain) (join 2 chain (join 3 chain (join 1 chain (double 2 (double 2 chain))))))

/-- **Chunk 19 passes the certificate test** at its node (word length 13, masks 2203 and
5988); kernel-evaluated. -/
theorem chunk19_ok : ok 13 2203 5988 chunk19 = true := by decide +kernel

/-- The depth of chunk 19: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk19_depth : depth chunk19 = 0 := by decide +kernel

end Erdos1183.CertChunks
