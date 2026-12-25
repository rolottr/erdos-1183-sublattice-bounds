module

public import Erdos1183.CertCore

/-!
# Certificate chunk 473 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`011000101101111` of word length 15: the colour-`false` ranks are the mask `1209` and the
colour-`true` ranks the mask `31558`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 473: the subtree below the word `011000101101111`. -/
public def chunk473 : Cert :=
    (leaf (join 3 chain (join 2 (double 1 chain) chain)) (join 1 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))

/-- **Chunk 473 passes the certificate test** at its node (word length 15, masks 1209 and
31558); kernel-evaluated. -/
theorem chunk473_ok : ok 15 1209 31558 chunk473 = true := by decide +kernel

/-- The depth of chunk 473: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk473_depth : depth chunk473 = 0 := by decide +kernel

end Erdos1183.CertChunks
