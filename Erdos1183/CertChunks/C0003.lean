module

public import Erdos1183.CertCore

/-!
# Certificate chunk 3 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00100010` of word length 8: the colour-`false` ranks are the mask `187` and the
colour-`true` ranks the mask `68`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 3: the subtree below the word `00100010`. -/
public def chunk3 : Cert :=
    (leaf (join 1 chain (double 2 (double 2 chain))) chain)

/-- **Chunk 3 passes the certificate test** at its node (word length 8, masks 187 and
68); kernel-evaluated. -/
theorem chunk3_ok : ok 8 187 68 chunk3 = true := by decide +kernel

/-- The depth of chunk 3: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk3_depth : depth chunk3 = 0 := by decide +kernel

end Erdos1183.CertChunks
