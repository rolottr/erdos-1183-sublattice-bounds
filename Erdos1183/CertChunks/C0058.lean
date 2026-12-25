module

public import Erdos1183.CertCore

/-!
# Certificate chunk 58 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00101001010` of word length 11: the colour-`false` ranks are the mask `1387` and the
colour-`true` ranks the mask `660`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 58: the subtree below the word `00101001010`. -/
public def chunk58 : Cert :=
    (leaf (double 5 (join 1 chain (double 2 chain))) chain)

/-- **Chunk 58 passes the certificate test** at its node (word length 11, masks 1387 and
660); kernel-evaluated. -/
theorem chunk58_ok : ok 11 1387 660 chunk58 = true := by decide +kernel

/-- The depth of chunk 58: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk58_depth : depth chunk58 = 0 := by decide +kernel

end Erdos1183.CertChunks
