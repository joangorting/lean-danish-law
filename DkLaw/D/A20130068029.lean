import DkLaw.Basic

namespace DkLaw.D.A20130068029
open DkLaw

def law : Law :=
  ⟨"A20130068029", "/eli/lta/2013/680", "LBKH",
   "Bekendtgørelse af lov om landinspektørvirksomhed", "Landinspektørloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 8, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "10 a" ⟨"repealed", 0, []⟩ (.node (.node .leaf "11" ⟨"active", 3, []⟩ .leaf) "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "14 a" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"repealed", 0, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf))) "4" ⟨"active", 9, []⟩ (.node (.node (.node (.node .leaf "4 a" ⟨"active", 8, []⟩ .leaf) "4 b" ⟨"active", 3, []⟩ .leaf) "4 c" ⟨"active", 2, []⟩ (.node (.node .leaf "4 d" ⟨"active", 1, []⟩ .leaf) "4 e" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node (.node .leaf "9" ⟨"active", 1, []⟩ .leaf) "9 a" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 3, stk. 1", "1", 2⟩, ⟨"§ 3, stk. 2", "10", 2⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 4, stk. 6", "1", 7⟩, ⟨"§ 4 a, stk. 6", "4 a", 4⟩, ⟨"§ 4 a, stk. 6", "4 a", 5⟩, ⟨"§ 4 a, stk. 6", "4 a", 1⟩, ⟨"§ 4 d", "4 c", 1⟩, ⟨"§ 4 d", "4 c", 2⟩, ⟨"§ 4 e", "4", 2⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 5", "5", 3⟩, ⟨"§ 5, stk. 5", "5", 4⟩, ⟨"§ 5, stk. 6", "4", 2⟩, ⟨"§ 7, stk. 2", "4", 2⟩, ⟨"§ 8, stk. 1", "4", 2⟩, ⟨"§ 8, stk. 2", "3", 2⟩, ⟨"§ 8, stk. 2", "4", 1⟩, ⟨"§ 8, stk. 2", "4", 3⟩, ⟨"§ 8, stk. 2", "4 a", 1⟩, ⟨"§ 8, stk. 2", "4 a", 2⟩, ⟨"§ 8, stk. 2", "4 a", 4⟩, ⟨"§ 8, stk. 2", "4 a", 5⟩, ⟨"§ 8, stk. 2", "4 b", 1⟩, ⟨"§ 8, stk. 2", "4 b", 2⟩, ⟨"§ 8, stk. 2", "4 c", 1⟩, ⟨"§ 8, stk. 2", "5", 1⟩, ⟨"§ 8, stk. 2", "5", 2⟩, ⟨"§ 8, stk. 2", "5", 6⟩, ⟨"§ 8, stk. 3", "4 a", 7⟩, ⟨"§ 8, stk. 3", "4 a", 8⟩, ⟨"§ 8, stk. 3", "4 c", 2⟩, ⟨"§ 8, stk. 3", "4 e", 0⟩, ⟨"§ 9 a, stk. 1", "4", 2⟩, ⟨"§ 10, stk. 3", "4", 2⟩, ⟨"§ 10, stk. 4", "4", 2⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 10, stk. 5", "10", 1⟩, ⟨"§ 10, stk. 5", "10", 2⟩, ⟨"§ 10, stk. 5", "10", 3⟩, ⟨"§ 10, stk. 5", "10", 4⟩, ⟨"§ 11, stk. 1", "10", 2⟩, ⟨"§ 11, stk. 1", "10", 4⟩, ⟨"§ 11, stk. 3", "10", 2⟩, ⟨"§ 11, stk. 3", "10", 4⟩, ⟨"§ 12", "10", 2⟩, ⟨"§ 12", "10", 4⟩, ⟨"§ 12", "4", 2⟩, ⟨"§ 12", "11", 2⟩, ⟨"§ 14", "4", 7⟩, ⟨"§ 14", "4", 9⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20130068029
