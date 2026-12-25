module

public import Erdos1183.CertCore

/-!
# Certificate chunk 131 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00110001001010` of word length 14: the colour-`false` ranks are the mask `11123` and the
colour-`true` ranks the mask `5260`.  It has 2 leaves, 1 nodes and depth 1.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 131: the subtree below the word `00110001001010`. -/
public def chunk131 : Cert :=
    (node (leaf (double 5 (join 1 chain (join 3 chain (join 4 (double 2 chain) chain)))) chain)
    (leaf (double 4 (double 4 chain)) (join 2 chain (join 1 chain (join 4 chain (join 3 chain (double 2 chain)))))))

/-- **Chunk 131 passes the certificate test** at its node (word length 14, masks 11123 and
5260); kernel-evaluated. -/
theorem chunk131_ok : ok 14 11123 5260 chunk131 = true := by decide +kernel

/-- The depth of chunk 131: the longest branch below the root of the chunk has 1 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk131_depth : depth chunk131 = 1 := by decide +kernel

end Erdos1183.CertChunks
