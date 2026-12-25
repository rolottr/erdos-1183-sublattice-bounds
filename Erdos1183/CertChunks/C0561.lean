module

public import Erdos1183.CertCore

/-!
# Certificate chunk 561 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0110110` of word length 7: the colour-`false` ranks are the mask `73` and the
colour-`true` ranks the mask `54`.  It has 3 leaves, 2 nodes and depth 2.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 561: the subtree below the word `0110110`. -/
public def chunk561 : Cert :=
    (node (node (leaf (join 6 (double 3 chain) (double 1 chain)) chain)
    (leaf (join 6 (double 3 chain) chain) (join 1 chain (double 3 chain))))
    (leaf (double 3 chain) (join 1 chain (double 3 chain))))

/-- **Chunk 561 passes the certificate test** at its node (word length 7, masks 73 and
54); kernel-evaluated. -/
theorem chunk561_ok : ok 7 73 54 chunk561 = true := by decide +kernel

/-- The depth of chunk 561: the longest branch below the root of the chunk has 2 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk561_depth : depth chunk561 = 2 := by decide +kernel

end Erdos1183.CertChunks
