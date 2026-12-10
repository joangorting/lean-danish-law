import DkLaw.Basic

namespace DkLaw.D.A20170003429
open DkLaw

def law : Law :=
  ⟨"A20170003429", "/eli/lta/2017/34", "LBKH",
   "Bekendtgørelse af lov om visse landdistriktsrelaterede tilskudsordninger m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 6, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf)) "18" ⟨"active", 5, []⟩ (.node (.node .leaf "19" ⟨"active", 8, []⟩ .leaf) "19 a" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "20" ⟨"active", 5, []⟩ .leaf) "20 a" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 2, []⟩ .leaf)) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"repealed", 0, []⟩ .leaf) "23 a" ⟨"repealed", 0, []⟩ .leaf))) "23 b" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "25" ⟨"active", 3, []⟩ (.node .leaf "26" ⟨"active", 3, []⟩ .leaf)) "27" ⟨"active", 3, []⟩ (.node (.node .leaf "28" ⟨"active", 5, []⟩ .leaf) "29" ⟨"active", 4, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 1, []⟩ (.node (.node .leaf "33" ⟨"active", 1, []⟩ .leaf) "34" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 1", "20", 1⟩, ⟨"§ 3, stk. 1", "20", 3⟩, ⟨"§ 3, stk. 1", "21", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 16, stk. 3", "16", 2⟩, ⟨"§ 16, stk. 4", "16", 2⟩, ⟨"§ 18, stk. 3", "2", 1⟩, ⟨"§ 18, stk. 4", "2", 1⟩, ⟨"§ 18, stk. 5", "18", 3⟩, ⟨"§ 19, stk. 2", "18", 1⟩, ⟨"§ 19, stk. 3", "18", 2⟩, ⟨"§ 19 a", "2", 1⟩, ⟨"§ 20, stk. 3", "20", 2⟩, ⟨"§ 20, stk. 5", "20", 2⟩, ⟨"§ 21, stk. 1", "18", 3⟩, ⟨"§ 21, stk. 1", "18", 4⟩, ⟨"§ 21, stk. 1", "18", 5⟩, ⟨"§ 21, stk. 2", "18", 3⟩, ⟨"§ 21, stk. 2", "18", 4⟩, ⟨"§ 21, stk. 2", "18", 5⟩, ⟨"§ 22, stk. 1", "3", 2⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 25, stk. 3", "2", 1⟩, ⟨"§ 26, stk. 1", "20", 2⟩, ⟨"§ 26, stk. 1", "20", 3⟩, ⟨"§ 27, stk. 2", "27", 1⟩, ⟨"§ 28, stk. 2", "4", 0⟩, ⟨"§ 28, stk. 3", "28", 2⟩, ⟨"§ 28, stk. 4", "28", 2⟩, ⟨"§ 28, stk. 5", "28", 2⟩, ⟨"§ 29, stk. 1", "24", 0⟩, ⟨"§ 29, stk. 1", "32", 0⟩, ⟨"§ 29, stk. 1", "33", 0⟩, ⟨"§ 29, stk. 4", "29", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 28, stk. 2", "§ 4", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20170003429
