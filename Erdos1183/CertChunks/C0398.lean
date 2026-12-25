module

public import Erdos1183.CertCore

/-!
# Certificate chunk 398 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0101100101111` of word length 13: the colour-`false` ranks are the mask `357` and the
colour-`true` ranks the mask `7834`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 398: the subtree below the word `0101100101111`. -/
public def chunk398 : Cert :=
    (leaf chain (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 1 (double 1 chain))))))))

/-- **Chunk 398 passes the certificate test** at its node (word length 13, masks 357 and
7834); kernel-evaluated. -/
theorem chunk398_ok : ok 13 357 7834 chunk398 = true := by decide +kernel

/-- The depth of chunk 398: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk398_depth : depth chunk398 = 0 := by decide +kernel

end Erdos1183.CertChunks
