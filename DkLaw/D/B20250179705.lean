import DkLaw.Basic

namespace DkLaw.D.B20250179705
open DkLaw

def law : Law :=
  ⟨"B20250179705", "/eli/lta/2025/1797", "BEKH",
   "Bekendtgørelse om eftervederlag og pension til medlemmer af Folketinget", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 6, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 6, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "4", 2⟩, ⟨"§ 4, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 2", "3", 0⟩, ⟨"§ 4, stk. 2", "109", 3⟩, ⟨"§ 4, stk. 4", "3", 0⟩, ⟨"§ 4, stk. 4", "109", 3⟩, ⟨"§ 4, stk. 5", "4", 4⟩, ⟨"§ 7, stk. 1", "8", 2⟩, ⟨"§ 8, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 2", "7", 0⟩, ⟨"§ 8, stk. 2", "119 e", 7⟩, ⟨"§ 8, stk. 4", "7", 0⟩, ⟨"§ 8, stk. 5", "8", 4⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 12", "10", 2⟩, ⟨"§ 12", "10", 3⟩, ⟨"§ 14", "9", 0⟩, ⟨"§ 14", "13", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 2", "§ 109", "missing_para"⟩, ⟨"§ 4, stk. 4", "§ 109", "missing_para"⟩, ⟨"§ 8, stk. 2", "§ 119 e", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250179705
