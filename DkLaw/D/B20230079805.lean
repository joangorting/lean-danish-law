import DkLaw.Basic

namespace DkLaw.D.B20230079805
open DkLaw

def law : Law :=
  ⟨"B20230079805", "/eli/lta/2023/798", "BEKH",
   "Bekendtgørelse om indretning af byggepladser og lignende arbejdssteder i Grønland", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 5, []⟩ .leaf) "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "25" ⟨"active", 1, []⟩ .leaf)) "26" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 1, []⟩ .leaf)))) "31" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "32" ⟨"active", 2, []⟩ .leaf) "33" ⟨"active", 1, []⟩ (.node .leaf "34" ⟨"active", 2, []⟩ .leaf)) "35" ⟨"active", 2, []⟩ (.node (.node .leaf "36" ⟨"active", 2, []⟩ .leaf) "37" ⟨"active", 3, []⟩ .leaf)) "38" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "39" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf) "40" ⟨"active", 2, []⟩ (.node (.node .leaf "41" ⟨"active", 2, []⟩ .leaf) "42" ⟨"active", 1, []⟩ .leaf))) "43" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "44" ⟨"active", 3, []⟩ .leaf) "45" ⟨"active", 2, []⟩ .leaf) "46" ⟨"active", 1, []⟩ (.node (.node .leaf "47" ⟨"active", 1, []⟩ .leaf) "48" ⟨"active", 4, []⟩ .leaf)) "49" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 20, stk. 1", "22", 2⟩, ⟨"§ 20, stk. 2", "23", 0⟩, ⟨"§ 21, stk. 1", "23", 0⟩, ⟨"§ 21, stk. 4", "21", 3⟩, ⟨"§ 21, stk. 4", "21", 1⟩, ⟨"§ 21, stk. 5", "22", 0⟩, ⟨"§ 21, stk. 5", "23", 0⟩, ⟨"§ 21, stk. 5", "21", 1⟩, ⟨"§ 21, stk. 5", "21", 2⟩, ⟨"§ 21, stk. 5", "21", 3⟩, ⟨"§ 21, stk. 5", "21", 4⟩, ⟨"§ 22, stk. 1", "20", 0⟩, ⟨"§ 30", "24", 0⟩, ⟨"§ 30", "25", 0⟩, ⟨"§ 36, stk. 1", "1", 4⟩, ⟨"§ 48, stk. 3", "5", 0⟩, ⟨"§ 48, stk. 3", "45", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230079805
