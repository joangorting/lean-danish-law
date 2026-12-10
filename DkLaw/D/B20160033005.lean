import DkLaw.Basic

namespace DkLaw.D.B20160033005
open DkLaw

def law : Law :=
  ⟨"B20160033005", "/eli/lta/2016/330", "BEKH",
   "Bekendtgørelse om god skik for finansielle virksomheder", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 12, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 5, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 3, []⟩ .leaf)))) "23" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 2, []⟩ .leaf)) "27" ⟨"active", 2, []⟩ (.node (.node .leaf "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 6, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "4", 4⟩, ⟨"§ 1, stk. 2", "5", 0⟩, ⟨"§ 1, stk. 2", "15", 0⟩, ⟨"§ 1, stk. 3", "3", 0⟩, ⟨"§ 1, stk. 3", "4", 1⟩, ⟨"§ 1, stk. 3", "4", 2⟩, ⟨"§ 1, stk. 3", "4", 3⟩, ⟨"§ 1, stk. 3", "6", 5⟩, ⟨"§ 1, stk. 3", "8", 0⟩, ⟨"§ 1, stk. 3", "10", 0⟩, ⟨"§ 1, stk. 4", "6", 3⟩, ⟨"§ 1, stk. 4", "6", 4⟩, ⟨"§ 1, stk. 4", "11", 2⟩, ⟨"§ 1, stk. 7", "2", 0⟩, ⟨"§ 1, stk. 7", "5", 0⟩, ⟨"§ 1, stk. 7", "6", 1⟩, ⟨"§ 1, stk. 7", "6", 2⟩, ⟨"§ 1, stk. 7", "6", 3⟩, ⟨"§ 1, stk. 7", "6", 4⟩, ⟨"§ 1, stk. 7", "8", 0⟩, ⟨"§ 1, stk. 7", "11", 1⟩, ⟨"§ 1, stk. 7", "12", 0⟩, ⟨"§ 1, stk. 7", "13", 0⟩, ⟨"§ 1, stk. 8", "6", 3⟩, ⟨"§ 1, stk. 8", "6", 4⟩, ⟨"§ 1, stk. 8", "35", 0⟩, ⟨"§ 1, stk. 9", "30", 1⟩, ⟨"§ 1, stk. 10", "2", 0⟩, ⟨"§ 1, stk. 10", "3", 0⟩, ⟨"§ 1, stk. 10", "6", 1⟩, ⟨"§ 1, stk. 10", "6", 2⟩, ⟨"§ 1, stk. 10", "6", 3⟩, ⟨"§ 1, stk. 10", "6", 4⟩, ⟨"§ 1, stk. 10", "8", 0⟩, ⟨"§ 1, stk. 10", "12", 0⟩, ⟨"§ 1, stk. 10", "13", 0⟩, ⟨"§ 1, stk. 10", "23", 2⟩, ⟨"§ 1, stk. 11", "27", 0⟩, ⟨"§ 8, stk. 2", "2", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 10, stk. 2", "9", 0⟩, ⟨"§ 15, stk. 1", "15", 2⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 20, stk. 1", "1", 10⟩, ⟨"§ 30, stk. 1", "29", 1⟩, ⟨"§ 30, stk. 1", "4", 0⟩, ⟨"§ 30, stk. 1", "5", 1⟩, ⟨"§ 30, stk. 1", "5", 2⟩, ⟨"§ 30, stk. 1", "6", 4⟩, ⟨"§ 30, stk. 1", "16", 0⟩, ⟨"§ 30, stk. 1", "19", 0⟩, ⟨"§ 30, stk. 1", "28", 0⟩, ⟨"§ 31, stk. 3", "6", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 8", "§ 35", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160033005
