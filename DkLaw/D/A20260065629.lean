import DkLaw.Basic

namespace DkLaw.D.A20260065629
open DkLaw

def law : Law :=
  ⟨"A20260065629", "/eli/lta/2026/656", "LBKH",
   "Bekendtgørelse af lov om Den Sociale Investeringsfond", "DSI-loven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "10 a" ⟨"active", 4, []⟩ (.node (.node .leaf "11" ⟨"active", 2, []⟩ .leaf) "12" ⟨"active", 1, []⟩ .leaf)) "12 a" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 4, []⟩ (.node (.node .leaf "15 a" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"repealed", 0, []⟩ .leaf) "9" ⟨"active", 6, []⟩ (.node .leaf "9 a" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 1, stk. 5", "1", 2⟩, ⟨"§ 2, stk. 2", "1", 4⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "1", 2⟩, ⟨"§ 4", "1", 2⟩, ⟨"§ 4", "1", 4⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 7, stk. 4", "1", 3⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17, stk. 3", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20260065629
