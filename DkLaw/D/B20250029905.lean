import DkLaw.Basic

namespace DkLaw.D.B20250029905
open DkLaw

def law : Law :=
  ⟨"B20250029905", "/eli/lta/2025/299", "BEKH",
   "Bekendtgørelse om udpegning af klynger og om administration af støtte under Klyngeprogrammet 2025-2028 fra Danmarks Erhvervsfremmebestyrelse", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 7, []⟩ .leaf))) "18" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 3, []⟩ (.node .leaf "21" ⟨"active", 2, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)))) "27" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "30" ⟨"active", 2, []⟩ .leaf)) "31" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 3, []⟩ .leaf) "33" ⟨"active", 1, []⟩ .leaf) "34" ⟨"active", 1, []⟩ (.node .leaf "35" ⟨"active", 1, []⟩ .leaf))) "36" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 2, []⟩ .leaf) "38" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "3", 0⟩, ⟨"§ 4, stk. 2", "8", 0⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 10", "23", 0⟩, ⟨"§ 10", "28", 0⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "30", 0⟩, ⟨"§ 16, stk. 2", "17", 0⟩, ⟨"§ 16, stk. 2", "20", 0⟩, ⟨"§ 20, stk. 1", "16", 0⟩, ⟨"§ 22", "18", 3⟩, ⟨"§ 23, stk. 1", "12", 1⟩, ⟨"§ 23, stk. 3", "23", 1⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 29, stk. 1", "29", 4⟩, ⟨"§ 29, stk. 5", "28", 0⟩, ⟨"§ 32, stk. 1", "13", 1⟩, ⟨"§ 32, stk. 1", "10", 0⟩, ⟨"§ 32, stk. 2", "13", 1⟩, ⟨"§ 32, stk. 3", "33", 0⟩, ⟨"§ 36, stk. 1", "22", 3⟩, ⟨"§ 36, stk. 2", "36", 1⟩, ⟨"§ 37, stk. 2", "35", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 36, stk. 1", "§ 22, stk. 3", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250029905
