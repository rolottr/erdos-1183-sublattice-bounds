module

public import Erdos1183.CertCore

/-!
# Certificate chunk 33 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001001110100100010` of word length 18: the colour-`false` ranks are the mask `191771` and the
colour-`true` ranks the mask `70372`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 33: the subtree below the word `001001110100100010`. -/
public def chunk33 : Cert :=
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (double 2 (double 2 chain)))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))

/-- **Chunk 33 passes the certificate test** at its node (word length 18, masks 191771 and
70372); kernel-evaluated. -/
theorem chunk33_ok : ok 18 191771 70372 chunk33 = true := by decide +kernel

/-- The depth of chunk 33: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk33_depth : depth chunk33 = 0 := by decide +kernel

end Erdos1183.CertChunks
