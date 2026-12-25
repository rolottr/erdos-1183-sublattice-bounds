module

public import Erdos1183.CertCore

/-!
# Certificate chunk 38 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00100111010010001111` of word length 20: the colour-`false` ranks are the mask `60699` and the
colour-`true` ranks the mask `987876`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 38: the subtree below the word `00100111010010001111`. -/
public def chunk38 : Cert :=
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 chain)))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (double 1 (double 1 chain)))))))))

/-- **Chunk 38 passes the certificate test** at its node (word length 20, masks 60699 and
987876); kernel-evaluated. -/
theorem chunk38_ok : ok 20 60699 987876 chunk38 = true := by decide +kernel

/-- The depth of chunk 38: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk38_depth : depth chunk38 = 0 := by decide +kernel

end Erdos1183.CertChunks
