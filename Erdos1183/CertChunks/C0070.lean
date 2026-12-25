module

public import Erdos1183.CertCore

/-!
# Certificate chunk 70 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00101001111` of word length 11: the colour-`false` ranks are the mask `107` and the
colour-`true` ranks the mask `1940`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 70: the subtree below the word `00101001111`. -/
public def chunk70 : Cert :=
    (leaf (join 1 chain (join 4 (double 2 chain) chain)) (join 2 chain (join 2 chain (join 3 chain (double 1 (double 1 chain))))))

/-- **Chunk 70 passes the certificate test** at its node (word length 11, masks 107 and
1940); kernel-evaluated. -/
theorem chunk70_ok : ok 11 107 1940 chunk70 = true := by decide +kernel

/-- The depth of chunk 70: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk70_depth : depth chunk70 = 0 := by decide +kernel

end Erdos1183.CertChunks
