import DkLaw.Basic

namespace DkLaw.D.A20240012329
open DkLaw

def law : Law :=
  ⟨"A20240012329", "/eli/lta/2024/123", "LBKH",
   "Bekendtgørelse af lov om havstrategi", "Havstrategiloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 4, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 5, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 1, []⟩ (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5", "6", 0⟩, ⟨"§ 5", "7", 0⟩, ⟨"§ 5", "8", 0⟩, ⟨"§ 5", "9", 0⟩, ⟨"§ 5", "10", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 12, stk. 1", "12", 3⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 1", "12", 3⟩, ⟨"§ 13, stk. 2", "12", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 14, stk. 2", "12", 0⟩, ⟨"§ 14, stk. 2", "13", 0⟩, ⟨"§ 14, stk. 3", "4", 1⟩, ⟨"§ 15, stk. 2", "19", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 18", "12", 0⟩, ⟨"§ 18", "13", 0⟩, ⟨"§ 19", "12", 0⟩, ⟨"§ 19", "13", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 23", "10", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240012329
