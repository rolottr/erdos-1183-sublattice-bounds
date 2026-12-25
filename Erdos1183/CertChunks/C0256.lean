module

public import Erdos1183.CertCore

/-!
# Certificate chunk 256 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01001001` of word length 8: the colour-`false` ranks are the mask `109` and the
colour-`true` ranks the mask `146`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 256: the subtree below the word `01001001`. -/
public def chunk256 : Cert :=
    (leaf (double 3 chain) (join 1 chain (double 3 chain)))

/-- **Chunk 256 passes the certificate test** at its node (word length 8, masks 109 and
146); kernel-evaluated. -/
theorem chunk256_ok : ok 8 109 146 chunk256 = true := by decide +kernel

/-- The depth of chunk 256: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk256_depth : depth chunk256 = 0 := by decide +kernel

end Erdos1183.CertChunks
