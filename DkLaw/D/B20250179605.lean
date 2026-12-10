import DkLaw.Basic

namespace DkLaw.D.B20250179605
open DkLaw

def law : Law :=
  ⟨"B20250179605", "/eli/lta/2025/1796", "BEKH",
   "Bekendtgørelse om vederlæggelse af ministre m.v.", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 3, []⟩ .leaf)) "23" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 2, []⟩ (.node .leaf "27" ⟨"active", 1, []⟩ .leaf)))) "28" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 4, []⟩ (.node .leaf "31" ⟨"active", 2, []⟩ .leaf)) "32" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 5, []⟩ .leaf) "34" ⟨"active", 1, []⟩ .leaf) "35" ⟨"active", 1, []⟩ (.node .leaf "36" ⟨"active", 2, []⟩ .leaf))) "37" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "38" ⟨"active", 2, []⟩ .leaf) "39" ⟨"active", 5, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "40" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 11", "9", 0⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 20", "18", 0⟩, ⟨"§ 20", "19", 0⟩, ⟨"§ 22, stk. 3", "23", 0⟩, ⟨"§ 24, stk. 1", "23", 0⟩, ⟨"§ 24, stk. 2", "23", 0⟩, ⟨"§ 25", "22", 3⟩, ⟨"§ 28, stk. 2", "30", 2⟩, ⟨"§ 33, stk. 1", "29", 0⟩, ⟨"§ 39, stk. 2", "39", 1⟩, ⟨"§ 39, stk. 4", "39", 1⟩, ⟨"§ 39, stk. 4", "39", 3⟩, ⟨"§ 39, stk. 5", "39", 1⟩, ⟨"§ 39, stk. 5", "39", 3⟩, ⟨"§ 40, stk. 3", "26", 2⟩, ⟨"§ 40, stk. 4", "39", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250179605
