import DkLaw.Basic

namespace DkLaw.D.A20180106929
open DkLaw

def law : Law :=
  ⟨"A20180106929", "/eli/lta/2018/1069", "LBKH",
   "Bekendtgørelse af lov om testcentre for store vindmøller ved Høvsøre og Østerild", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "14 a" ⟨"active", 1, []⟩ .leaf))) "15" ⟨"active", 12, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf)) "19" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "2 a" ⟨"active", 5, []⟩ (.node .leaf "2 b" ⟨"active", 2, []⟩ .leaf)))) "2 c" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"repealed", 0, []⟩ (.node .leaf "22" ⟨"active", 8, []⟩ .leaf)) "23" ⟨"active", 3, []⟩ (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "25" ⟨"active", 3, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf))) "27" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 6, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2 a, stk. 4", "2 a", 1⟩, ⟨"§ 2 a, stk. 4", "2 a", 2⟩, ⟨"§ 2 a, stk. 4", "2 a", 3⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 15, stk. 1", "2 b", 0⟩, ⟨"§ 15, stk. 2", "8", 1⟩, ⟨"§ 15, stk. 2", "2 b", 0⟩, ⟨"§ 15, stk. 4", "2", 1⟩, ⟨"§ 15, stk. 4", "2 b", 0⟩, ⟨"§ 15, stk. 4", "15", 1⟩, ⟨"§ 15, stk. 4", "15", 3⟩, ⟨"§ 15, stk. 8", "15", 7⟩, ⟨"§ 15, stk. 9", "15", 6⟩, ⟨"§ 15, stk. 10", "17", 0⟩, ⟨"§ 15, stk. 10", "20", 0⟩, ⟨"§ 15, stk. 10", "15", 6⟩, ⟨"§ 15, stk. 11", "15", 6⟩, ⟨"§ 17", "18", 0⟩, ⟨"§ 17", "20", 0⟩, ⟨"§ 18, stk. 1", "2", 0⟩, ⟨"§ 18, stk. 2", "15", 0⟩, ⟨"§ 18, stk. 3", "19", 0⟩, ⟨"§ 19, stk. 3", "19", 2⟩, ⟨"§ 22, stk. 8", "22", 1⟩, ⟨"§ 22, stk. 8", "22", 2⟩, ⟨"§ 22, stk. 8", "22", 5⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 25, stk. 2", "25", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20180106929
