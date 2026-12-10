import DkLaw.Basic

namespace DkLaw.D.B20260053005
open DkLaw

def law : Law :=
  ⟨"B20260053005", "/eli/lta/2026/530", "BEKH",
   "Bekendtgørelse om supplerende bestemmelser for tilsagn efter Landdistriktsprogrammet ved overførsel til CAP-planen", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 7, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "1", 0⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 6", "2", 2⟩, ⟨"§ 2, stk. 6", "2", 3⟩, ⟨"§ 2, stk. 6", "2", 4⟩, ⟨"§ 2, stk. 6", "2", 5⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "2", 1⟩, ⟨"§ 4, stk. 1", "2", 2⟩, ⟨"§ 4, stk. 1", "2", 3⟩, ⟨"§ 4, stk. 1", "2", 4⟩, ⟨"§ 4, stk. 1", "2", 5⟩, ⟨"§ 4, stk. 1", "2", 6⟩, ⟨"§ 4, stk. 1", "2", 7⟩, ⟨"§ 4, stk. 2", "1", 0⟩, ⟨"§ 4, stk. 2", "3", 1⟩, ⟨"§ 5", "2", 0⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 6", "1", 0⟩, ⟨"§ 6", "19", 2⟩, ⟨"§ 6", "14", 1⟩, ⟨"§ 6", "23", 0⟩, ⟨"§ 6", "24", 0⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 3", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 6", "§ 19", "missing_para"⟩, ⟨"§ 6", "§ 14", "missing_para"⟩, ⟨"§ 6", "§ 23", "missing_para"⟩, ⟨"§ 6", "§ 24", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260053005
