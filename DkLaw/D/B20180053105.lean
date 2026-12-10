import DkLaw.Basic

namespace DkLaw.D.B20180053105
open DkLaw

def law : Law :=
  ⟨"B20180053105", "/eli/lta/2018/531", "BEKH",
   "Bekendtgørelse om visse former for kombineret godstransport", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 5", "7", 1⟩, ⟨"§ 9, stk. 1", "7", 1⟩, ⟨"§ 9, stk. 1", "7", 2⟩, ⟨"§ 9, stk. 1", "7", 3⟩, ⟨"§ 9, stk. 1", "7", 5⟩, ⟨"§ 9, stk. 1", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180053105
