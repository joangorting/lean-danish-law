import DkLaw.Basic

namespace DkLaw.D.B20090000405
open DkLaw

def law : Law :=
  ⟨"B20090000405", "/eli/lta/2009/4", "BEKH",
   "Bekendtgørelse om mærkning af cykelstel m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node .leaf "8" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 2", "1", 2⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6, stk. 1", "1", 1⟩, ⟨"§ 6, stk. 1", "1", 4⟩, ⟨"§ 6, stk. 1", "2", 1⟩, ⟨"§ 6, stk. 1", "3", 1⟩, ⟨"§ 6, stk. 1", "3", 2⟩, ⟨"§ 6, stk. 1", "3", 3⟩, ⟨"§ 6, stk. 1", "4", 1⟩, ⟨"§ 6, stk. 1", "4", 2⟩, ⟨"§ 8, stk. 1", "1", 1⟩, ⟨"§ 8, stk. 1", "2", 1⟩, ⟨"§ 8, stk. 2", "3", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20090000405
