import DkLaw.Basic

namespace DkLaw.D.B20240152805
open DkLaw

def law : Law :=
  ⟨"B20240152805", "/eli/lta/2024/1528", "BEKH",
   "Bekendtgørelse om opgørelse af risikovægtede poster for gruppe 1-forsikringsselskaber", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 5", "9", 0⟩, ⟨"§ 5", "11", 0⟩, ⟨"§ 13", "11", 3⟩, ⟨"§ 14, stk. 1", "3", 1⟩, ⟨"§ 14, stk. 1", "6", 1⟩, ⟨"§ 14, stk. 1", "9", 1⟩, ⟨"§ 14, stk. 1", "11", 1⟩, ⟨"§ 15, stk. 1", "3", 1⟩, ⟨"§ 15, stk. 1", "4", 0⟩, ⟨"§ 15, stk. 1", "5", 0⟩, ⟨"§ 15, stk. 1", "6", 1⟩, ⟨"§ 15, stk. 1", "7", 1⟩, ⟨"§ 15, stk. 1", "8", 0⟩, ⟨"§ 15, stk. 1", "9", 1⟩, ⟨"§ 15, stk. 1", "10", 0⟩, ⟨"§ 15, stk. 1", "11", 1⟩, ⟨"§ 15, stk. 1", "12", 0⟩, ⟨"§ 15, stk. 1", "13", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240152805
