import DkLaw.Basic

namespace DkLaw.D.A20250113429
open DkLaw

def law : Law :=
  ⟨"A20250113429", "/eli/lta/2025/1134", "LBKH",
   "Bekendtgørelse af lov om sikring af kulturværdier i Danmark og om supplerende bestemmelser til forordning om indførsel og import af kulturgenstande", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "12 a" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "13" ⟨"active", 8, []⟩ .leaf) "13 a" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "14 a" ⟨"active", 2, []⟩ .leaf))) "15" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 6, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 4", "5", 0⟩, ⟨"§ 2, stk. 5", "2", 1⟩, ⟨"§ 2, stk. 6", "2", 5⟩, ⟨"§ 4", "2", 4⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 1", "2", 1⟩, ⟨"§ 7, stk. 1", "2", 2⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 12 a, stk. 1", "14 a", 1⟩, ⟨"§ 12 a, stk. 2", "14 a", 1⟩, ⟨"§ 12 a, stk. 2", "13 a", 0⟩, ⟨"§ 13, stk. 1", "3", 1⟩, ⟨"§ 13, stk. 1", "4", 0⟩, ⟨"§ 13, stk. 6", "13", 3⟩, ⟨"§ 13, stk. 6", "13", 4⟩, ⟨"§ 13, stk. 6", "13", 5⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250113429
