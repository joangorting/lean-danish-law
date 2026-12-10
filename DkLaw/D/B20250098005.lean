import DkLaw.Basic

namespace DkLaw.D.B20250098005
open DkLaw

def law : Law :=
  ⟨"B20250098005", "/eli/lta/2025/980", "BEKH",
   "Bekendtgørelse om voksenansvar for anbragte børn og unge", "Voksenansvarsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 5, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 5, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf)) "19" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 4, []⟩ .leaf))) "21" ⟨"active", 7, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 6, []⟩ .leaf) "23" ⟨"active", 4, []⟩ (.node .leaf "24" ⟨"active", 3, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 7, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 8, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 5", "3", 1⟩, ⟨"§ 3, stk. 5", "3", 2⟩, ⟨"§ 3, stk. 5", "3", 3⟩, ⟨"§ 3, stk. 5", "3", 4⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 9, stk. 5", "9", 1⟩, ⟨"§ 9, stk. 5", "9", 2⟩, ⟨"§ 9, stk. 5", "9", 3⟩, ⟨"§ 9, stk. 5", "9", 4⟩, ⟨"§ 9, stk. 6", "9", 1⟩, ⟨"§ 9, stk. 6", "9", 2⟩, ⟨"§ 9, stk. 6", "9", 3⟩, ⟨"§ 9, stk. 6", "9", 4⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 13, stk. 3", "62", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 19, stk. 2", "11", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 21, stk. 4", "21", 3⟩, ⟨"§ 21, stk. 7", "21", 6⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 22, stk. 3", "22", 1⟩, ⟨"§ 23, stk. 2", "23", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 13, stk. 3", "§ 62", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250098005
