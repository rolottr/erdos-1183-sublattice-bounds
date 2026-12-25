module

public import Erdos1183.CertCore

/-!
# Certificate chunk 385 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`010110010001110011` of word length 18: the colour-`false` ranks are the mask `51045` and the
colour-`true` ranks the mask `211098`.  It has 3 leaves, 2 nodes and depth 2.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 385: the subtree below the word `010110010001110011`. -/
public def chunk385 : Cert :=
    (node
    (leaf (join 2 chain (double 4 (double 4 (double 4 chain)))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) chain)))))))
    (node
    (leaf (join 2 chain (join 7 (double 3 chain) (double 5 chain))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (double 5 (join 4 chain (double 1 chain))))))))
    (leaf (join 2 chain (join 3 chain (join 1 chain (join 2 chain (join 2 (double 1 chain) chain))))) (join 1 chain (join 2 chain (join 1 chain (join 3 chain (join 4 chain (join 2 (double 1 chain) (join 3 chain (double 1 (double 1 chain))))))))))))

/-- **Chunk 385 passes the certificate test** at its node (word length 18, masks 51045 and
211098); kernel-evaluated. -/
theorem chunk385_ok : ok 18 51045 211098 chunk385 = true := by decide +kernel

/-- The depth of chunk 385: the longest branch below the root of the chunk has 2 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk385_depth : depth chunk385 = 2 := by decide +kernel

end Erdos1183.CertChunks
