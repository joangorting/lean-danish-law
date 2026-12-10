import DkLaw.Basic

namespace DkLaw.D.B20260021705
open DkLaw

def law : Law :=
  ⟨"B20260021705", "/eli/lta/2026/217", "BEKH",
   "Bekendtgørelse om støtte til gartneriers CO2-afgifter", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "2", 0⟩, ⟨"§ 5, stk. 2", "2", 0⟩, ⟨"§ 5, stk. 3", "2", 0⟩, ⟨"§ 8, stk. 1", "1", 0⟩, ⟨"§ 8, stk. 2", "5", 3⟩, ⟨"§ 8, stk. 2", "3", 3⟩, ⟨"§ 8, stk. 3", "1", 1⟩, ⟨"§ 8, stk. 3", "3", 0⟩, ⟨"§ 8, stk. 3", "5", 0⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9, stk. 4", "6", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260021705
