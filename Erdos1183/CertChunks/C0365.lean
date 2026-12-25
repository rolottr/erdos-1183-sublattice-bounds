module

public import Erdos1183.CertCore

/-!
# Certificate chunk 365 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010110001010` of word length 12: the colour-`false` ranks are the mask `2789` and the
colour-`true` ranks the mask `1306`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 365: the subtree below the word `010110001010`. -/
public def chunk365 : Cert :=
    (leaf (join 2 chain (join 3 chain (double 2 (double 2 chain)))) chain)

/-- **Chunk 365 passes the certificate test** at its node (word length 12, masks 2789 and
1306); kernel-evaluated. -/
theorem chunk365_ok : ok 12 2789 1306 chunk365 = true := by decide +kernel

/-- The depth of chunk 365: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk365_depth : depth chunk365 = 0 := by decide +kernel

end Erdos1183.CertChunks
