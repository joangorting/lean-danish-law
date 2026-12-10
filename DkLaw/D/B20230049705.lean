import DkLaw.Basic

namespace DkLaw.D.B20230049705
open DkLaw

def law : Law :=
  ⟨"B20230049705", "/eli/lta/2023/497", "BEKH",
   "Bekendtgørelse om dækning af udgifter til efteruddannelse m.v. til nuværende og tidligere medlemmer af Folketinget", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 7, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 2, stk. 5", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230049705
