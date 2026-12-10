import DkLaw.Basic

namespace DkLaw.D.B20080099005
open DkLaw

def law : Law :=
  ⟨"B20080099005", "/eli/lta/2008/990", "BEKH",
   "Bekendtgørelse for Færøerne om information til forbrugere om priser m.v. i pengeinstitutter", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 1", "5", 0⟩, ⟨"§ 2, stk. 1", "8", 0⟩, ⟨"§ 2, stk. 1", "9", 0⟩, ⟨"§ 2, stk. 2", "9", 2⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 2", "6", 0⟩, ⟨"§ 5, stk. 2", "7", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 8, stk. 1", "5", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 10, stk. 1", "3", 0⟩, ⟨"§ 10, stk. 1", "4", 0⟩, ⟨"§ 10, stk. 1", "3", 1⟩, ⟨"§ 10, stk. 1", "5", 0⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 12, stk. 1", "2", 0⟩, ⟨"§ 12, stk. 1", "5", 0⟩, ⟨"§ 12, stk. 1", "8", 0⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 1", "11", 1⟩, ⟨"§ 13, stk. 1", "12", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20080099005
