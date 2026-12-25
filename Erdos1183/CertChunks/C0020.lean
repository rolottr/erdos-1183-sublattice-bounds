module

public import Erdos1183.CertCore

/-!
# Certificate chunk 20 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`001001101111` of word length 12: the colour-`false` ranks are the mask `155` and the
colour-`true` ranks the mask `3940`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 20: the subtree below the word `001001101111`. -/
public def chunk20 : Cert :=
    (leaf (double 3 chain) (join 2 chain (join 3 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))

/-- **Chunk 20 passes the certificate test** at its node (word length 12, masks 155 and
3940); kernel-evaluated. -/
theorem chunk20_ok : ok 12 155 3940 chunk20 = true := by decide +kernel

/-- The depth of chunk 20: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk20_depth : depth chunk20 = 0 := by decide +kernel

end Erdos1183.CertChunks
