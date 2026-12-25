module

public import Erdos1183.CertCore

/-!
# Certificate chunk 275 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0100110001001010` of word length 16: the colour-`false` ranks are the mask `44493` and the
colour-`true` ranks the mask `21042`.  It has 2 leaves, 1 nodes and depth 1.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 275: the subtree below the word `0100110001001010`. -/
public def chunk275 : Cert :=
    (node
    (leaf (join 2 chain (double 5 (join 1 chain (join 3 chain (join 4 (double 2 chain) chain))))) chain)
    (leaf (join 2 chain (double 4 (double 4 chain))) (join 1 chain (join 3 chain (join 1 chain (join 4 chain (join 3 chain (double 2 chain))))))))

/-- **Chunk 275 passes the certificate test** at its node (word length 16, masks 44493 and
21042); kernel-evaluated. -/
theorem chunk275_ok : ok 16 44493 21042 chunk275 = true := by decide +kernel

/-- The depth of chunk 275: the longest branch below the root of the chunk has 1 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk275_depth : depth chunk275 = 1 := by decide +kernel

end Erdos1183.CertChunks
