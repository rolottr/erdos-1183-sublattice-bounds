module

public import Erdos1183.CertCore

/-!
# Certificate chunk 436 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0101101110001010` of word length 16: the colour-`false` ranks are the mask `44581` and the
colour-`true` ranks the mask `20954`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 436: the subtree below the word `0101101110001010`. -/
public def chunk436 : Cert :=
    (leaf (join 2 chain (join 3 chain (join 4 chain (double 2 (double 2 chain))))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))))

/-- **Chunk 436 passes the certificate test** at its node (word length 16, masks 44581 and
20954); kernel-evaluated. -/
theorem chunk436_ok : ok 16 44581 20954 chunk436 = true := by decide +kernel

/-- The depth of chunk 436: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk436_depth : depth chunk436 = 0 := by decide +kernel

end Erdos1183.CertChunks
