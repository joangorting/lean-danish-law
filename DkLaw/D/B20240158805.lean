import DkLaw.Basic

namespace DkLaw.D.B20240158805
open DkLaw

def law : Law :=
  ⟨"B20240158805", "/eli/lta/2024/1588", "BEKH",
   "Bekendtgørelse om beskyttelse af vilde dyr og planter ved kontrol af handelen hermed (Washingtonkonventionen/CITES)", "CITES-bekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 8, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 7", "4", 1⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 9, stk. 1", "2", 0⟩, ⟨"§ 10, stk. 6", "10", 6⟩, ⟨"§ 12, stk. 1", "4", 0⟩, ⟨"§ 12, stk. 1", "5", 0⟩, ⟨"§ 12, stk. 1", "3", 4⟩, ⟨"§ 12, stk. 1", "3", 5⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240158805
