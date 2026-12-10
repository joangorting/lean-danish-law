import DkLaw.Basic

namespace DkLaw.D.B20220129505
open DkLaw

def law : Law :=
  ⟨"B20220129505", "/eli/lta/2022/1295", "BEKH",
   "Bekendtgørelse om forretningsorden for Epidemikommissionen", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "8", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 1", "4", 2⟩, ⟨"§ 3, stk. 1", "4", 3⟩, ⟨"§ 3, stk. 1", "4", 4⟩, ⟨"§ 3, stk. 2", "1", 0⟩, ⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 3, stk. 2", "4", 2⟩, ⟨"§ 3, stk. 2", "4", 3⟩, ⟨"§ 3, stk. 2", "4", 4⟩, ⟨"§ 4, stk. 4", "8", 0⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 2", "1", 3⟩, ⟨"§ 5, stk. 3", "1", 3⟩, ⟨"§ 6, stk. 2", "6", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220129505
