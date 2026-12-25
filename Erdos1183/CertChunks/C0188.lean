module

public import Erdos1183.CertCore

/-!
# Certificate chunk 188 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00110100110` of word length 11: the colour-`false` ranks are the mask `1235` and the
colour-`true` ranks the mask `812`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 188: the subtree below the word `00110100110`. -/
public def chunk188 : Cert :=
    (leaf (join 1 chain (double 3 (double 3 chain))) chain)

/-- **Chunk 188 passes the certificate test** at its node (word length 11, masks 1235 and
812); kernel-evaluated. -/
theorem chunk188_ok : ok 11 1235 812 chunk188 = true := by decide +kernel

/-- The depth of chunk 188: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk188_depth : depth chunk188 = 0 := by decide +kernel

end Erdos1183.CertChunks
