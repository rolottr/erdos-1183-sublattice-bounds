module

public import Erdos1183.CertCore

/-!
# Certificate chunk 174 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00110100010` of word length 11: the colour-`false` ranks are the mask `1491` and the
colour-`true` ranks the mask `556`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 174: the subtree below the word `00110100010`. -/
public def chunk174 : Cert :=
    (leaf (join 1 chain (join 3 chain (double 2 (double 2 chain)))) chain)

/-- **Chunk 174 passes the certificate test** at its node (word length 11, masks 1491 and
556); kernel-evaluated. -/
theorem chunk174_ok : ok 11 1491 556 chunk174 = true := by decide +kernel

/-- The depth of chunk 174: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk174_depth : depth chunk174 = 0 := by decide +kernel

end Erdos1183.CertChunks
