module

public import Erdos1183.CertCore

/-!
# Certificate chunk 380 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010110010001110010110` of word length 21: the colour-`false` ranks are the mask `1230693` and the
colour-`true` ranks the mask `866458`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 380: the subtree below the word `010110010001110010110`. -/
public def chunk380 : Cert :=
    (leaf (double 5 (double 5 (double 5 chain))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) chain)))))))

/-- **Chunk 380 passes the certificate test** at its node (word length 21, masks 1230693 and
866458); kernel-evaluated. -/
theorem chunk380_ok : ok 21 1230693 866458 chunk380 = true := by decide +kernel

/-- The depth of chunk 380: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk380_depth : depth chunk380 = 0 := by decide +kernel

end Erdos1183.CertChunks
