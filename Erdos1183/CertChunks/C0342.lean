module

public import Erdos1183.CertCore

/-!
# Certificate chunk 342 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0100111011010001111` of word length 19: the colour-`false` ranks are the mask `29837` and the
colour-`true` ranks the mask `494450`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 342: the subtree below the word `0100111011010001111`. -/
public def chunk342 : Cert :=
    (leaf (join 2 chain (join 1 chain (join 4 chain (join 3 chain (join 2 chain (double 1 chain)))))) (join 1 chain (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (double 1 (double 1 chain))))))))

/-- **Chunk 342 passes the certificate test** at its node (word length 19, masks 29837 and
494450); kernel-evaluated. -/
theorem chunk342_ok : ok 19 29837 494450 chunk342 = true := by decide +kernel

/-- The depth of chunk 342: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk342_depth : depth chunk342 = 0 := by decide +kernel

end Erdos1183.CertChunks
