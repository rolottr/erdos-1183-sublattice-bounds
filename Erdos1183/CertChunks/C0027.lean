module

public import Erdos1183.CertCore

/-!
# Certificate chunk 27 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0010011100010011` of word length 16: the colour-`false` ranks are the mask `14107` and the
colour-`true` ranks the mask `51428`.  It has 3 leaves, 2 nodes and depth 2.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 27: the subtree below the word `0010011100010011`. -/
public def chunk27 : Cert :=
    (node
    (leaf (double 4 (double 4 (double 4 chain))) (join 2 chain (join 3 chain (join 2 (double 1 chain) chain))))
    (node
    (leaf (join 1 chain (join 2 chain (double 5 (join 1 chain (double 4 chain))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 1 chain)))))))
    (leaf (join 1 chain (join 2 chain (join 1 chain (join 4 chain (join 2 (double 1 chain) chain))))) (join 2 chain (join 3 chain (join 2 (double 1 chain) (join 4 chain (join 3 chain (double 1 (double 1 chain))))))))))

/-- **Chunk 27 passes the certificate test** at its node (word length 16, masks 14107 and
51428); kernel-evaluated. -/
theorem chunk27_ok : ok 16 14107 51428 chunk27 = true := by decide +kernel

/-- The depth of chunk 27: the longest branch below the root of the chunk has 2 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk27_depth : depth chunk27 = 2 := by decide +kernel

end Erdos1183.CertChunks
