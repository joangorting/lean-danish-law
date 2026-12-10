import DkLaw.Basic

namespace DkLaw.D.A20100171029
open DkLaw

def law : Law :=
  ⟨"A20100171029", "/eli/lta/2010/1710", "LBKH",
   "Bekendtgørelse af lov om brandsikring af ældre beboelsesbygninger m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "10 a" ⟨"active", 5, []⟩ .leaf)) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 1", "2", 1⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 4", "7", 3⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 8", "7", 3⟩, ⟨"§ 8", "7", 2⟩, ⟨"§ 9, stk. 1", "7", 3⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10 a, stk. 1", "3", 0⟩, ⟨"§ 10 a, stk. 2", "10 a", 1⟩, ⟨"§ 11, stk. 1", "7", 1⟩, ⟨"§ 11, stk. 3", "10", 3⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 12, stk. 1", "7", 1⟩, ⟨"§ 12, stk. 1", "11", 1⟩, ⟨"§ 13, stk. 1", "7", 0⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 1", "1", 0⟩, ⟨"§ 15, stk. 2", "7", 1⟩, ⟨"§ 15, stk. 2", "7", 2⟩, ⟨"§ 15, stk. 2", "7", 3⟩, ⟨"§ 16, stk. 1", "2", 0⟩, ⟨"§ 16, stk. 1", "4", 0⟩, ⟨"§ 16, stk. 2", "7", 0⟩, ⟨"§ 17", "7", 2⟩, ⟨"§ 18", "4", 0⟩, ⟨"§ 18", "16", 0⟩, ⟨"§ 20, stk. 1", "2", 1⟩, ⟨"§ 20, stk. 1", "7", 1⟩, ⟨"§ 20, stk. 1", "2", 2⟩, ⟨"§ 20, stk. 1", "2", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20100171029
