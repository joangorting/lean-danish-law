import DkLaw.Basic

namespace DkLaw.D.B20260111805
open DkLaw

def law : Law :=
  ⟨"B20260111805", "/eli/lta/2026/1118", "BEKH",
   "Bekendtgørelse om kommunal sygepleje", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 6, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 4, stk. 2", "138", 2⟩, ⟨"§ 4, stk. 3", "118 d", 1⟩, ⟨"§ 4, stk. 5", "3", 0⟩, ⟨"§ 4, stk. 5", "4", 1⟩, ⟨"§ 4, stk. 5", "4", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 2", "§ 138", "missing_para"⟩, ⟨"§ 4, stk. 3", "§ 118 d", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260111805
