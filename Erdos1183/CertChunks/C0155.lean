module

public import Erdos1183.CertCore

/-!
# Certificate chunk 155 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00110001111` of word length 11: the colour-`false` ranks are the mask `115` and the
colour-`true` ranks the mask `1932`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 155: the subtree below the word `00110001111`. -/
public def chunk155 : Cert :=
    (leaf (join 1 chain (join 3 chain (double 1 chain))) (join 2 chain (join 1 chain (join 4 chain (double 1 (double 1 chain))))))

/-- **Chunk 155 passes the certificate test** at its node (word length 11, masks 115 and
1932); kernel-evaluated. -/
theorem chunk155_ok : ok 11 115 1932 chunk155 = true := by decide +kernel

/-- The depth of chunk 155: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk155_depth : depth chunk155 = 0 := by decide +kernel

end Erdos1183.CertChunks
