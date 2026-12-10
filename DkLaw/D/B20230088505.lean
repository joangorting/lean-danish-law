import DkLaw.Basic

namespace DkLaw.D.B20230088505
open DkLaw

def law : Law :=
  ⟨"B20230088505", "/eli/lta/2023/885", "BEKH",
   "Bekendtgørelse for Færøerne om beskæftigelse m.v. af indsatte i Færøerne Arrest", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)) "20" ⟨"active", 5, []⟩ (.node (.node .leaf "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node .leaf "23" ⟨"active", 2, []⟩ .leaf)))) "24" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "25" ⟨"active", 3, []⟩ .leaf) "26" ⟨"active", 3, []⟩ (.node .leaf "27" ⟨"active", 5, []⟩ .leaf)) "28" ⟨"active", 3, []⟩ (.node (.node .leaf "29" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "30" ⟨"active", 1, []⟩ .leaf))) "31" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 1", "31", 0⟩, ⟨"§ 6, stk. 1", "7", 1⟩, ⟨"§ 7, stk. 1", "6", 1⟩, ⟨"§ 7, stk. 1", "9", 1⟩, ⟨"§ 7, stk. 1", "9", 2⟩, ⟨"§ 7, stk. 2", "6", 1⟩, ⟨"§ 8", "6", 1⟩, ⟨"§ 9, stk. 1", "31", 0⟩, ⟨"§ 9, stk. 2", "31", 0⟩, ⟨"§ 10", "31", 0⟩, ⟨"§ 11", "4", 4⟩, ⟨"§ 12, stk. 1", "31", 0⟩, ⟨"§ 13", "12", 1⟩, ⟨"§ 18, stk. 1", "9", 0⟩, ⟨"§ 18, stk. 1", "16", 2⟩, ⟨"§ 18, stk. 1", "16", 3⟩, ⟨"§ 18, stk. 2", "9", 3⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 19", "16", 0⟩, ⟨"§ 19", "18", 0⟩, ⟨"§ 20, stk. 1", "31", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 20, stk. 4", "3", 3⟩, ⟨"§ 20, stk. 4", "20", 3⟩, ⟨"§ 21, stk. 1", "31", 0⟩, ⟨"§ 21, stk. 2", "31", 0⟩, ⟨"§ 21, stk. 3", "31", 0⟩, ⟨"§ 21, stk. 4", "20", 3⟩, ⟨"§ 21, stk. 4", "20", 4⟩, ⟨"§ 23, stk. 2", "26", 1⟩, ⟨"§ 23, stk. 2", "26", 2⟩, ⟨"§ 27, stk. 2", "31", 0⟩, ⟨"§ 28, stk. 2", "31", 0⟩, ⟨"§ 28, stk. 3", "20", 3⟩, ⟨"§ 28, stk. 3", "21", 4⟩, ⟨"§ 29, stk. 1", "31", 0⟩, ⟨"§ 31, stk. 1", "6", 1⟩, ⟨"§ 31, stk. 1", "9", 1⟩, ⟨"§ 31, stk. 1", "9", 2⟩, ⟨"§ 31, stk. 1", "10", 0⟩, ⟨"§ 31, stk. 1", "12", 1⟩, ⟨"§ 31, stk. 1", "20", 1⟩, ⟨"§ 31, stk. 1", "21", 1⟩, ⟨"§ 31, stk. 1", "21", 2⟩, ⟨"§ 31, stk. 1", "21", 3⟩, ⟨"§ 31, stk. 1", "27", 2⟩, ⟨"§ 31, stk. 1", "28", 2⟩, ⟨"§ 31, stk. 1", "29", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 20, stk. 4", "§ 3, stk. 3", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230088505
