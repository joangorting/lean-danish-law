import DkLaw.Basic

namespace DkLaw.D.A19950035630
open DkLaw

def law : Law :=
  ⟨"A19950035630", "/eli/lta/1995/356", "LOVH",
   "Lov om undersøgelse af den færøske banksag", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 5", "1", 2⟩, ⟨"§ 1, stk. 5", "1", 3⟩, ⟨"§ 1, stk. 5", "1", 4⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 4, stk. 3", "1", 3⟩, ⟨"§ 4, stk. 3", "3", 2⟩, ⟨"§ 5, stk. 1", "1", 2⟩, ⟨"§ 5, stk. 1", "1", 3⟩, ⟨"§ 5, stk. 1", "1", 4⟩, ⟨"§ 6, stk. 1", "5", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19950035630
