import DkLaw.Basic

namespace DkLaw.D.A20250030929
open DkLaw

def law : Law :=
  ⟨"A20250030929", "/eli/lta/2025/309", "LBKH",
   "Bekendtgørelse af lov om afgift af CO2e-emissioner fra kvoteomfattede sektorer (emissionsafgiftsloven)", "Emissionsafgiftsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 6, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "11 a" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 6, []⟩ (.node (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 5, []⟩ .leaf) "5" ⟨"active", 6, []⟩ (.node .leaf "6" ⟨"active", 6, []⟩ .leaf)) "6 a" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 2, stk. 5", "2", 3⟩, ⟨"§ 2, stk. 6", "2", 5⟩, ⟨"§ 4, stk. 2", "4", 4⟩, ⟨"§ 4, stk. 3", "4", 4⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 4, stk. 5", "4", 1⟩, ⟨"§ 4, stk. 5", "4", 2⟩, ⟨"§ 4, stk. 5", "4", 3⟩, ⟨"§ 5, stk. 3", "6", 0⟩, ⟨"§ 5, stk. 5", "5", 1⟩, ⟨"§ 5, stk. 6", "5", 1⟩, ⟨"§ 5, stk. 6", "5", 2⟩, ⟨"§ 5, stk. 6", "5", 3⟩, ⟨"§ 5, stk. 6", "5", 4⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 2", "4", 0⟩, ⟨"§ 6, stk. 3", "4", 0⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 2⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 6, stk. 5", "4", 0⟩, ⟨"§ 6, stk. 5", "2", 3⟩, ⟨"§ 6, stk. 6", "6", 5⟩, ⟨"§ 6 a", "6", 0⟩, ⟨"§ 6 a", "2", 0⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 8, stk. 1", "5", 1⟩, ⟨"§ 8, stk. 1", "2", 0⟩, ⟨"§ 8, stk. 1", "5", 2⟩, ⟨"§ 8, stk. 1", "5", 3⟩, ⟨"§ 8, stk. 1", "5", 4⟩, ⟨"§ 8, stk. 2", "9", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "2", 0⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 5", "10", 1⟩, ⟨"§ 11, stk. 1", "8", 0⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 2", "10", 3⟩, ⟨"§ 12, stk. 1", "2", 5⟩, ⟨"§ 12, stk. 1", "4", 1⟩, ⟨"§ 12, stk. 1", "4", 2⟩, ⟨"§ 12, stk. 1", "4", 3⟩, ⟨"§ 12, stk. 1", "7", 1⟩, ⟨"§ 12, stk. 1", "7", 2⟩, ⟨"§ 12, stk. 1", "10", 2⟩, ⟨"§ 12, stk. 1", "10", 3⟩, ⟨"§ 12, stk. 1", "10", 6⟩, ⟨"§ 12, stk. 1", "8", 0⟩, ⟨"§ 12, stk. 1", "9", 1⟩, ⟨"§ 12, stk. 1", "9", 2⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 14, stk. 2", "2", 3⟩, ⟨"§ 14, stk. 2", "2", 4⟩, ⟨"§ 14, stk. 2", "2", 5⟩, ⟨"§ 14, stk. 2", "2", 6⟩, ⟨"§ 14, stk. 2", "6", 5⟩, ⟨"§ 14, stk. 2", "6", 6⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250030929
