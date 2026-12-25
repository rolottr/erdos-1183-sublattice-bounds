module

public import Erdos1183.CertCore

/-!
# Certificate chunk 159 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001100101110000` of word length 15: the colour-`false` ranks are the mask `30899` and the
colour-`true` ranks the mask `1868`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 159: the subtree below the word `001100101110000`. -/
public def chunk159 : Cert :=
    (leaf (join 1 chain (join 3 chain (join 1 chain (join 2 chain (join 4 chain (double 1 (double 1 chain))))))) (join 2 chain (join 1 chain (join 3 chain (join 2 chain (double 1 chain))))))

/-- **Chunk 159 passes the certificate test** at its node (word length 15, masks 30899 and
1868); kernel-evaluated. -/
theorem chunk159_ok : ok 15 30899 1868 chunk159 = true := by decide +kernel

/-- The depth of chunk 159: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk159_depth : depth chunk159 = 0 := by decide +kernel

end Erdos1183.CertChunks
