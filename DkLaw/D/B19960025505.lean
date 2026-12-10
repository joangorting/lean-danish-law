import DkLaw.Basic

namespace DkLaw.D.B19960025505
open DkLaw

def law : Law :=
  ⟨"B19960025505", "/eli/lta/1996/255", "BEKH",
   "Bekendtgørelse om beredskabspligt", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "1", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 2", "56", 0⟩, ⟨"§ 8", "2", 0⟩, ⟨"§ 12", "4", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 13, stk. 1", "1", 0⟩, ⟨"§ 13, stk. 1", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 7, stk. 2", "§ 56", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19960025505
