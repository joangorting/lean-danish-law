import DkLaw.Basic

namespace DkLaw.D.B20220032505
open DkLaw

def law : Law :=
  ⟨"B20220032505", "/eli/lta/2022/325", "BEKH",
   "Bekendtgørelse om den femte jordbaserede FM-radiokanal", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 9, []⟩ .leaf)) "3" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 9, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 2⟩, ⟨"§ 5, stk. 1", "4", 3⟩, ⟨"§ 5, stk. 1", "4", 4⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 2⟩, ⟨"§ 7, stk. 7", "7", 5⟩, ⟨"§ 8, stk. 1", "9", 0⟩, ⟨"§ 8, stk. 2", "11", 0⟩, ⟨"§ 9, stk. 1", "8", 1⟩, ⟨"§ 11, stk. 1", "8", 1⟩, ⟨"§ 11, stk. 3", "10", 0⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220032505
