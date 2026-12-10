import DkLaw.Basic

namespace DkLaw.D.B20250089805
open DkLaw

def law : Law :=
  ⟨"B20250089805", "/eli/lta/2025/898", "BEKH",
   "Bekendtgørelse om kriminalforsorgens tilsyn med prøveløsladte, betinget dømte m.v. (tilsynsbekendtgørelsen)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 8, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 6, stk. 1", "10", 0⟩, ⟨"§ 6, stk. 1", "13", 0⟩, ⟨"§ 8, stk. 5", "8", 3⟩, ⟨"§ 8, stk. 5", "8", 4⟩, ⟨"§ 8, stk. 5", "8", 6⟩, ⟨"§ 8, stk. 6", "8", 5⟩, ⟨"§ 8, stk. 8", "15", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11", "9", 0⟩, ⟨"§ 15, stk. 1", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250089805
