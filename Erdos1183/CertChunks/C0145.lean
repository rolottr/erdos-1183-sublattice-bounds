module

public import Erdos1183.CertCore

/-!
# Certificate chunk 145 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0011000101101110000` of word length 19: the colour-`false` ranks are the mask `493939` and the
colour-`true` ranks the mask `30348`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 145: the subtree below the word `0011000101101110000`. -/
public def chunk145 : Cert :=
    (leaf (join 1 chain (join 3 chain (join 2 (double 1 chain) (join 2 chain (join 3 chain (join 4 chain (double 1 (double 1 chain)))))))) (join 2 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 chain))))))))

/-- **Chunk 145 passes the certificate test** at its node (word length 19, masks 493939 and
30348); kernel-evaluated. -/
theorem chunk145_ok : ok 19 493939 30348 chunk145 = true := by decide +kernel

/-- The depth of chunk 145: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk145_depth : depth chunk145 = 0 := by decide +kernel

end Erdos1183.CertChunks
