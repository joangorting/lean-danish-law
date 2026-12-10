import DkLaw.Basic

namespace DkLaw.D.B20100102105
open DkLaw

def law : Law :=
  ⟨"B20100102105", "/eli/lta/2010/1021", "BEKH",
   "Bekendtgørelse om teknisk forskrift om et trafikovervågnings- og trafikinformationssystem i danske farvande og havne", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 7, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 6, []⟩ (.node .leaf "17" ⟨"active", 6, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 6, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 6", "5", 0⟩, ⟨"§ 4, stk. 6", "4", 1⟩, ⟨"§ 6, stk. 1", "4", 1⟩, ⟨"§ 6, stk. 1", "4", 2⟩, ⟨"§ 6, stk. 1", "4", 3⟩, ⟨"§ 6, stk. 1", "4", 5⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 2", "4", 1⟩, ⟨"§ 6, stk. 2", "4", 2⟩, ⟨"§ 6, stk. 2", "4", 3⟩, ⟨"§ 6, stk. 2", "4", 5⟩, ⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 11, stk. 1", "12", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 15, stk. 1", "12", 0⟩, ⟨"§ 15, stk. 2", "12", 0⟩, ⟨"§ 15, stk. 3", "12", 0⟩, ⟨"§ 16, stk. 1", "12", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "12", 1⟩, ⟨"§ 16, stk. 6", "17", 0⟩, ⟨"§ 17, stk. 1", "4", 0⟩, ⟨"§ 17, stk. 1", "5", 0⟩, ⟨"§ 17, stk. 1", "7", 0⟩, ⟨"§ 17, stk. 1", "10", 0⟩, ⟨"§ 17, stk. 1", "12", 0⟩, ⟨"§ 17, stk. 1", "14", 0⟩, ⟨"§ 17, stk. 1", "13", 0⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 17, stk. 2", "6", 0⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 4", "17", 3⟩, ⟨"§ 18, stk. 2", "4", 2⟩, ⟨"§ 18, stk. 2", "4", 3⟩, ⟨"§ 18, stk. 2", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100102105
