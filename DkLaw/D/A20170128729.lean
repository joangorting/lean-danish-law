import DkLaw.Basic

namespace DkLaw.D.A20170128729
open DkLaw

def law : Law :=
  ⟨"A20170128729", "/eli/lta/2017/1287", "LBKH",
   "Bekendtgørelse af lov om Forsvarets Efterretningstjeneste (FE)", "FE-loven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 6, []⟩ (.node .leaf "3 a" ⟨"active", 4, []⟩ .leaf)) "3 b" ⟨"active", 1, []⟩ (.node (.node .leaf "3 c" ⟨"active", 2, []⟩ .leaf) "3 d" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 3, []⟩ (.node .leaf "6 a" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 5", "1", 1⟩, ⟨"§ 1, stk. 5", "1", 2⟩, ⟨"§ 1, stk. 5", "1", 3⟩, ⟨"§ 1, stk. 5", "1", 4⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 5", "3", 4⟩, ⟨"§ 3 a, stk. 1", "3", 3⟩, ⟨"§ 3 a, stk. 4", "3 a", 1⟩, ⟨"§ 3 a, stk. 4", "3 a", 3⟩, ⟨"§ 3 b", "3 a", 0⟩, ⟨"§ 3 c, stk. 1", "3 b", 0⟩, ⟨"§ 4, stk. 2", "1", 1⟩, ⟨"§ 4, stk. 2", "1", 4⟩, ⟨"§ 4, stk. 2", "1", 2⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 5, stk. 2", "1", 1⟩, ⟨"§ 5, stk. 2", "1", 4⟩, ⟨"§ 5, stk. 2", "1", 2⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 6, stk. 1", "1", 1⟩, ⟨"§ 6, stk. 3", "1", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 6 a, stk. 1", "4", 2⟩, ⟨"§ 6 a, stk. 1", "5", 2⟩, ⟨"§ 6 a, stk. 1", "6", 1⟩, ⟨"§ 6 a, stk. 2", "4", 0⟩, ⟨"§ 6 a, stk. 2", "5", 0⟩, ⟨"§ 6 a, stk. 2", "6", 1⟩, ⟨"§ 6 a, stk. 2", "6", 3⟩, ⟨"§ 6 a, stk. 2", "4", 2⟩, ⟨"§ 6 a, stk. 2", "5", 2⟩, ⟨"§ 6 a, stk. 2", "10", 2⟩, ⟨"§ 7, stk. 2", "4", 0⟩, ⟨"§ 7, stk. 3", "5", 0⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 7, stk. 4", "7", 3⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 1", "13", 0⟩, ⟨"§ 10, stk. 2", "4", 2⟩, ⟨"§ 10, stk. 2", "5", 2⟩, ⟨"§ 10, stk. 2", "6 a", 2⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "9", 1⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 11, stk. 1", "13", 0⟩, ⟨"§ 15", "3", 0⟩, ⟨"§ 15", "8", 0⟩, ⟨"§ 15", "10", 0⟩, ⟨"§ 16, stk. 1", "15", 0⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 18, stk. 1", "13", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20170128729
