module

public import Erdos1183.CertCore

/-!
# Certificate chunk 405 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010110011101001000110` of word length 21: the colour-`false` ranks are the mask `1291365` and the
colour-`true` ranks the mask `805786`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 405: the subtree below the word `010110011101001000110`. -/
public def chunk405 : Cert :=
    (leaf (double 5 (double 5 (double 5 chain))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) chain))))))

/-- **Chunk 405 passes the certificate test** at its node (word length 21, masks 1291365 and
805786); kernel-evaluated. -/
theorem chunk405_ok : ok 21 1291365 805786 chunk405 = true := by decide +kernel

/-- The depth of chunk 405: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk405_depth : depth chunk405 = 0 := by decide +kernel

end Erdos1183.CertChunks
