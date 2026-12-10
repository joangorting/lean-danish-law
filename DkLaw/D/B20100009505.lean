import DkLaw.Basic

namespace DkLaw.D.B20100009505
open DkLaw

def law : Law :=
  ⟨"B20100009505", "/eli/lta/2010/95", "BEKH",
   "Bekendtgørelse om miljøbetinget tilskud", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 5, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 4, []⟩ .leaf)) "23" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 1, []⟩ (.node .leaf "27" ⟨"active", 2, []⟩ .leaf)))) "28" ⟨"active", 5, []⟩ (.node (.node (.node (.node (.node .leaf "29" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 1, []⟩ (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "32" ⟨"active", 4, []⟩ .leaf)) "33" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 1, []⟩ (.node .leaf "37" ⟨"active", 1, []⟩ .leaf))) "38" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "39" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf) "40" ⟨"active", 3, []⟩ (.node .leaf "41" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 10, stk. 2", "30", 0⟩, ⟨"§ 11, stk. 1", "12", 1⟩, ⟨"§ 11, stk. 1", "12", 2⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 14, stk. 1", "12", 1⟩, ⟨"§ 14, stk. 1", "12", 2⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 18, stk. 1", "29", 0⟩, ⟨"§ 18, stk. 4", "13", 0⟩, ⟨"§ 18, stk. 4", "22", 0⟩, ⟨"§ 18, stk. 5", "18", 1⟩, ⟨"§ 20, stk. 2", "12", 1⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 20, stk. 4", "20", 2⟩, ⟨"§ 22, stk. 1", "29", 3⟩, ⟨"§ 22, stk. 3", "22", 2⟩, ⟨"§ 22, stk. 4", "22", 2⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 25", "29", 3⟩, ⟨"§ 26", "22", 0⟩, ⟨"§ 27, stk. 2", "29", 3⟩, ⟨"§ 28, stk. 5", "28", 4⟩, ⟨"§ 29, stk. 3", "22", 0⟩, ⟨"§ 29, stk. 3", "29", 2⟩, ⟨"§ 31, stk. 2", "22", 2⟩, ⟨"§ 32, stk. 1", "31", 0⟩, ⟨"§ 32, stk. 1", "16", 0⟩, ⟨"§ 32, stk. 1", "17", 0⟩, ⟨"§ 32, stk. 1", "18", 1⟩, ⟨"§ 32, stk. 2", "18", 1⟩, ⟨"§ 32, stk. 3", "18", 2⟩, ⟨"§ 32, stk. 3", "18", 3⟩, ⟨"§ 32, stk. 3", "19", 0⟩, ⟨"§ 32, stk. 4", "32", 1⟩, ⟨"§ 32, stk. 4", "32", 3⟩, ⟨"§ 33, stk. 2", "37", 0⟩, ⟨"§ 33, stk. 2", "33", 1⟩, ⟨"§ 33, stk. 3", "33", 1⟩, ⟨"§ 35", "22", 0⟩, ⟨"§ 36", "20", 0⟩, ⟨"§ 38, stk. 3", "38", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100009505
