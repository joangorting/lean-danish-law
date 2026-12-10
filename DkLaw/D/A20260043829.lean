import DkLaw.Basic

namespace DkLaw.D.A20260043829
open DkLaw

def law : Law :=
  ⟨"A20260043829", "/eli/lta/2026/438", "LBKH",
   "Bekendtgørelse af lov om reduktion af drivhusgasser fra transportsektoren m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"repealed", 0, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 7, []⟩ .leaf)) "3 a" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3 b" ⟨"active", 2, []⟩ .leaf) "3 c" ⟨"repealed", 0, []⟩ .leaf) "3 d" ⟨"repealed", 0, []⟩ (.node .leaf "3 e" ⟨"repealed", 0, []⟩ .leaf))) "4" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "4 a" ⟨"active", 8, []⟩ .leaf) "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "6 a" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf)) "7 a" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "7 b" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 3, []⟩ (.node .leaf "9 a" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "2", 2⟩, ⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 6", "4 a", 1⟩, ⟨"§ 3, stk. 6", "4 a", 4⟩, ⟨"§ 3 b, stk. 2", "3", 2⟩, ⟨"§ 4 a, stk. 2", "4", 0⟩, ⟨"§ 4 a, stk. 8", "4 a", 7⟩, ⟨"§ 5, stk. 1", "3", 2⟩, ⟨"§ 5, stk. 1", "3", 3⟩, ⟨"§ 5, stk. 1", "3", 4⟩, ⟨"§ 5, stk. 2", "3", 6⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6 a, stk. 2", "6 a", 1⟩, ⟨"§ 7, stk. 3", "7 b", 0⟩, ⟨"§ 8, stk. 1", "5", 1⟩, ⟨"§ 8, stk. 1", "5", 2⟩, ⟨"§ 8, stk. 1", "6", 2⟩, ⟨"§ 8, stk. 1", "7", 1⟩, ⟨"§ 10, stk. 2", "3", 0⟩, ⟨"§ 10, stk. 2", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 2, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20260043829
