import DkLaw.Basic

namespace DkLaw.D.B20260021005
open DkLaw

def law : Law :=
  ⟨"B20260021005", "/eli/lta/2026/210", "BEKH",
   "Bekendtgørelse om § 8-arbejdsmiljøkursus for sikkerhedsudvalg og sikkerhedsgrupper i fiskeskibe", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 2", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 7, stk. 2", "§ 8", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260021005
