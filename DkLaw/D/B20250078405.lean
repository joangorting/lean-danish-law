import DkLaw.Basic

namespace DkLaw.D.B20250078405
open DkLaw

def law : Law :=
  ⟨"B20250078405", "/eli/lta/2025/784", "BEKH",
   "Bekendtgørelse om uddannelsessøgendes ret til kontanthjælp efter lov om aktiv socialpolitik i særlige tilfælde", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "90", 0⟩, ⟨"§ 2, stk. 1", "16", 0⟩, ⟨"§ 2, stk. 1", "20", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 90", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 16", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 20", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250078405
