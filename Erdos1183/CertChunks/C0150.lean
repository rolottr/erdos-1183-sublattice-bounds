module

public import Erdos1183.CertCore

/-!
# Certificate chunk 150 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0011000101101111` of word length 16: the colour-`false` ranks are the mask `2419` and the
colour-`true` ranks the mask `63116`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 150: the subtree below the word `0011000101101111`. -/
public def chunk150 : Cert :=
    (leaf (join 1 chain (join 3 chain (join 2 (double 1 chain) chain))) (join 2 chain (join 1 chain (join 4 chain (join 2 chain (join 1 chain (join 2 chain (double 1 (double 1 chain)))))))))

/-- **Chunk 150 passes the certificate test** at its node (word length 16, masks 2419 and
63116); kernel-evaluated. -/
theorem chunk150_ok : ok 16 2419 63116 chunk150 = true := by decide +kernel

/-- The depth of chunk 150: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk150_depth : depth chunk150 = 0 := by decide +kernel

end Erdos1183.CertChunks
