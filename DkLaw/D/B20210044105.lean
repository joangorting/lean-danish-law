import DkLaw.Basic

namespace DkLaw.D.B20210044105
open DkLaw

def law : Law :=
  ⟨"B20210044105", "/eli/lta/2021/441", "BEKH",
   "Bekendtgørelse om forsvarets militære akademiuddannelse", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 3, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)) "26" ⟨"active", 4, []⟩ (.node (.node .leaf "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 7, []⟩ .leaf) "5" ⟨"active", 6, []⟩ (.node .leaf "6" ⟨"active", 5, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 7", "10", 0⟩, ⟨"§ 5, stk. 3", "1", 0⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 6, stk. 1", "6", 3⟩, ⟨"§ 6, stk. 1", "6", 4⟩, ⟨"§ 6, stk. 1", "6", 5⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 12, stk. 4", "12", 3⟩, ⟨"§ 17, stk. 2", "17", 0⟩, ⟨"§ 18, stk. 2", "2", 0⟩, ⟨"§ 18, stk. 2", "6", 3⟩, ⟨"§ 18, stk. 2", "6", 0⟩, ⟨"§ 18, stk. 2", "6", 5⟩, ⟨"§ 18, stk. 2", "6", 1⟩, ⟨"§ 18, stk. 2", "5", 5⟩, ⟨"§ 18, stk. 2", "21", 0⟩, ⟨"§ 18, stk. 2", "25", 3⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 22", "22", 0⟩, ⟨"§ 23", "5", 2⟩, ⟨"§ 23", "5", 3⟩, ⟨"§ 26, stk. 3", "26", 2⟩, ⟨"§ 26, stk. 4", "26", 2⟩, ⟨"§ 27, stk. 3", "27", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 18, stk. 2", "§ 25, stk. 3", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210044105
