module

public import Erdos1183.CertCore

/-!
# Certificate chunk 446 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010111000` of word length 9: the colour-`false` ranks are the mask `453` and the
colour-`true` ranks the mask `58`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 446: the subtree below the word `010111000`. -/
public def chunk446 : Cert :=
    (leaf (join 2 chain (join 4 chain (double 1 chain))) (join 1 chain (join 2 chain (double 1 chain))))

/-- **Chunk 446 passes the certificate test** at its node (word length 9, masks 453 and
58); kernel-evaluated. -/
theorem chunk446_ok : ok 9 453 58 chunk446 = true := by decide +kernel

/-- The depth of chunk 446: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk446_depth : depth chunk446 = 0 := by decide +kernel

end Erdos1183.CertChunks
