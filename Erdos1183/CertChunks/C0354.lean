module

public import Erdos1183.CertCore

/-!
# Certificate chunk 354 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0101001011101` of word length 13: the colour-`false` ranks are the mask `2229` and the
colour-`true` ranks the mask `5962`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 354: the subtree below the word `0101001011101`. -/
public def chunk354 : Cert :=
    (leaf (join 4 (double 2 chain) chain) (join 1 chain (join 2 chain (join 3 chain (double 2 (double 2 chain))))))

/-- **Chunk 354 passes the certificate test** at its node (word length 13, masks 2229 and
5962); kernel-evaluated. -/
theorem chunk354_ok : ok 13 2229 5962 chunk354 = true := by decide +kernel

/-- The depth of chunk 354: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk354_depth : depth chunk354 = 0 := by decide +kernel

end Erdos1183.CertChunks
