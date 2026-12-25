module

public import Erdos1183.CertCore

/-!
# Certificate chunk 387 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010110010001111` of word length 15: the colour-`false` ranks are the mask `1893` and the
colour-`true` ranks the mask `30874`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 387: the subtree below the word `010110010001111`. -/
public def chunk387 : Cert :=
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 1 chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 4 chain (double 1 (double 1 chain))))))))

/-- **Chunk 387 passes the certificate test** at its node (word length 15, masks 1893 and
30874); kernel-evaluated. -/
theorem chunk387_ok : ok 15 1893 30874 chunk387 = true := by decide +kernel

/-- The depth of chunk 387: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk387_depth : depth chunk387 = 0 := by decide +kernel

end Erdos1183.CertChunks
