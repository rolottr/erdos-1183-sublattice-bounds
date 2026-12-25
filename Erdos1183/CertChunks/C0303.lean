module

public import Erdos1183.CertCore

/-!
# Certificate chunk 303 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01001101110000` of word length 14: the colour-`false` ranks are the mask `15437` and the
colour-`true` ranks the mask `946`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 303: the subtree below the word `01001101110000`. -/
public def chunk303 : Cert :=
    (leaf (join 2 chain (join 1 chain (join 3 chain (join 4 chain (double 1 (double 1 chain)))))) (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 1 chain))))))

/-- **Chunk 303 passes the certificate test** at its node (word length 14, masks 15437 and
946); kernel-evaluated. -/
theorem chunk303_ok : ok 14 15437 946 chunk303 = true := by decide +kernel

/-- The depth of chunk 303: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk303_depth : depth chunk303 = 0 := by decide +kernel

end Erdos1183.CertChunks
