import DkLaw.Basic

namespace DkLaw.D.B20260083105
open DkLaw

def law : Law :=
  ⟨"B20260083105", "/eli/lta/2026/831", "BEKH",
   "Bekendtgørelse om forsøg med frit valg af aktør", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 8, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node .leaf "18" ⟨"active", 4, []⟩ .leaf))) "19" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 3, []⟩ (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 2, []⟩ (.node .leaf "28" ⟨"active", 3, []⟩ .leaf)))) "29" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 1, []⟩ (.node (.node .leaf "32" ⟨"active", 5, []⟩ .leaf) "33" ⟨"active", 1, []⟩ .leaf)) "34" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 4, []⟩ .leaf) "37" ⟨"active", 2, []⟩ (.node .leaf "38" ⟨"active", 1, []⟩ .leaf))) "39" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "4" ⟨"active", 6, []⟩ .leaf) "40" ⟨"active", 1, []⟩ .leaf) "41" ⟨"active", 4, []⟩ (.node (.node .leaf "42" ⟨"active", 4, []⟩ .leaf) "43" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 7, []⟩ .leaf) "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "6", 0⟩, ⟨"§ 4, stk. 1", "10", 0⟩, ⟨"§ 4, stk. 2", "10", 0⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 6", "4", 1⟩, ⟨"§ 4, stk. 6", "4", 2⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 10", "13", 1⟩, ⟨"§ 11, stk. 3", "10", 0⟩, ⟨"§ 13, stk. 3", "11", 4⟩, ⟨"§ 14, stk. 5", "15", 1⟩, ⟨"§ 14, stk. 5", "15", 2⟩, ⟨"§ 14, stk. 5", "14", 3⟩, ⟨"§ 14, stk. 6", "10", 0⟩, ⟨"§ 14, stk. 7", "11", 4⟩, ⟨"§ 16", "15", 0⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 17, stk. 2", "16", 0⟩, ⟨"§ 18, stk. 2", "19", 3⟩, ⟨"§ 18, stk. 3", "5", 0⟩, ⟨"§ 19, stk. 1", "21", 2⟩, ⟨"§ 21, stk. 1", "109", 1⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 27, stk. 2", "27", 1⟩, ⟨"§ 35", "3", 2⟩, ⟨"§ 36, stk. 3", "19", 2⟩, ⟨"§ 37, stk. 1", "33", 0⟩, ⟨"§ 41, stk. 3", "41", 2⟩, ⟨"§ 41, stk. 4", "41", 2⟩, ⟨"§ 43", "1", 0⟩, ⟨"§ 43", "2", 0⟩, ⟨"§ 43", "3", 1⟩, ⟨"§ 43", "4", 0⟩, ⟨"§ 43", "42", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 21, stk. 1", "§ 109", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260083105
