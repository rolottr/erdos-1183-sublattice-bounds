module

public import Erdos1183.CertCore

/-!
# Certificate chunk 472 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0110001011011101` of word length 16: the colour-`false` ranks are the mask `17593` and the
colour-`true` ranks the mask `47942`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 472: the subtree below the word `0110001011011101`. -/
public def chunk472 : Cert :=
    (leaf (join 3 chain (join 2 (double 1 chain) chain)) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 2 (double 2 chain))))))))

/-- **Chunk 472 passes the certificate test** at its node (word length 16, masks 17593 and
47942); kernel-evaluated. -/
theorem chunk472_ok : ok 16 17593 47942 chunk472 = true := by decide +kernel

/-- The depth of chunk 472: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk472_depth : depth chunk472 = 0 := by decide +kernel

end Erdos1183.CertChunks
