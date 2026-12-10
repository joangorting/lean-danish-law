import DkLaw.Basic

namespace DkLaw.D.B20240157805
open DkLaw

def law : Law :=
  ⟨"B20240157805", "/eli/lta/2024/1578", "BEKH",
   "Bekendtgørelse om opgørelse af solvenskapitalkravet ved anvendelse af standardformlen for gruppe 1-forsikringsselskaber m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 4, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "4", 0⟩, ⟨"§ 1, stk. 2", "11", 0⟩, ⟨"§ 1, stk. 2", "15", 0⟩, ⟨"§ 1, stk. 2", "16", 0⟩, ⟨"§ 1, stk. 3", "12", 0⟩, ⟨"§ 1, stk. 3", "15", 0⟩, ⟨"§ 1, stk. 3", "16", 0⟩, ⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 1", "10", 0⟩, ⟨"§ 5, stk. 2", "6", 0⟩, ⟨"§ 5, stk. 2", "8", 0⟩, ⟨"§ 12", "4", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 13, stk. 1", "3", 0⟩, ⟨"§ 13, stk. 1", "10", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240157805
