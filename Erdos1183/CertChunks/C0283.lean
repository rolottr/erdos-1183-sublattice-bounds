module

public import Erdos1183.CertCore

/-!
# Certificate chunk 283 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010011000100101111` of word length 18: the colour-`false` ranks are the mask `11725` and the
colour-`true` ranks the mask `250418`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 283: the subtree below the word `010011000100101111`. -/
public def chunk283 : Cert :=
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 1 chain (double 3 chain))))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (join 2 chain (double 1 (double 1 chain)))))))))

/-- **Chunk 283 passes the certificate test** at its node (word length 18, masks 11725 and
250418); kernel-evaluated. -/
theorem chunk283_ok : ok 18 11725 250418 chunk283 = true := by decide +kernel

/-- The depth of chunk 283: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk283_depth : depth chunk283 = 0 := by decide +kernel

end Erdos1183.CertChunks
