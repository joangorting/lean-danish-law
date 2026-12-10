import DkLaw.Basic

namespace DkLaw.D.B20250140205
open DkLaw

def law : Law :=
  ⟨"B20250140205", "/eli/lta/2025/1402", "BEKH",
   "Bekendtgørelse om oprindelsesgarantier for elektricitet, gas, fjernvarme og fjernkøling fra vedvarende energikilder", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 9, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node .leaf "19" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 2, []⟩ .leaf)))) "23" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "25" ⟨"active", 4, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 3, []⟩ (.node (.node .leaf "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))) "30" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "3", 0⟩, ⟨"§ 6, stk. 1", "27", 3⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 9", "3", 1⟩, ⟨"§ 10, stk. 1", "3", 2⟩, ⟨"§ 10, stk. 2", "4", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 11", "7", 1⟩, ⟨"§ 11", "7", 2⟩, ⟨"§ 12, stk. 1", "22", 0⟩, ⟨"§ 13", "22", 0⟩, ⟨"§ 14, stk. 2", "14", 3⟩, ⟨"§ 14, stk. 4", "14", 3⟩, ⟨"§ 14, stk. 7", "16", 3⟩, ⟨"§ 14, stk. 8", "3", 1⟩, ⟨"§ 16, stk. 4", "16", 3⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 2⟩, ⟨"§ 19, stk. 2", "17", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 22, stk. 2", "27", 0⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 23, stk. 2", "2", 2⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 27, stk. 2", "27", 1⟩, ⟨"§ 27, stk. 3", "27", 1⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 29, stk. 1", "23", 2⟩, ⟨"§ 30, stk. 3", "4", 0⟩, ⟨"§ 30, stk. 4", "21", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 23, stk. 2", "§ 2, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250140205
