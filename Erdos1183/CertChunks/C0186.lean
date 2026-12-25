module

public import Erdos1183.CertCore

/-!
# Certificate chunk 186 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001101001001` of word length 12: the colour-`false` ranks are the mask `1747` and the
colour-`true` ranks the mask `2348`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 186: the subtree below the word `001101001001`. -/
public def chunk186 : Cert :=
    (leaf (join 1 chain (double 3 chain)) (join 2 chain (double 3 (double 3 chain))))

/-- **Chunk 186 passes the certificate test** at its node (word length 12, masks 1747 and
2348); kernel-evaluated. -/
theorem chunk186_ok : ok 12 1747 2348 chunk186 = true := by decide +kernel

/-- The depth of chunk 186: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk186_depth : depth chunk186 = 0 := by decide +kernel

end Erdos1183.CertChunks
