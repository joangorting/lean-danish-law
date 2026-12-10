import DkLaw.Basic

namespace DkLaw.D.A20160011229
open DkLaw

def law : Law :=
  ⟨"A20160011229", "/eli/lta/2016/112", "LBKH",
   "Bekendtgørelse af lov om vagtvirksomhed", "Vagtvirksomhedsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "12 a" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "7", 0⟩, ⟨"§ 2, stk. 3", "1", 1⟩, ⟨"§ 2, stk. 3", "9", 0⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 2", "15", 0⟩, ⟨"§ 4, stk. 2", "17", 0⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 2", "15", 0⟩, ⟨"§ 5, stk. 2", "17", 0⟩, ⟨"§ 6, stk. 1", "1", 1⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 14, stk. 1", "3", 1⟩, ⟨"§ 14, stk. 1", "4", 1⟩, ⟨"§ 14, stk. 1", "7", 3⟩, ⟨"§ 14, stk. 2", "3", 1⟩, ⟨"§ 14, stk. 2", "4", 1⟩, ⟨"§ 14, stk. 3", "15", 1⟩, ⟨"§ 14, stk. 3", "15", 3⟩, ⟨"§ 15, stk. 1", "14", 1⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "14", 2⟩, ⟨"§ 16", "14", 3⟩, ⟨"§ 16", "15", 1⟩, ⟨"§ 16", "15", 3⟩, ⟨"§ 17, stk. 1", "3", 1⟩, ⟨"§ 17, stk. 1", "4", 1⟩, ⟨"§ 20, stk. 1", "2", 0⟩, ⟨"§ 20, stk. 1", "4", 2⟩, ⟨"§ 20, stk. 1", "6", 1⟩, ⟨"§ 20, stk. 1", "7", 1⟩, ⟨"§ 20, stk. 1", "9", 0⟩, ⟨"§ 20, stk. 1", "5", 0⟩, ⟨"§ 20, stk. 1", "6", 2⟩, ⟨"§ 21, stk. 1", "13", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20160011229
