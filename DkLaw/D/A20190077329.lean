import DkLaw.Basic

namespace DkLaw.D.A20190077329
open DkLaw

def law : Law :=
  ⟨"A20190077329", "/eli/lta/2019/773", "LBKH",
   "Bekendtgørelse af lov om børns forsørgelse", "Børnebidragsloven",
   (.node (.node (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 4, []⟩ (.node .leaf "15" ⟨"active", 4, []⟩ .leaf)) "16" ⟨"active", 1, []⟩ (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "17 a" ⟨"active", 5, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "19 a" ⟨"active", 4, []⟩ .leaf) "20" ⟨"active", 2, []⟩ (.node .leaf "21" ⟨"active", 3, []⟩ .leaf)) "22" ⟨"active", 5, []⟩ (.node (.node .leaf "22 a" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 14, stk. 1", "13", 2⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 17 a, stk. 1", "17 a", 4⟩, ⟨"§ 17 a, stk. 2", "17", 0⟩, ⟨"§ 17 a, stk. 2", "17 a", 1⟩, ⟨"§ 17 a, stk. 3", "17 a", 1⟩, ⟨"§ 17 a, stk. 4", "17 a", 1⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 2⟩, ⟨"§ 19 a, stk. 2", "19 a", 1⟩, ⟨"§ 19 a, stk. 3", "19 a", 2⟩, ⟨"§ 22, stk. 2", "5", 0⟩, ⟨"§ 22, stk. 2", "14", 0⟩, ⟨"§ 22, stk. 2", "18", 0⟩, ⟨"§ 22, stk. 2", "17", 0⟩, ⟨"§ 22, stk. 3", "14", 3⟩, ⟨"§ 22, stk. 3", "15", 1⟩, ⟨"§ 22, stk. 4", "22", 2⟩, ⟨"§ 22, stk. 4", "22", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 22, stk. 2", "§ 5", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20190077329
