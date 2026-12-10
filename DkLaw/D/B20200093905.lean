import DkLaw.Basic

namespace DkLaw.D.B20200093905
open DkLaw

def law : Law :=
  ⟨"B20200093905", "/eli/lta/2020/939", "BEKH",
   "Bekendtgørelse om kompensation for støjgener fra Flyvestation Skrydstrup", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 4, []⟩ .leaf)) "23" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 3, []⟩ (.node .leaf "27" ⟨"active", 1, []⟩ .leaf)))) "28" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf) "30" ⟨"active", 1, []⟩ (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf)) "33" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 2, []⟩ .leaf) "35" ⟨"active", 2, []⟩ .leaf) "36" ⟨"active", 1, []⟩ (.node .leaf "37" ⟨"active", 1, []⟩ .leaf))) "38" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "39" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf) "40" ⟨"active", 3, []⟩ (.node .leaf "41" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 8, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "40", 0⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 8, stk. 5", "8", 3⟩, ⟨"§ 8, stk. 5", "8", 4⟩, ⟨"§ 8, stk. 7", "8", 2⟩, ⟨"§ 8, stk. 7", "8", 3⟩, ⟨"§ 8, stk. 7", "8", 4⟩, ⟨"§ 8, stk. 7", "8", 6⟩, ⟨"§ 9, stk. 1", "8", 1⟩, ⟨"§ 9, stk. 1", "8", 6⟩, ⟨"§ 9, stk. 2", "8", 2⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 11, stk. 2", "40", 0⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 16", "11", 2⟩, ⟨"§ 18", "17", 0⟩, ⟨"§ 19, stk. 1", "17", 1⟩, ⟨"§ 19, stk. 1", "17", 0⟩, ⟨"§ 19, stk. 2", "17", 0⟩, ⟨"§ 22, stk. 1", "19", 2⟩, ⟨"§ 22, stk. 2", "25", 0⟩, ⟨"§ 22, stk. 3", "22", 2⟩, ⟨"§ 22, stk. 4", "22", 2⟩, ⟨"§ 23", "21", 0⟩, ⟨"§ 25", "22", 2⟩, ⟨"§ 28", "14", 0⟩, ⟨"§ 30", "19", 0⟩, ⟨"§ 32", "19", 2⟩, ⟨"§ 33, stk. 2", "33", 1⟩, ⟨"§ 33, stk. 3", "33", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200093905
