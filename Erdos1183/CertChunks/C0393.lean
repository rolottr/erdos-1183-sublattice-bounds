module

public import Erdos1183.CertCore

/-!
# Certificate chunk 393 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01011001010111` of word length 14: the colour-`false` ranks are the mask `1381` and the
colour-`true` ranks the mask `15002`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 393: the subtree below the word `01011001010111`. -/
public def chunk393 : Cert :=
    (leaf (join 2 chain (join 3 chain (join 1 chain (double 2 chain)))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (double 2 (double 2 chain)))))))

/-- **Chunk 393 passes the certificate test** at its node (word length 14, masks 1381 and
15002); kernel-evaluated. -/
theorem chunk393_ok : ok 14 1381 15002 chunk393 = true := by decide +kernel

/-- The depth of chunk 393: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk393_depth : depth chunk393 = 0 := by decide +kernel

end Erdos1183.CertChunks
