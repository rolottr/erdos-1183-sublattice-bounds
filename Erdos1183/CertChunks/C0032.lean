module

public import Erdos1183.CertCore

/-!
# Certificate chunk 32 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00100111010010000` of word length 17: the colour-`false` ranks are the mask `126235` and the
colour-`true` ranks the mask `4836`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 32: the subtree below the word `00100111010010000`. -/
public def chunk32 : Cert :=
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 (double 1 chain))))))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))

/-- **Chunk 32 passes the certificate test** at its node (word length 17, masks 126235 and
4836); kernel-evaluated. -/
theorem chunk32_ok : ok 17 126235 4836 chunk32 = true := by decide +kernel

/-- The depth of chunk 32: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk32_depth : depth chunk32 = 0 := by decide +kernel

end Erdos1183.CertChunks
