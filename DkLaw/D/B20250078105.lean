import DkLaw.Basic

namespace DkLaw.D.B20250078105
open DkLaw

def law : Law :=
  ⟨"B20250078105", "/eli/lta/2025/781", "BEKH",
   "Bekendtgørelse om kapitalpensioner m.v.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 1⟩, ⟨"§ 3, stk. 4", "16", 0⟩, ⟨"§ 3, stk. 4", "20", 0⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 4", "§ 16", "missing_para"⟩, ⟨"§ 3, stk. 4", "§ 20", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250078105
