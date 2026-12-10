import DkLaw.Basic

namespace DkLaw.D.B20250101105
open DkLaw

def law : Law :=
  ⟨"B20250101105", "/eli/lta/2025/1011", "BEKH",
   "Bekendtgørelse om forretningsorden for Politiklagerådet", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 8, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7, stk. 4", "8", 0⟩, ⟨"§ 9, stk. 5", "9", 1⟩, ⟨"§ 9, stk. 5", "9", 2⟩, ⟨"§ 9, stk. 5", "9", 3⟩, ⟨"§ 9, stk. 7", "9", 2⟩, ⟨"§ 9, stk. 7", "9", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250101105
