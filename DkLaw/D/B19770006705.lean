import DkLaw.Basic

namespace DkLaw.D.B19770006705
open DkLaw

def law : Law :=
  ⟨"B19770006705", "/eli/lta/1977/67", "BEKH",
   "Bekendtgørelse om opholdsrum m.v. i skibe", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 8, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 11, []⟩ .leaf)) "13" ⟨"active", 11, []⟩ (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 3, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "19" ⟨"active", 7, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "20" ⟨"active", 12, []⟩ .leaf)) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 4, []⟩ .leaf)))) "25" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 3, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "30" ⟨"active", 4, []⟩ .leaf) "31" ⟨"active", 8, []⟩ (.node .leaf "32" ⟨"active", 2, []⟩ .leaf))) "33" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 14, []⟩ .leaf)) "6" ⟨"active", 11, []⟩ (.node (.node .leaf "7" ⟨"active", 6, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 15, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 10", "6", 3⟩, ⟨"§ 12, stk. 11", "12", 4⟩, ⟨"§ 12, stk. 11", "12", 5⟩, ⟨"§ 12, stk. 11", "12", 6⟩, ⟨"§ 12, stk. 11", "12", 7⟩, ⟨"§ 13, stk. 6", "14", 0⟩, ⟨"§ 13, stk. 4", "15", 0⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 20, stk. 9", "6", 0⟩, ⟨"§ 20, stk. 10", "8", 0⟩, ⟨"§ 23, stk. 2", "6", 8⟩, ⟨"§ 23, stk. 2", "6", 9⟩, ⟨"§ 23, stk. 2", "6", 10⟩, ⟨"§ 23, stk. 2", "6", 11⟩, ⟨"§ 25", "5", 0⟩, ⟨"§ 25", "6", 0⟩, ⟨"§ 25", "7", 0⟩, ⟨"§ 25", "10", 2⟩, ⟨"§ 25", "17", 0⟩, ⟨"§ 28", "27", 0⟩, ⟨"§ 30, stk. 4", "30", 1⟩, ⟨"§ 30, stk. 4", "30", 2⟩, ⟨"§ 30, stk. 4", "30", 3⟩, ⟨"§ 31, stk. 7", "6", 0⟩, ⟨"§ 32, stk. 2", "5", 0⟩, ⟨"§ 32, stk. 2", "11", 0⟩, ⟨"§ 32, stk. 2", "13", 0⟩, ⟨"§ 32, stk. 2", "16", 0⟩, ⟨"§ 32, stk. 2", "18", 0⟩, ⟨"§ 32, stk. 2", "22", 0⟩, ⟨"§ 32, stk. 2", "24", 0⟩, ⟨"§ 32, stk. 2", "26", 0⟩, ⟨"§ 32, stk. 2", "29", 0⟩, ⟨"§ 32, stk. 2", "30", 0⟩, ⟨"§ 34, stk. 2", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 13, stk. 6", "§ 14", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19770006705
