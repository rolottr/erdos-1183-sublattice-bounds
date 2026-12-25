module

public import Erdos1183.CertCore

/-!
# Certificate chunk 118 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00101101111` of word length 11: the colour-`false` ranks are the mask `75` and the
colour-`true` ranks the mask `1972`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 118: the subtree below the word `00101101111`. -/
public def chunk118 : Cert :=
    (leaf chain (join 2 chain (join 2 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))

/-- **Chunk 118 passes the certificate test** at its node (word length 11, masks 75 and
1972); kernel-evaluated. -/
theorem chunk118_ok : ok 11 75 1972 chunk118 = true := by decide +kernel

/-- The depth of chunk 118: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk118_depth : depth chunk118 = 0 := by decide +kernel

end Erdos1183.CertChunks
