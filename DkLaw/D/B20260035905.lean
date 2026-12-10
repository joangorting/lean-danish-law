import DkLaw.Basic

namespace DkLaw.D.B20260035905
open DkLaw

def law : Law :=
  ⟨"B20260035905", "/eli/lta/2026/359", "BEKH",
   "Bekendtgørelse om ansøgningspuljen til handicaporganisationer og -foreninger på det sociale område (ULHAN)", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 2, []⟩ .leaf)) "24" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "25" ⟨"active", 3, []⟩ .leaf) "26" ⟨"active", 5, []⟩ .leaf) "27" ⟨"active", 2, []⟩ (.node .leaf "28" ⟨"active", 1, []⟩ .leaf)))) "29" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 3, []⟩ .leaf) "31" ⟨"active", 2, []⟩ (.node (.node .leaf "32" ⟨"active", 3, []⟩ .leaf) "33" ⟨"active", 3, []⟩ .leaf)) "34" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 1, []⟩ .leaf) "37" ⟨"active", 1, []⟩ (.node .leaf "38" ⟨"active", 1, []⟩ .leaf))) "39" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "40" ⟨"active", 2, []⟩ .leaf) "41" ⟨"active", 1, []⟩ (.node (.node .leaf "42" ⟨"active", 1, []⟩ .leaf) "43" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "7", 0⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 7", "8", 0⟩, ⟨"§ 8, stk. 2", "6", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 8, stk. 5", "8", 2⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 14", "15", 0⟩, ⟨"§ 14", "16", 0⟩, ⟨"§ 15, stk. 1", "8", 2⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 20, stk. 2", "41", 1⟩, ⟨"§ 20, stk. 2", "40", 1⟩, ⟨"§ 27, stk. 1", "24", 0⟩, ⟨"§ 27, stk. 1", "25", 0⟩, ⟨"§ 34, stk. 2", "33", 0⟩, ⟨"§ 38", "40", 0⟩, ⟨"§ 38", "42", 0⟩, ⟨"§ 41", "40", 1⟩, ⟨"§ 42", "41", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260035905
