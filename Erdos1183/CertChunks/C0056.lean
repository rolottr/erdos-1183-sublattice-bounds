module

public import Erdos1183.CertCore

/-!
# Certificate chunk 56 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00101000` of word length 8: the colour-`false` ranks are the mask `235` and the
colour-`true` ranks the mask `20`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 56: the subtree below the word `00101000`. -/
public def chunk56 : Cert :=
    (leaf (join 1 chain (double 2 (double 2 chain))) chain)

/-- **Chunk 56 passes the certificate test** at its node (word length 8, masks 235 and
20); kernel-evaluated. -/
theorem chunk56_ok : ok 8 235 20 chunk56 = true := by decide +kernel

/-- The depth of chunk 56: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk56_depth : depth chunk56 = 0 := by decide +kernel

end Erdos1183.CertChunks
