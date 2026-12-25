module

public import Erdos1183.CertCore

/-!
# Certificate chunk 410 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010110011101001001` of word length 18: the colour-`false` ranks are the mask `111717` and the
colour-`true` ranks the mask `150426`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 410: the subtree below the word `010110011101001001`. -/
public def chunk410 : Cert :=
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (double 3 chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 1 chain (double 3 (double 3 chain))))))))

/-- **Chunk 410 passes the certificate test** at its node (word length 18, masks 111717 and
150426); kernel-evaluated. -/
theorem chunk410_ok : ok 18 111717 150426 chunk410 = true := by decide +kernel

/-- The depth of chunk 410: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk410_depth : depth chunk410 = 0 := by decide +kernel

end Erdos1183.CertChunks
