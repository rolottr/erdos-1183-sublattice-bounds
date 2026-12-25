module

public import Erdos1183.CertCore

/-!
# Certificate chunk 295 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010011000101101111` of word length 18: the colour-`false` ranks are the mask `9677` and the
colour-`true` ranks the mask `252466`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 295: the subtree below the word `010011000101101111`. -/
public def chunk295 : Cert :=
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) chain)))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))))

/-- **Chunk 295 passes the certificate test** at its node (word length 18, masks 9677 and
252466); kernel-evaluated. -/
theorem chunk295_ok : ok 18 9677 252466 chunk295 = true := by decide +kernel

/-- The depth of chunk 295: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk295_depth : depth chunk295 = 0 := by decide +kernel

end Erdos1183.CertChunks
