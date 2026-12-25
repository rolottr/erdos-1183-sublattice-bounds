module

public import Erdos1183.CertCore

/-!
# Certificate chunk 384 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0101100100011100101111` of word length 22: the colour-`false` ranks are the mask `182117` and the
colour-`true` ranks the mask `4012186`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 384: the subtree below the word `0101100100011100101111`. -/
public def chunk384 : Cert :=
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (join 2 chain (double 1 (double 1 chain)))))))))))

/-- **Chunk 384 passes the certificate test** at its node (word length 22, masks 182117 and
4012186); kernel-evaluated. -/
theorem chunk384_ok : ok 22 182117 4012186 chunk384 = true := by decide +kernel

/-- The depth of chunk 384: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk384_depth : depth chunk384 = 0 := by decide +kernel

end Erdos1183.CertChunks
