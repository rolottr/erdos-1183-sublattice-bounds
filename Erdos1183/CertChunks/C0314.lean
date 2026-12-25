module

public import Erdos1183.CertCore

/-!
# Certificate chunk 314 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01001101111` of word length 11: the colour-`false` ranks are the mask `77` and the
colour-`true` ranks the mask `1970`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 314: the subtree below the word `01001101111`. -/
public def chunk314 : Cert :=
    (leaf chain (join 1 chain (join 3 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))

/-- **Chunk 314 passes the certificate test** at its node (word length 11, masks 77 and
1970); kernel-evaluated. -/
theorem chunk314_ok : ok 11 77 1970 chunk314 = true := by decide +kernel

/-- The depth of chunk 314: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk314_depth : depth chunk314 = 0 := by decide +kernel

end Erdos1183.CertChunks
