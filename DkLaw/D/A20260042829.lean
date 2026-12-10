import DkLaw.Basic

namespace DkLaw.D.A20260042829
open DkLaw

def law : Law :=
  ⟨"A20260042829", "/eli/lta/2026/428", "LBKH",
   "Bekendtgørelse af lov om fjernkøling", "Fjernkølingsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "1 a" ⟨"active", 1, []⟩ .leaf) "1 b" ⟨"active", 3, []⟩ (.node (.node .leaf "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "4 a" ⟨"active", 1, []⟩ .leaf))) "4 b" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "6 a" ⟨"active", 3, []⟩ (.node (.node .leaf "6 b" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf)) "8" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "8 a" ⟨"active", 2, []⟩ .leaf) "8 b" ⟨"active", 2, []⟩ .leaf) "8 c" ⟨"active", 2, []⟩ (.node (.node .leaf "8 d" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1 b, stk. 2", "1 b", 1⟩, ⟨"§ 1 b, stk. 3", "1 b", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 4 b, stk. 2", "4 b", 1⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 6 b, stk. 5", "6 b", 1⟩, ⟨"§ 8 b, stk. 2", "8 b", 1⟩, ⟨"§ 8 c, stk. 2", "8 c", 1⟩, ⟨"§ 8 d, stk. 2", "8 d", 1⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 9, stk. 1", "6 b", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20260042829
