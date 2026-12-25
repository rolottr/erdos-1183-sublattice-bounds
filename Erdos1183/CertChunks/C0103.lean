module

public import Erdos1183.CertCore

/-!
# Certificate chunk 103 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`0010110100010` of word length 13: the colour-`false` ranks are the mask `5963` and the
colour-`true` ranks the mask `2228`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 103: the subtree below the word `0010110100010`. -/
public def chunk103 : Cert :=
    (leaf (double 3 (double 3 (double 3 chain))) chain)

/-- **Chunk 103 passes the certificate test** at its node (word length 13, masks 5963 and
2228); kernel-evaluated. -/
theorem chunk103_ok : ok 13 5963 2228 chunk103 = true := by decide +kernel

/-- The depth of chunk 103: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk103_depth : depth chunk103 = 0 := by decide +kernel

end Erdos1183.CertChunks
