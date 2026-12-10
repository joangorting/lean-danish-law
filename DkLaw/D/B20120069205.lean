import DkLaw.Basic

namespace DkLaw.D.B20120069205
open DkLaw

def law : Law :=
  ⟨"B20120069205", "/eli/lta/2012/692", "BEKH",
   "Bekendtgørelse om tilskud til at fremme udbredelsen af elproduktionsanlæg med vedvarende energikilder", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "2", 2⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 3", "3", 1⟩, ⟨"§ 6", "1", 0⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 10, stk. 4", "9", 1⟩, ⟨"§ 10, stk. 4", "9", 2⟩, ⟨"§ 10, stk. 4", "9", 3⟩, ⟨"§ 10, stk. 5", "10", 1⟩, ⟨"§ 10, stk. 5", "10", 2⟩, ⟨"§ 10, stk. 5", "10", 4⟩, ⟨"§ 11", "3", 3⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 2", "7", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20120069205
