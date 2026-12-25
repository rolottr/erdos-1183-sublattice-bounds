module

public import Erdos1183.CertCore

/-!
# Certificate chunk 358 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010110000` of word length 9: the colour-`false` ranks are the mask `485` and the
colour-`true` ranks the mask `26`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 358: the subtree below the word `010110000`. -/
public def chunk358 : Cert :=
    (leaf (join 2 chain (join 3 chain (double 1 (double 1 chain)))) chain)

/-- **Chunk 358 passes the certificate test** at its node (word length 9, masks 485 and
26); kernel-evaluated. -/
theorem chunk358_ok : ok 9 485 26 chunk358 = true := by decide +kernel

/-- The depth of chunk 358: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk358_depth : depth chunk358 = 0 := by decide +kernel

end Erdos1183.CertChunks
