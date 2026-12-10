import DkLaw.Basic

namespace DkLaw.D.B20250103005
open DkLaw

def law : Law :=
  ⟨"B20250103005", "/eli/lta/2025/1030", "BEKH",
   "Bekendtgørelse om krav om etablering af målrettede efterafgrøder i planperioden 2025/2026", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 4, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 1", "5", 0⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 5, stk. 1", "3", 2⟩, ⟨"§ 7", "3", 0⟩, ⟨"§ 8", "3", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 1", "3", 1⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 1", "8", 0⟩, ⟨"§ 12", "9", 0⟩, ⟨"§ 13, stk. 2", "9", 0⟩, ⟨"§ 13, stk. 2", "10", 0⟩, ⟨"§ 15, stk. 1", "3", 1⟩, ⟨"§ 15, stk. 1", "3", 2⟩, ⟨"§ 15, stk. 1", "5", 3⟩, ⟨"§ 15, stk. 3", "5", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250103005
