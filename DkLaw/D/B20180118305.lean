import DkLaw.Basic

namespace DkLaw.D.B20180118305
open DkLaw

def law : Law :=
  ⟨"B20180118305", "/eli/lta/2018/1183", "BEKH",
   "Bekendtgørelse om selvstændig virksomhed samtidig med efterløn", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 8, []⟩ .leaf))) "16" ⟨"active", 11, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 3, []⟩ .leaf)) "2" ⟨"active", 5, []⟩ (.node (.node .leaf "20" ⟨"active", 5, []⟩ .leaf) "21" ⟨"active", 5, []⟩ (.node .leaf "22" ⟨"active", 4, []⟩ .leaf)))) "23" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 5, []⟩ (.node .leaf "26" ⟨"active", 4, []⟩ .leaf)) "27" ⟨"active", 2, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf))) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 7, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "53", 9⟩, ⟨"§ 6, stk. 2", "53", 9⟩, ⟨"§ 6, stk. 6", "6", 4⟩, ⟨"§ 6, stk. 7", "6", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 1", "9", 0⟩, ⟨"§ 15, stk. 1", "10", 2⟩, ⟨"§ 15, stk. 2", "11", 1⟩, ⟨"§ 15, stk. 2", "11", 2⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "8", 4⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 15, stk. 4", "7", 3⟩, ⟨"§ 16, stk. 6", "20", 2⟩, ⟨"§ 16, stk. 7", "16", 5⟩, ⟨"§ 16, stk. 7", "16", 6⟩, ⟨"§ 16, stk. 8", "16", 7⟩, ⟨"§ 16, stk. 9", "16", 5⟩, ⟨"§ 16, stk. 9", "16", 6⟩, ⟨"§ 16, stk. 9", "16", 7⟩, ⟨"§ 17, stk. 2", "16", 0⟩, ⟨"§ 17, stk. 2", "20", 1⟩, ⟨"§ 18", "16", 0⟩, ⟨"§ 19, stk. 1", "16", 6⟩, ⟨"§ 20, stk. 2", "16", 6⟩, ⟨"§ 20, stk. 2", "20", 3⟩, ⟨"§ 20, stk. 2", "20", 4⟩, ⟨"§ 20, stk. 4", "16", 6⟩, ⟨"§ 20, stk. 5", "20", 2⟩, ⟨"§ 22, stk. 1", "16", 6⟩, ⟨"§ 22, stk. 1", "20", 2⟩, ⟨"§ 22, stk. 3", "22", 1⟩, ⟨"§ 22, stk. 3", "22", 2⟩, ⟨"§ 22, stk. 4", "22", 1⟩, ⟨"§ 23, stk. 1", "20", 0⟩, ⟨"§ 24, stk. 1", "22", 1⟩, ⟨"§ 24, stk. 1", "16", 6⟩, ⟨"§ 24, stk. 1", "20", 2⟩, ⟨"§ 25, stk. 1", "16", 6⟩, ⟨"§ 28", "25", 1⟩, ⟨"§ 31, stk. 1", "16", 0⟩, ⟨"§ 31, stk. 2", "16", 0⟩, ⟨"§ 31, stk. 2", "31", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 2", "§ 53", "missing_para"⟩, ⟨"§ 6, stk. 2", "§ 53", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180118305
