module

public import Erdos1183.CertCore

/-!
# Certificate chunk 520 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01100111010010001111` of word length 20: the colour-`false` ranks are the mask `60697` and the
colour-`true` ranks the mask `987878`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 520: the subtree below the word `01100111010010001111`. -/
public def chunk520 : Cert :=
    (leaf (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 chain))))))) (join 1 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (double 1 (double 1 chain))))))))))

/-- **Chunk 520 passes the certificate test** at its node (word length 20, masks 60697 and
987878); kernel-evaluated. -/
theorem chunk520_ok : ok 20 60697 987878 chunk520 = true := by decide +kernel

/-- The depth of chunk 520: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk520_depth : depth chunk520 = 0 := by decide +kernel

end Erdos1183.CertChunks
