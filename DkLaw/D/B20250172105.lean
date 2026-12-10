import DkLaw.Basic

namespace DkLaw.D.B20250172105
open DkLaw

def law : Law :=
  ⟨"B20250172105", "/eli/lta/2025/1721", "BEKH",
   "Bekendtgørelse om pulje til grøn omstilling af tung vejtransport 2026", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 10, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 6, []⟩ (.node (.node .leaf "7" ⟨"active", 7, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 9, stk. 4", "7", 1⟩, ⟨"§ 9, stk. 4", "2", 0⟩, ⟨"§ 12, stk. 4", "12", 7⟩, ⟨"§ 12, stk. 5", "7", 1⟩, ⟨"§ 12, stk. 5", "2", 0⟩, ⟨"§ 12, stk. 10", "13", 0⟩, ⟨"§ 12, stk. 10", "15", 0⟩, ⟨"§ 13", "11", 1⟩, ⟨"§ 13", "12", 10⟩, ⟨"§ 13", "11", 0⟩, ⟨"§ 13", "12", 5⟩, ⟨"§ 14", "13", 0⟩, ⟨"§ 14", "12", 6⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250172105
