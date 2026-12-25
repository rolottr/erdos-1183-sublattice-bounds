module

public import Erdos1183.CertCore

/-!
# Certificate chunk 439 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`01011011100010111` of word length 17: the colour-`false` ranks are the mask `11813` and the
colour-`true` ranks the mask `119258`.  It has 2 leaves, 1 nodes and depth 1.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 439: the subtree below the word `01011011100010111`. -/
public def chunk439 : Cert :=
    (node
    (leaf (join 2 chain (join 3 chain (double 4 (double 4 chain)))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 chain)))))))))
    (leaf (join 2 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) chain)))) (join 1 chain (join 2 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 (double 1 chain)))))))))))

/-- **Chunk 439 passes the certificate test** at its node (word length 17, masks 11813 and
119258); kernel-evaluated. -/
theorem chunk439_ok : ok 17 11813 119258 chunk439 = true := by decide +kernel

/-- The depth of chunk 439: the longest branch below the root of the chunk has 1 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk439_depth : depth chunk439 = 1 := by decide +kernel

end Erdos1183.CertChunks
