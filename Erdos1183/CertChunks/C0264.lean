module

public import Erdos1183.CertCore

/-!
# Certificate chunk 264 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01001011100010111` of word length 17: the colour-`false` ranks are the mask `11821` and the
colour-`true` ranks the mask `119250`.  It has 2 leaves, 1 nodes and depth 1.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 264: the subtree below the word `01001011100010111`. -/
public def chunk264 : Cert :=
    (node
    (leaf (join 2 chain (join 1 chain (join 2 chain (double 4 (double 4 chain))))) (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 chain))))))))
    (leaf (join 2 chain (join 1 chain (join 2 chain (join 4 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 3 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 (double 1 chain))))))))))

/-- **Chunk 264 passes the certificate test** at its node (word length 17, masks 11821 and
119250); kernel-evaluated. -/
theorem chunk264_ok : ok 17 11821 119250 chunk264 = true := by decide +kernel

/-- The depth of chunk 264: the longest branch below the root of the chunk has 1 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk264_depth : depth chunk264 = 1 := by decide +kernel

end Erdos1183.CertChunks
