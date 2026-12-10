import DkLaw.Basic

namespace DkLaw.D.B20200211205
open DkLaw

def law : Law :=
  ⟨"B20200211205", "/eli/lta/2020/2112", "BEKH",
   "Bekendtgørelse om ansøgnings- og tilsagnsprocedurer vedrørende støtte til bygningsfornyelse m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 8, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 4", "3", 0⟩, ⟨"§ 4, stk. 5", "3", 0⟩, ⟨"§ 4, stk. 5", "4", 1⟩, ⟨"§ 4, stk. 5", "4", 2⟩, ⟨"§ 4, stk. 6", "8", 0⟩, ⟨"§ 4, stk. 6", "9", 0⟩, ⟨"§ 4, stk. 7", "4", 6⟩, ⟨"§ 6", "38 a", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 1", "8", 4⟩, ⟨"§ 10, stk. 3", "11", 0⟩, ⟨"§ 11, stk. 1", "10", 4⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 6", "§ 38 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200211205
