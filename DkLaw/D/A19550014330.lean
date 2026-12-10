import DkLaw.Basic

namespace DkLaw.D.A19550014330
open DkLaw

def law : Law :=
  ⟨"A19550014330", "/eli/lta/1955/143", "LOVH",
   "Lov om gennemførelse af overenskomst om retsstillingen for NATO-styrker og af protokol om NATOs militære hovedkvarterer", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "2", 0⟩, ⟨"§ 5", "5", 1⟩, ⟨"§ 5", "5", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5", "§ 5, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19550014330
