module

public import Erdos1183.CertCore

/-!
# Certificate chunk 457 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`011000100101110000` of word length 18: the colour-`false` ranks are the mask `247225` and the
colour-`true` ranks the mask `14918`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 457: the subtree below the word `011000100101110000`. -/
public def chunk457 : Cert :=
    (leaf (join 3 chain (join 1 chain (join 6 (double 3 chain) (join 4 chain (double 1 (double 1 chain)))))) (join 1 chain (join 1 chain (join 4 chain (join 3 chain (join 2 chain (double 1 chain)))))))

/-- **Chunk 457 passes the certificate test** at its node (word length 18, masks 247225 and
14918); kernel-evaluated. -/
theorem chunk457_ok : ok 18 247225 14918 chunk457 = true := by decide +kernel

/-- The depth of chunk 457: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk457_depth : depth chunk457 = 0 := by decide +kernel

end Erdos1183.CertChunks
