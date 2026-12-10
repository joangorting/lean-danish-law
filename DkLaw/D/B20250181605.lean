import DkLaw.Basic

namespace DkLaw.D.B20250181605
open DkLaw

def law : Law :=
  ⟨"B20250181605", "/eli/lta/2025/1816", "BEKH",
   "Bekendtgørelse om administration af projekttilskud m.v. på Kulturministeriets område", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node .leaf "12" ⟨"active", 6, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 8, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)) "20" ⟨"active", 6, []⟩ (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 2, []⟩ .leaf)))) "24" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "26" ⟨"active", 3, []⟩ (.node .leaf "27" ⟨"active", 1, []⟩ .leaf)) "28" ⟨"active", 3, []⟩ (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "30" ⟨"active", 6, []⟩ .leaf))) "31" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 5, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 6, stk. 3", "8", 0⟩, ⟨"§ 7, stk. 5", "7", 1⟩, ⟨"§ 7, stk. 5", "7", 2⟩, ⟨"§ 7, stk. 5", "7", 3⟩, ⟨"§ 7, stk. 5", "7", 4⟩, ⟨"§ 8", "2", 0⟩, ⟨"§ 8", "6", 3⟩, ⟨"§ 11, stk. 1", "6", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 12, stk. 1", "6", 1⟩, ⟨"§ 12, stk. 1", "6", 2⟩, ⟨"§ 12, stk. 6", "6", 1⟩, ⟨"§ 12, stk. 6", "6", 2⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 4", "14", 1⟩, ⟨"§ 14, stk. 4", "14", 3⟩, ⟨"§ 14, stk. 5", "16", 0⟩, ⟨"§ 14, stk. 7", "14", 2⟩, ⟨"§ 14, stk. 7", "14", 5⟩, ⟨"§ 14, stk. 7", "14", 6⟩, ⟨"§ 14, stk. 8", "20", 0⟩, ⟨"§ 14, stk. 8", "27", 0⟩, ⟨"§ 14, stk. 8", "14", 2⟩, ⟨"§ 14, stk. 8", "14", 5⟩, ⟨"§ 14, stk. 8", "14", 6⟩, ⟨"§ 16", "14", 5⟩, ⟨"§ 16", "15", 0⟩, ⟨"§ 20, stk. 2", "14", 5⟩, ⟨"§ 20, stk. 2", "15", 0⟩, ⟨"§ 20, stk. 4", "21", 0⟩, ⟨"§ 20, stk. 5", "20", 1⟩, ⟨"§ 21", "17", 0⟩, ⟨"§ 22", "14", 0⟩, ⟨"§ 22", "20", 3⟩, ⟨"§ 26, stk. 2", "23", 1⟩, ⟨"§ 28, stk. 1", "6", 0⟩, ⟨"§ 28, stk. 1", "11", 3⟩, ⟨"§ 28, stk. 1", "14", 0⟩, ⟨"§ 28, stk. 1", "27", 0⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 28, stk. 3", "28", 1⟩, ⟨"§ 30, stk. 3", "30", 1⟩, ⟨"§ 30, stk. 3", "30", 2⟩, ⟨"§ 30, stk. 4", "30", 1⟩, ⟨"§ 30, stk. 4", "30", 2⟩, ⟨"§ 30, stk. 5", "30", 1⟩, ⟨"§ 30, stk. 5", "30", 2⟩, ⟨"§ 30, stk. 5", "30", 3⟩, ⟨"§ 30, stk. 5", "30", 4⟩, ⟨"§ 31, stk. 3", "31", 2⟩, ⟨"§ 32, stk. 4", "14", 0⟩, ⟨"§ 32, stk. 4", "19", 0⟩, ⟨"§ 32, stk. 4", "20", 0⟩, ⟨"§ 32, stk. 5", "31", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250181605
