import DkLaw.Basic

namespace DkLaw.D.B20260081205
open DkLaw

def law : Law :=
  ⟨"B20260081205", "/eli/lta/2026/812", "BEKH",
   "Bekendtgørelse om ansøgningspuljen til kommunernes etablering af lokalplejehjem", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 3, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 3, []⟩ (.node .leaf "21" ⟨"active", 1, []⟩ .leaf)) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "24" ⟨"active", 4, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)))) "26" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 1, []⟩ (.node .leaf "34" ⟨"active", 2, []⟩ .leaf))) "35" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "36" ⟨"active", 1, []⟩ .leaf) "37" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 6, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "18", 0⟩, ⟨"§ 13", "11", 0⟩, ⟨"§ 13", "12", 0⟩, ⟨"§ 15, stk. 2", "35", 1⟩, ⟨"§ 15, stk. 2", "34", 1⟩, ⟨"§ 23, stk. 3", "23", 1⟩, ⟨"§ 27", "19", 0⟩, ⟨"§ 27", "20", 0⟩, ⟨"§ 32", "34", 0⟩, ⟨"§ 32", "36", 0⟩, ⟨"§ 35", "34", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260081205
