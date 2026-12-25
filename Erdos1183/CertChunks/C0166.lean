module

public import Erdos1183.CertCore

/-!
# Certificate chunk 166 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0011001011101` of word length 13: the colour-`false` ranks are the mask `2227` and the
colour-`true` ranks the mask `5964`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 166: the subtree below the word `0011001011101`. -/
public def chunk166 : Cert :=
    (leaf chain (join 2 chain (join 1 chain (join 3 chain (double 2 (double 2 chain))))))

/-- **Chunk 166 passes the certificate test** at its node (word length 13, masks 2227 and
5964); kernel-evaluated. -/
theorem chunk166_ok : ok 13 2227 5964 chunk166 = true := by decide +kernel

/-- The depth of chunk 166: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk166_depth : depth chunk166 = 0 := by decide +kernel

end Erdos1183.CertChunks
