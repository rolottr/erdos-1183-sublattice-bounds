module

public import Erdos1183.CertCore

/-!
# Certificate chunk 79 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001011000100101111` of word length 18: the colour-`false` ranks are the mask `11723` and the
colour-`true` ranks the mask `250420`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 79: the subtree below the word `001011000100101111`. -/
public def chunk79 : Cert :=
    (leaf (join 1 chain (join 2 chain (join 3 chain (join 1 chain (double 3 chain))))) (join 2 chain (join 2 chain (join 1 chain (join 4 chain (join 3 chain (join 2 chain (double 1 (double 1 chain)))))))))

/-- **Chunk 79 passes the certificate test** at its node (word length 18, masks 11723 and
250420); kernel-evaluated. -/
theorem chunk79_ok : ok 18 11723 250420 chunk79 = true := by decide +kernel

/-- The depth of chunk 79: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk79_depth : depth chunk79 = 0 := by decide +kernel

end Erdos1183.CertChunks
