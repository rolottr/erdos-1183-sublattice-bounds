module

public import Erdos1183.CertCore

/-!
# Certificate chunk 181 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0011010001111` of word length 13: the colour-`false` ranks are the mask `467` and the
colour-`true` ranks the mask `7724`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 181: the subtree below the word `0011010001111`. -/
public def chunk181 : Cert :=
    (leaf (join 1 chain (join 3 chain (join 2 chain (double 1 chain)))) (join 2 chain (join 1 chain (join 2 chain (join 4 chain (double 1 (double 1 chain)))))))

/-- **Chunk 181 passes the certificate test** at its node (word length 13, masks 467 and
7724); kernel-evaluated. -/
theorem chunk181_ok : ok 13 467 7724 chunk181 = true := by decide +kernel

/-- The depth of chunk 181: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk181_depth : depth chunk181 = 0 := by decide +kernel

end Erdos1183.CertChunks
