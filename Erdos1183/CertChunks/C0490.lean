module

public import Erdos1183.CertCore

/-!
# Certificate chunk 490 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0110010110` of word length 10: the colour-`false` ranks are the mask `601` and the
colour-`true` ranks the mask `422`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 490: the subtree below the word `0110010110`. -/
public def chunk490 : Cert :=
    (leaf (double 3 (double 3 chain)) chain)

/-- **Chunk 490 passes the certificate test** at its node (word length 10, masks 601 and
422); kernel-evaluated. -/
theorem chunk490_ok : ok 10 601 422 chunk490 = true := by decide +kernel

/-- The depth of chunk 490: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk490_depth : depth chunk490 = 0 := by decide +kernel

end Erdos1183.CertChunks
