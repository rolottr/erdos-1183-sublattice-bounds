module

public import Erdos1183.CertCore

/-!
# Certificate chunk 129 of the prefix tree at `611 / 500`

GENERATED FILE - do not edit by hand.  Generated from the exact prefix-tree search.

The subtree of the prefix tree (words starting with the letter `false`) below the word
`00110001000` of word length 11: the colour-`false` ranks are the mask `1907` and the
colour-`true` ranks the mask `140`.  It has 1 leaves, 0 nodes and depth 0.  The
theorem is the certificate test of this chunk at its node, evaluated by the kernel.
-/

@[expose] public section

namespace Erdos1183.CertChunks

open Recipe Cert

/-- Chunk 129: the subtree below the word `00110001000`. -/
public def chunk129 : Cert :=
    (leaf (double 1 (double 4 chain)) chain)

/-- **Chunk 129 passes the certificate test** at its node (word length 11, masks 1907 and
140); kernel-evaluated. -/
theorem chunk129_ok : ok 11 1907 140 chunk129 = true := by decide +kernel

/-- The depth of chunk 129: the longest branch below the root of the chunk has 0 inner node(s);
kernel-evaluated, a linear computation inside this chunk. -/
theorem chunk129_depth : depth chunk129 = 0 := by decide +kernel

end Erdos1183.CertChunks
