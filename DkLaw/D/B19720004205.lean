import DkLaw.Basic

namespace DkLaw.D.B19720004205
open DkLaw

def law : Law :=
  ⟨"B19720004205", "/eli/lta/1972/42", "BEKH",
   "Bekendtgørelse om landbrugsejendommes notering som familieejendomme", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ (.node .leaf "7" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 7, stk. 4", "4", 0⟩, ⟨"§ 7, stk. 4", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19720004205
