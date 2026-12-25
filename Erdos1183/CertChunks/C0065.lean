module

public import Erdos1183.CertCore

/-!
# Certificate chunk 65 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0010100101111` of word length 13: the colour-`false` ranks are the mask `363` and the
colour-`true` ranks the mask `7828`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 65: the subtree below the word `0010100101111`. -/
public def chunk65 : Cert :=
    (leaf (join 1 chain (join 4 (double 2 chain) chain)) (join 2 chain (join 2 chain (join 3 chain (join 2 chain (double 1 (double 1 chain)))))))

/-- **Chunk 65 passes the certificate test** at its node (word length 13, masks 363 and
7828); kernel-evaluated. -/
theorem chunk65_ok : ok 13 363 7828 chunk65 = true := by decide +kernel

/-- The depth of chunk 65: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk65_depth : depth chunk65 = 0 := by decide +kernel

end Erdos1183.CertChunks
