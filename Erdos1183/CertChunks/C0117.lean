module

public import Erdos1183.CertCore

/-!
# Certificate chunk 117 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001011011101` of word length 12: the colour-`false` ranks are the mask `1099` and the
colour-`true` ranks the mask `2996`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 117: the subtree below the word `001011011101`. -/
public def chunk117 : Cert :=
    (leaf chain (join 2 chain (join 2 chain (join 1 chain (double 2 (double 2 chain))))))

/-- **Chunk 117 passes the certificate test** at its node (word length 12, masks 1099 and
2996); kernel-evaluated. -/
theorem chunk117_ok : ok 12 1099 2996 chunk117 = true := by decide +kernel

/-- The depth of chunk 117: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk117_depth : depth chunk117 = 0 := by decide +kernel

end Erdos1183.CertChunks
