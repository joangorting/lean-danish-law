import DkLaw.Basic

namespace DkLaw.D.B20100170205
open DkLaw

def law : Law :=
  ⟨"B20100170205", "/eli/lta/2010/1702", "BEKH",
   "Bekendtgørelse om statutter for Den danske UNESCO-nationalkommission", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 4", "3", 1⟩, ⟨"§ 6, stk. 5", "1", 0⟩, ⟨"§ 6, stk. 5", "2", 0⟩, ⟨"§ 10, stk. 4", "4", 3⟩, ⟨"§ 10, stk. 4", "3", 1⟩, ⟨"§ 10, stk. 5", "7", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100170205
