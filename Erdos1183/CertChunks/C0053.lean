module

public import Erdos1183.CertCore

/-!
# Certificate chunk 53 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00100111011011` of word length 14: the colour-`false` ranks are the mask `2331` and the
colour-`true` ranks the mask `14052`.  It has 2 leaves, 1 nodes and depth 1.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 53: the subtree below the word `00100111011011`. -/
public def chunk53 : Cert :=
    (node
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (double 3 chain))))) (join 2 chain (join 3 chain (double 1 (join 1 chain (double 3 chain))))))
    (leaf chain (join 2 chain (join 3 chain (double 1 (join 1 chain (join 6 (double 3 chain) chain)))))))

/-- **Chunk 53 passes the certificate test** at its node (word length 14, masks 2331 and
14052); kernel-evaluated. -/
theorem chunk53_ok : ok 14 2331 14052 chunk53 = true := by decide +kernel

/-- The depth of chunk 53: the longest branch below the root of the chunk has 1 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk53_depth : depth chunk53 = 1 := by decide +kernel

end Erdos1183.CertChunks
