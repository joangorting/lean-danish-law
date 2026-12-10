import DkLaw.Basic

namespace DkLaw.D.B20240122605
open DkLaw

def law : Law :=
  ⟨"B20240122605", "/eli/lta/2024/1226", "BEKH",
   "Bekendtgørelse om overvågning og kontrol for salmonella i grisekød samt bekæmpelse af salmonellose hos grise", "Grisebekendtgørelsen",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 3, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 4, []⟩ .leaf) "24" ⟨"active", 3, []⟩ (.node .leaf "25" ⟨"active", 3, []⟩ .leaf)))) "26" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "30" ⟨"active", 1, []⟩ (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "32" ⟨"active", 5, []⟩ (.node .leaf "33" ⟨"active", 1, []⟩ .leaf))) "34" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "35" ⟨"active", 2, []⟩ .leaf) "36" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 10, stk. 2", "15", 0⟩, ⟨"§ 11, stk. 1", "15", 0⟩, ⟨"§ 11, stk. 3", "14", 0⟩, ⟨"§ 16", "15", 0⟩, ⟨"§ 17", "15", 0⟩, ⟨"§ 21, stk. 1", "25", 3⟩, ⟨"§ 23, stk. 2", "24", 0⟩, ⟨"§ 23, stk. 3", "25", 0⟩, ⟨"§ 23, stk. 3", "24", 0⟩, ⟨"§ 23, stk. 4", "24", 0⟩, ⟨"§ 24, stk. 1", "23", 0⟩, ⟨"§ 26, stk. 1", "25", 0⟩, ⟨"§ 27, stk. 1", "25", 0⟩, ⟨"§ 27, stk. 2", "25", 3⟩, ⟨"§ 30", "25", 0⟩, ⟨"§ 32, stk. 2", "32", 1⟩, ⟨"§ 32, stk. 3", "15", 0⟩, ⟨"§ 35, stk. 1", "5", 0⟩, ⟨"§ 35, stk. 1", "7", 0⟩, ⟨"§ 35, stk. 1", "14", 0⟩, ⟨"§ 35, stk. 1", "17", 0⟩, ⟨"§ 35, stk. 1", "24", 0⟩, ⟨"§ 35, stk. 1", "25", 3⟩, ⟨"§ 35, stk. 1", "26", 0⟩, ⟨"§ 35, stk. 1", "27", 2⟩, ⟨"§ 35, stk. 1", "28", 0⟩, ⟨"§ 35, stk. 1", "31", 0⟩, ⟨"§ 35, stk. 1", "32", 1⟩, ⟨"§ 35, stk. 1", "32", 2⟩, ⟨"§ 35, stk. 1", "32", 3⟩, ⟨"§ 35, stk. 1", "32", 4⟩, ⟨"§ 35, stk. 1", "33", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240122605
