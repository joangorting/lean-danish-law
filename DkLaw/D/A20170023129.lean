import DkLaw.Basic

namespace DkLaw.D.A20170023129
open DkLaw

def law : Law :=
  ⟨"A20170023129", "/eli/lta/2017/231", "LBKH",
   "Bekendtgørelse af lov om Politiets Efterretningstjeneste (PET)", "PET-loven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 5, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 4, []⟩ .leaf))) "21" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 4, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node (.node .leaf "9" ⟨"active", 2, []⟩ .leaf) "9 a" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 9, stk. 2", "1", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9 a, stk. 1", "7", 2⟩, ⟨"§ 9 a, stk. 1", "8", 2⟩, ⟨"§ 9 a, stk. 1", "9", 0⟩, ⟨"§ 9 a, stk. 1", "7", 3⟩, ⟨"§ 9 a, stk. 1", "8", 3⟩, ⟨"§ 9 a, stk. 2", "7", 0⟩, ⟨"§ 9 a, stk. 2", "9", 0⟩, ⟨"§ 9 a, stk. 2", "7", 2⟩, ⟨"§ 9 a, stk. 2", "8", 2⟩, ⟨"§ 9 a, stk. 2", "13", 2⟩, ⟨"§ 10, stk. 2", "7", 0⟩, ⟨"§ 10, stk. 3", "8", 0⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 1", "16", 1⟩, ⟨"§ 13, stk. 2", "7", 2⟩, ⟨"§ 13, stk. 2", "8", 2⟩, ⟨"§ 13, stk. 2", "9 a", 2⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "12", 1⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 18", "3", 0⟩, ⟨"§ 18", "4", 0⟩, ⟨"§ 18", "7", 0⟩, ⟨"§ 18", "11", 0⟩, ⟨"§ 18", "13", 0⟩, ⟨"§ 19, stk. 1", "18", 0⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 23, stk. 2", "16", 4⟩, ⟨"§ 23, stk. 4", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20170023129
