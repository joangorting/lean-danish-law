import DkLaw.Basic

namespace DkLaw.D.B20260048305
open DkLaw

def law : Law :=
  ⟨"B20260048305", "/eli/lta/2026/483", "BEKH",
   "Bekendtgørelse om indretning m.v. af transportabelt trykbærende udstyr", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 8, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 6, stk. 6", "6", 2⟩, ⟨"§ 6, stk. 6", "6", 3⟩, ⟨"§ 6, stk. 6", "6", 4⟩, ⟨"§ 6, stk. 6", "6", 5⟩, ⟨"§ 6, stk. 7", "6", 2⟩, ⟨"§ 6, stk. 7", "6", 3⟩, ⟨"§ 6, stk. 7", "6", 4⟩, ⟨"§ 6, stk. 7", "6", 5⟩, ⟨"§ 6, stk. 8", "6", 2⟩, ⟨"§ 6, stk. 8", "6", 3⟩, ⟨"§ 6, stk. 8", "6", 4⟩, ⟨"§ 6, stk. 8", "6", 5⟩, ⟨"§ 9", "10", 0⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 1", "7", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260048305
