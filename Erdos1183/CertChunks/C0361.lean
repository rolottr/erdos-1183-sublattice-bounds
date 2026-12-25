module

public import Erdos1183.CertCore

/-!
# Certificate chunk 361 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010110001001010` of word length 15: the colour-`false` ranks are the mask `22245` and the
colour-`true` ranks the mask `10522`.  It has 2 leaves, 1 nodes and depth 1.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 361: the subtree below the word `010110001001010`. -/
public def chunk361 : Cert :=
    (node (leaf (double 5 (join 2 chain (join 3 chain (join 4 (double 2 chain) chain)))) chain)
    (leaf (double 2 (double 5 chain)) (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 3 chain (double 2 chain))))))))

/-- **Chunk 361 passes the certificate test** at its node (word length 15, masks 22245 and
10522); kernel-evaluated. -/
theorem chunk361_ok : ok 15 22245 10522 chunk361 = true := by decide +kernel

/-- The depth of chunk 361: the longest branch below the root of the chunk has 1 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk361_depth : depth chunk361 = 1 := by decide +kernel

end Erdos1183.CertChunks
