import DkLaw.Basic

namespace DkLaw.D.B20240072105
open DkLaw

def law : Law :=
  ⟨"B20240072105", "/eli/lta/2024/721", "BEKH",
   "Bekendtgørelse om indberetning af Legionellaprøver og -foranstaltninger", "Legionellabekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 6, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 2, stk. 5", "2", 4⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 8, stk. 1", "2", 0⟩, ⟨"§ 8, stk. 1", "3", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 2", "30", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 8, stk. 2", "§ 30", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240072105
