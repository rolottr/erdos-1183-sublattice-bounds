module

public import Erdos1183.CertCore

/-!
# Certificate chunk 60 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0010100101110000` of word length 16: the colour-`false` ranks are the mask `61803` and the
colour-`true` ranks the mask `3732`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 60: the subtree below the word `0010100101110000`. -/
public def chunk60 : Cert :=
    (leaf (join 1 chain (join 4 (double 2 chain) (join 1 chain (join 2 chain (join 4 chain (double 1 (double 1 chain))))))) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (double 1 chain))))))

/-- **Chunk 60 passes the certificate test** at its node (word length 16, masks 61803 and
3732); kernel-evaluated. -/
theorem chunk60_ok : ok 16 61803 3732 chunk60 = true := by decide +kernel

/-- The depth of chunk 60: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk60_depth : depth chunk60 = 0 := by decide +kernel

end Erdos1183.CertChunks
