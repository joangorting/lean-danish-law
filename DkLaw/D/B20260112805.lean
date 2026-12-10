import DkLaw.Basic

namespace DkLaw.D.B20260112805
open DkLaw

def law : Law :=
  ⟨"B20260112805", "/eli/lta/2026/1128", "BEKH",
   "Bekendtgørelse om indberetning og offentliggørelse af oplysninger om indenlandske politisk eksponerede personer", "PEP-bekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "3", 0⟩, ⟨"§ 1", "16", 0⟩, ⟨"§ 2, stk. 1", "2", 2⟩, ⟨"§ 2, stk. 2", "3", 0⟩, ⟨"§ 2, stk. 2", "16", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 18, stk. 1", "3", 0⟩, ⟨"§ 18, stk. 1", "16", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19", "3", 0⟩, ⟨"§ 19", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260112805
