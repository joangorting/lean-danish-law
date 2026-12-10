import DkLaw.Basic

namespace DkLaw.D.B19920083505
open DkLaw

def law : Law :=
  ⟨"B19920083505", "/eli/lta/1992/835", "BEKH",
   "Bekendtgørelse om arvelige sygdomme hos tamkvæg", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "3", 1⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 7, stk. 1", "7", 2⟩, ⟨"§ 7, stk. 1", "7", 3⟩, ⟨"§ 7, stk. 2", "6", 0⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 11", "5", 3⟩, ⟨"§ 11", "6", 0⟩, ⟨"§ 12", "4", 0⟩, ⟨"§ 12", "7", 0⟩, ⟨"§ 12", "8", 2⟩, ⟨"§ 12", "5", 3⟩, ⟨"§ 12", "9", 0⟩, ⟨"§ 12", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19920083505
