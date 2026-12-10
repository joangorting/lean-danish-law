import DkLaw.Basic

namespace DkLaw.D.A20210183729
open DkLaw

def law : Law :=
  ⟨"A20210183729", "/eli/lta/2021/1837", "LBKH",
   "Bekendtgørelse af lov om beskatning af medlemmer af kontoførende investeringsforeninger", "Investeringsforeningsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14 a" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 3, []⟩ (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 7, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "4", 0⟩, ⟨"§ 3", "6", 0⟩, ⟨"§ 3", "10", 0⟩, ⟨"§ 3", "17", 0⟩, ⟨"§ 3", "18", 0⟩, ⟨"§ 7, stk. 2", "11", 0⟩, ⟨"§ 7, stk. 2", "13", 0⟩, ⟨"§ 8, stk. 2", "14 a", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 11, stk. 1", "12", 0⟩, ⟨"§ 11, stk. 2", "14", 0⟩, ⟨"§ 11, stk. 2", "15", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 1", "12", 2⟩, ⟨"§ 12, stk. 1", "12", 3⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 13, stk. 2", "11", 0⟩, ⟨"§ 14, stk. 1", "14 a", 0⟩, ⟨"§ 14, stk. 2", "12", 0⟩, ⟨"§ 14, stk. 2", "5", 0⟩, ⟨"§ 14, stk. 2", "13", 2⟩, ⟨"§ 14, stk. 2", "13", 3⟩, ⟨"§ 15, stk. 1", "14", 2⟩, ⟨"§ 15, stk. 1", "14", 3⟩, ⟨"§ 15, stk. 1", "14", 4⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 20, stk. 4", "20", 3⟩, ⟨"§ 20, stk. 5", "11", 0⟩, ⟨"§ 20, stk. 5", "12", 0⟩, ⟨"§ 20, stk. 6", "15", 0⟩, ⟨"§ 20, stk. 7", "15", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20210183729
