import DkLaw.Basic

namespace DkLaw.D.B20250117805
open DkLaw

def law : Law :=
  ⟨"B20250117805", "/eli/lta/2025/1178", "BEKH",
   "Bekendtgørelse om ansøgningspuljen til efteruddannelse af personale på delvist lukkede institutioner og afdelinger for udsatte børn og unge", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 8, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)) "23" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 3, []⟩ .leaf) "26" ⟨"active", 3, []⟩ (.node .leaf "27" ⟨"active", 4, []⟩ .leaf)))) "28" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 3, []⟩ (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "32" ⟨"active", 3, []⟩ .leaf)) "33" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "35" ⟨"active", 3, []⟩ .leaf) "36" ⟨"active", 1, []⟩ (.node .leaf "37" ⟨"active", 1, []⟩ .leaf))) "38" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "39" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf) "40" ⟨"active", 1, []⟩ (.node .leaf "41" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "15", 0⟩, ⟨"§ 8", "7", 1⟩, ⟨"§ 16", "14", 0⟩, ⟨"§ 16", "15", 0⟩, ⟨"§ 18, stk. 2", "39", 0⟩, ⟨"§ 18, stk. 2", "38", 1⟩, ⟨"§ 26, stk. 3", "26", 1⟩, ⟨"§ 30, stk. 1", "22", 0⟩, ⟨"§ 30, stk. 1", "23", 0⟩, ⟨"§ 30, stk. 2", "30", 1⟩, ⟨"§ 36", "38", 0⟩, ⟨"§ 36", "40", 0⟩, ⟨"§ 39", "38", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250117805
