import DkLaw.Basic

namespace DkLaw.D.B20260024805
open DkLaw

def law : Law :=
  ⟨"B20260024805", "/eli/lta/2026/248", "BEKH",
   "Bekendtgørelse om forretningsorden for Udlændingenævnet", "Udlændingenævnets forretningsorden",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ .leaf)) "26" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 6, []⟩ .leaf) "29" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 1, []⟩ .leaf)))) "31" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "32" ⟨"active", 3, []⟩ .leaf) "33" ⟨"active", 5, []⟩ (.node .leaf "34" ⟨"active", 2, []⟩ .leaf)) "35" ⟨"active", 1, []⟩ (.node (.node .leaf "36" ⟨"active", 7, []⟩ .leaf) "37" ⟨"active", 1, []⟩ .leaf)) "38" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "39" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf) "40" ⟨"active", 1, []⟩ (.node (.node .leaf "41" ⟨"active", 2, []⟩ .leaf) "42" ⟨"active", 1, []⟩ .leaf))) "43" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "44" ⟨"active", 4, []⟩ .leaf) "45" ⟨"active", 2, []⟩ .leaf) "46" ⟨"active", 1, []⟩ (.node (.node .leaf "47" ⟨"active", 1, []⟩ .leaf) "48" ⟨"active", 1, []⟩ .leaf)) "49" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "17", 0⟩, ⟨"§ 2", "47", 0⟩, ⟨"§ 3", "18", 0⟩, ⟨"§ 3", "21", 0⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 4", "22", 0⟩, ⟨"§ 10, stk. 1", "22", 1⟩, ⟨"§ 15", "26", 0⟩, ⟨"§ 15", "31", 0⟩, ⟨"§ 16", "8", 0⟩, ⟨"§ 17", "32", 0⟩, ⟨"§ 18", "7", 0⟩, ⟨"§ 19", "5", 0⟩, ⟨"§ 22", "17", 0⟩, ⟨"§ 28, stk. 4", "36", 2⟩, ⟨"§ 28, stk. 4", "36", 3⟩, ⟨"§ 32, stk. 3", "17", 0⟩, ⟨"§ 33, stk. 2", "9 h", 8⟩, ⟨"§ 33, stk. 3", "33", 1⟩, ⟨"§ 34, stk. 1", "17", 0⟩, ⟨"§ 34, stk. 1", "36", 0⟩, ⟨"§ 34, stk. 1", "47", 0⟩, ⟨"§ 36, stk. 2", "28", 2⟩, ⟨"§ 36, stk. 7", "36", 3⟩, ⟨"§ 38, stk. 1", "28", 4⟩, ⟨"§ 43, stk. 1", "43", 4⟩, ⟨"§ 44, stk. 3", "44", 1⟩, ⟨"§ 44, stk. 3", "44", 2⟩, ⟨"§ 47", "17", 0⟩, ⟨"§ 47", "28", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 33, stk. 2", "§ 9 h", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260024805
