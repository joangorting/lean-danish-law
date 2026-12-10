import DkLaw.Basic

namespace DkLaw.D.B20260083605
open DkLaw

def law : Law :=
  ⟨"B20260083605", "/eli/lta/2026/836", "BEKH",
   "Bekendtgørelse om gratis vaccination mod influenza og covid-19 til visse persongrupper", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "4", 0⟩, ⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 4", "1", 2⟩, ⟨"§ 5", "1", 1⟩, ⟨"§ 5", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260083605
