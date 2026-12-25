module

public import Erdos1183.CertCore

/-!
# Certificate chunk 329 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0100111010010001111` of word length 19: the colour-`false` ranks are the mask `30349` and the
colour-`true` ranks the mask `493938`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 329: the subtree below the word `0100111010010001111`. -/
public def chunk329 : Cert :=
    (leaf (join 2 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 chain))))))) (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (double 1 (double 1 chain)))))))))

/-- **Chunk 329 passes the certificate test** at its node (word length 19, masks 30349 and
493938); kernel-evaluated. -/
theorem chunk329_ok : ok 19 30349 493938 chunk329 = true := by decide +kernel

/-- The depth of chunk 329: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk329_depth : depth chunk329 = 0 := by decide +kernel

end Erdos1183.CertChunks
