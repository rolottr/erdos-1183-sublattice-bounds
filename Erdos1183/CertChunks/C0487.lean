module

public import Erdos1183.CertCore

/-!
# Certificate chunk 487 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0110010001111` of word length 13: the colour-`false` ranks are the mask `473` and the
colour-`true` ranks the mask `7718`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 487: the subtree below the word `0110010001111`. -/
public def chunk487 : Cert :=
    (leaf (join 3 chain (join 1 chain (join 2 chain (double 1 chain)))) (join 1 chain (join 1 chain (join 3 chain (join 4 chain (double 1 (double 1 chain)))))))

/-- **Chunk 487 passes the certificate test** at its node (word length 13, masks 473 and
7718); kernel-evaluated. -/
theorem chunk487_ok : ok 13 473 7718 chunk487 = true := by decide +kernel

/-- The depth of chunk 487: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk487_depth : depth chunk487 = 0 := by decide +kernel

end Erdos1183.CertChunks
