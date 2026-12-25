module

public import Erdos1183.CertCore

/-!
# Certificate chunk 567 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`011011100010111` of word length 15: the colour-`false` ranks are the mask `2953` and the
colour-`true` ranks the mask `29814`.  It has 2 leaves, 1 nodes and depth 1.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 567: the subtree below the word `011011100010111`. -/
public def chunk567 : Cert :=
    (node
    (leaf (join 3 chain (double 4 (double 4 chain))) (join 1 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 chain))))))))
    (leaf (join 3 chain (join 4 chain (join 2 (double 1 chain) chain))) (join 1 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) (join 4 chain (join 2 chain (double 1 (double 1 chain))))))))))

/-- **Chunk 567 passes the certificate test** at its node (word length 15, masks 2953 and
29814); kernel-evaluated. -/
theorem chunk567_ok : ok 15 2953 29814 chunk567 = true := by decide +kernel

/-- The depth of chunk 567: the longest branch below the root of the chunk has 1 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk567_depth : depth chunk567 = 1 := by decide +kernel

end Erdos1183.CertChunks
