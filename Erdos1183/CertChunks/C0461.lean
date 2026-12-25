module

public import Erdos1183.CertCore

/-!
# Certificate chunk 461 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0110001001011101` of word length 16: the colour-`false` ranks are the mask `17849` and the
colour-`true` ranks the mask `47686`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 461: the subtree below the word `0110001001011101`. -/
public def chunk461 : Cert :=
    (leaf (join 3 chain (join 1 chain (join 6 (double 3 chain) chain))) (join 1 chain (join 1 chain (join 4 chain (join 3 chain (double 2 (double 2 chain)))))))

/-- **Chunk 461 passes the certificate test** at its node (word length 16, masks 17849 and
47686); kernel-evaluated. -/
theorem chunk461_ok : ok 16 17849 47686 chunk461 = true := by decide +kernel

/-- The depth of chunk 461: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk461_depth : depth chunk461 = 0 := by decide +kernel

end Erdos1183.CertChunks
