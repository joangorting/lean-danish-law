import DkLaw.Basic

namespace DkLaw.D.B20190125405
open DkLaw

def law : Law :=
  ⟨"B20190125405", "/eli/lta/2019/1254", "BEKH",
   "Bekendtgørelse om forebyggelse af forurening af jord, grundvand og overfladevand fra benzin- og dieselsalgsanlæg", "Benzinstationsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 7, []⟩ .leaf) "16" ⟨"active", 6, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 6, []⟩ (.node .leaf "9" ⟨"active", 7, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7, stk. 1", "4", 1⟩, ⟨"§ 8, stk. 1", "4", 1⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 3⟩, ⟨"§ 9, stk. 6", "9", 1⟩, ⟨"§ 9, stk. 6", "9", 3⟩, ⟨"§ 10", "9", 5⟩, ⟨"§ 10", "15", 2⟩, ⟨"§ 12", "9", 4⟩, ⟨"§ 12", "9", 5⟩, ⟨"§ 12", "15", 2⟩, ⟨"§ 12", "8", 5⟩, ⟨"§ 13, stk. 1", "6", 1⟩, ⟨"§ 13, stk. 1", "6", 2⟩, ⟨"§ 13, stk. 1", "8", 5⟩, ⟨"§ 13, stk. 1", "9", 3⟩, ⟨"§ 15, stk. 6", "9", 5⟩, ⟨"§ 15, stk. 7", "15", 5⟩, ⟨"§ 16, stk. 1", "13", 0⟩, ⟨"§ 16, stk. 6", "9", 7⟩, ⟨"§ 18, stk. 1", "9", 7⟩, ⟨"§ 18, stk. 1", "14", 2⟩, ⟨"§ 18, stk. 2", "14", 1⟩, ⟨"§ 18, stk. 2", "15", 2⟩, ⟨"§ 18, stk. 2", "15", 3⟩, ⟨"§ 18, stk. 2", "15", 5⟩, ⟨"§ 19, stk. 1", "6", 0⟩, ⟨"§ 19, stk. 1", "8", 0⟩, ⟨"§ 19, stk. 1", "9", 1⟩, ⟨"§ 19, stk. 1", "9", 2⟩, ⟨"§ 19, stk. 1", "9", 3⟩, ⟨"§ 19, stk. 1", "9", 4⟩, ⟨"§ 19, stk. 1", "9", 5⟩, ⟨"§ 19, stk. 1", "9", 6⟩, ⟨"§ 19, stk. 1", "9", 7⟩, ⟨"§ 19, stk. 1", "10", 0⟩, ⟨"§ 19, stk. 1", "12", 0⟩, ⟨"§ 19, stk. 1", "13", 0⟩, ⟨"§ 19, stk. 1", "14", 1⟩, ⟨"§ 19, stk. 1", "14", 2⟩, ⟨"§ 19, stk. 1", "15", 1⟩, ⟨"§ 19, stk. 1", "15", 2⟩, ⟨"§ 19, stk. 1", "15", 3⟩, ⟨"§ 19, stk. 1", "15", 4⟩, ⟨"§ 19, stk. 1", "15", 5⟩, ⟨"§ 19, stk. 1", "15", 6⟩, ⟨"§ 19, stk. 1", "15", 7⟩, ⟨"§ 19, stk. 1", "16", 1⟩, ⟨"§ 19, stk. 1", "16", 5⟩, ⟨"§ 19, stk. 1", "17", 1⟩, ⟨"§ 19, stk. 1", "17", 2⟩, ⟨"§ 19, stk. 1", "17", 3⟩, ⟨"§ 19, stk. 1", "17", 4⟩, ⟨"§ 19, stk. 1", "18", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190125405
