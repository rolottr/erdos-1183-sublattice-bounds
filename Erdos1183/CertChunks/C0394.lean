module

public import Erdos1183.CertCore

/-!
# Certificate chunk 394 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010110010110` of word length 12: the colour-`false` ranks are the mask `2405` and the
colour-`true` ranks the mask `1690`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 394: the subtree below the word `010110010110`. -/
public def chunk394 : Cert :=
    (leaf (join 2 chain (double 3 (double 3 chain))) (join 1 chain (double 3 (double 3 chain))))

/-- **Chunk 394 passes the certificate test** at its node (word length 12, masks 2405 and
1690); kernel-evaluated. -/
theorem chunk394_ok : ok 12 2405 1690 chunk394 = true := by decide +kernel

/-- The depth of chunk 394: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk394_depth : depth chunk394 = 0 := by decide +kernel

end Erdos1183.CertChunks
