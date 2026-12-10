import DkLaw.Basic

namespace DkLaw.D.B20250165205
open DkLaw

def law : Law :=
  ⟨"B20250165205", "/eli/lta/2025/1652", "BEKH",
   "Bekendtgørelse om grunduddannelse og efteruddannelse af syns- og omsynsmedarbejdere", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 1, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 2, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)))) "26" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "30" ⟨"active", 1, []⟩ (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "32" ⟨"active", 1, []⟩ (.node .leaf "33" ⟨"active", 1, []⟩ .leaf))) "34" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 14, stk. 1", "21", 0⟩, ⟨"§ 23", "22", 0⟩, ⟨"§ 23", "28", 0⟩, ⟨"§ 25", "23", 0⟩, ⟨"§ 25", "41", 1⟩, ⟨"§ 25", "41", 2⟩, ⟨"§ 25", "41", 3⟩, ⟨"§ 25", "41", 4⟩, ⟨"§ 25", "41", 5⟩, ⟨"§ 26, stk. 2", "23", 0⟩, ⟨"§ 26, stk. 2", "28", 3⟩, ⟨"§ 26, stk. 3", "26", 1⟩, ⟨"§ 27, stk. 1", "3", 0⟩, ⟨"§ 27, stk. 1", "7", 0⟩, ⟨"§ 27, stk. 1", "15", 0⟩, ⟨"§ 27, stk. 1", "18", 0⟩, ⟨"§ 28, stk. 3", "28", 2⟩, ⟨"§ 31, stk. 1", "23", 0⟩, ⟨"§ 33", "25", 0⟩, ⟨"§ 33", "26", 0⟩, ⟨"§ 33", "27", 1⟩, ⟨"§ 33", "31", 2⟩, ⟨"§ 33", "32", 0⟩, ⟨"§ 34", "28", 3⟩, ⟨"§ 36, stk. 2", "25", 0⟩, ⟨"§ 36, stk. 2", "27", 0⟩, ⟨"§ 36, stk. 2", "29", 0⟩, ⟨"§ 36, stk. 2", "30", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 25", "§ 41", "missing_para"⟩, ⟨"§ 25", "§ 41", "missing_para"⟩, ⟨"§ 25", "§ 41", "missing_para"⟩, ⟨"§ 25", "§ 41", "missing_para"⟩, ⟨"§ 25", "§ 41", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250165205
