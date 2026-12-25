module

public import Erdos1183.CertCore

/-!
# Certificate chunk 417 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010110100010` of word length 12: the colour-`false` ranks are the mask `2981` and the
colour-`true` ranks the mask `1114`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 417: the subtree below the word `010110100010`. -/
public def chunk417 : Cert :=
    (leaf (join 2 chain (join 3 chain (double 2 (double 2 chain)))) chain)

/-- **Chunk 417 passes the certificate test** at its node (word length 12, masks 2981 and
1114); kernel-evaluated. -/
theorem chunk417_ok : ok 12 2981 1114 chunk417 = true := by decide +kernel

/-- The depth of chunk 417: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk417_depth : depth chunk417 = 0 := by decide +kernel

end Erdos1183.CertChunks
