module

public import Erdos1183.CertCore

/-!
# Certificate chunk 11 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00100110000` of word length 11: the colour-`false` ranks are the mask `1947` and the
colour-`true` ranks the mask `100`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 11: the subtree below the word `00100110000`. -/
public def chunk11 : Cert :=
    (leaf (join 7 (double 3 chain) (double 1 (double 1 chain))) chain)

/-- **Chunk 11 passes the certificate test** at its node (word length 11, masks 1947 and
100); kernel-evaluated. -/
theorem chunk11_ok : ok 11 1947 100 chunk11 = true := by decide +kernel

/-- The depth of chunk 11: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk11_depth : depth chunk11 = 0 := by decide +kernel

end Erdos1183.CertChunks
