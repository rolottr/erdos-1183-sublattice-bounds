module

public import Erdos1183.CertCore

/-!
# Certificate chunk 409 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0101100111010010001111` of word length 22: the colour-`false` ranks are the mask `242789` and the
colour-`true` ranks the mask `3951514`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 409: the subtree below the word `0101100111010010001111`. -/
public def chunk409 : Cert :=
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 chain)))))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (double 1 (double 1 chain)))))))))))

/-- **Chunk 409 passes the certificate test** at its node (word length 22, masks 242789 and
3951514); kernel-evaluated. -/
theorem chunk409_ok : ok 22 242789 3951514 chunk409 = true := by decide +kernel

/-- The depth of chunk 409: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk409_depth : depth chunk409 = 0 := by decide +kernel

end Erdos1183.CertChunks
