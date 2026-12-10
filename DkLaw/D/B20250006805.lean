import DkLaw.Basic

namespace DkLaw.D.B20250006805
open DkLaw

def law : Law :=
  ⟨"B20250006805", "/eli/lta/2025/68", "BEKH",
   "Bekendtgørelse om ansøgningspuljen til handicaporganisationer og -foreninger på det sociale område (ULHAN)", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf))) "19" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 5, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 2, []⟩ .leaf)) "24" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "26" ⟨"active", 3, []⟩ .leaf) "27" ⟨"active", 3, []⟩ (.node .leaf "28" ⟨"active", 3, []⟩ .leaf)))) "29" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 5, []⟩ .leaf) "31" ⟨"active", 2, []⟩ (.node (.node .leaf "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 2, []⟩ .leaf)) "34" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "35" ⟨"active", 2, []⟩ .leaf) "36" ⟨"active", 1, []⟩ .leaf) "37" ⟨"active", 1, []⟩ (.node .leaf "38" ⟨"active", 2, []⟩ .leaf))) "39" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "40" ⟨"active", 1, []⟩ .leaf) "41" ⟨"active", 2, []⟩ (.node .leaf "42" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "7", 0⟩, ⟨"§ 2, stk. 2", "6", 1⟩, ⟨"§ 2, stk. 2", "6", 2⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 7", "8", 0⟩, ⟨"§ 8, stk. 2", "6", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 8, stk. 5", "8", 2⟩, ⟨"§ 15, stk. 2", "39", 0⟩, ⟨"§ 21, stk. 1", "18", 0⟩, ⟨"§ 21, stk. 1", "19", 0⟩, ⟨"§ 28, stk. 2", "27", 0⟩, ⟨"§ 31, stk. 1", "26", 0⟩, ⟨"§ 31, stk. 1", "27", 0⟩, ⟨"§ 37", "39", 0⟩, ⟨"§ 37", "41", 0⟩, ⟨"§ 40", "39", 1⟩, ⟨"§ 41, stk. 1", "40", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250006805
