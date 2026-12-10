import DkLaw.Basic

namespace DkLaw.D.A20030073229
open DkLaw

def law : Law :=
  ⟨"A20030073229", "/eli/lta/2003/732", "LBKH",
   "Bekendtgørelse af lov om beskyttelsesrum", "Beskyttelsesrumsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 4, []⟩ .leaf)) "4 a" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "8", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 4 a, stk. 1", "4", 1⟩, ⟨"§ 4 a, stk. 3", "4 a", 1⟩, ⟨"§ 4 a, stk. 3", "4 a", 2⟩, ⟨"§ 6", "8", 2⟩, ⟨"§ 11, stk. 1", "4 a", 0⟩, ⟨"§ 12, stk. 1", "4 a", 0⟩, ⟨"§ 14", "9", 0⟩, ⟨"§ 16, stk. 1", "2", 0⟩, ⟨"§ 16, stk. 1", "4", 1⟩, ⟨"§ 16, stk. 1", "4", 2⟩, ⟨"§ 16, stk. 1", "7", 1⟩, ⟨"§ 16, stk. 1", "10", 0⟩, ⟨"§ 19, stk. 1", "3", 0⟩, ⟨"§ 19, stk. 1", "8", 1⟩, ⟨"§ 19, stk. 1", "11", 2⟩, ⟨"§ 19, stk. 1", "16", 0⟩, ⟨"§ 20, stk. 1", "6", 0⟩, ⟨"§ 20, stk. 1", "8", 2⟩, ⟨"§ 20, stk. 1", "12", 1⟩, ⟨"§ 20, stk. 1", "13", 0⟩, ⟨"§ 20, stk. 1", "15", 0⟩, ⟨"§ 20, stk. 1", "16", 0⟩, ⟨"§ 21, stk. 2", "4", 1⟩, ⟨"§ 21, stk. 2", "4", 2⟩, ⟨"§ 21, stk. 2", "5", 0⟩, ⟨"§ 21, stk. 2", "6", 0⟩, ⟨"§ 21, stk. 2", "7", 0⟩, ⟨"§ 21, stk. 2", "8", 2⟩, ⟨"§ 21, stk. 2", "12", 1⟩, ⟨"§ 21, stk. 2", "13", 0⟩, ⟨"§ 21, stk. 2", "15", 0⟩, ⟨"§ 21, stk. 2", "16", 0⟩, ⟨"§ 2", "4", 4⟩, ⟨"§ 2", "4 a", 3⟩, ⟨"§ 2", "5", 0⟩, ⟨"§ 2", "6", 0⟩, ⟨"§ 2", "7", 2⟩, ⟨"§ 2", "8", 0⟩, ⟨"§ 2", "9", 0⟩, ⟨"§ 2", "14", 0⟩, ⟨"§ 2", "16", 1⟩, ⟨"§ 2", "19", 3⟩, ⟨"§ 2", "20", 1⟩, ⟨"§ 2", "20", 2⟩, ⟨"§ 2", "21", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20030073229
