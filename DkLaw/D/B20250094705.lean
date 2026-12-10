import DkLaw.Basic

namespace DkLaw.D.B20250094705
open DkLaw

def law : Law :=
  ⟨"B20250094705", "/eli/lta/2025/947", "BEKH",
   "Bekendtgørelse om medlemskab af en a-kasse", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 6, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 8, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 6, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "5", 2⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 6, stk. 3", "41", 1⟩, ⟨"§ 6, stk. 3", "1", 0⟩, ⟨"§ 6, stk. 3", "2", 0⟩, ⟨"§ 6, stk. 3", "3", 0⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 4", "4", 0⟩, ⟨"§ 6, stk. 4", "7", 0⟩, ⟨"§ 6, stk. 4", "8", 1⟩, ⟨"§ 6, stk. 4", "8", 2⟩, ⟨"§ 6, stk. 4", "8", 4⟩, ⟨"§ 6, stk. 4", "8", 5⟩, ⟨"§ 6, stk. 4", "10", 0⟩, ⟨"§ 6, stk. 4", "13", 0⟩, ⟨"§ 7, stk. 2", "4", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 2", "7", 0⟩, ⟨"§ 10, stk. 2", "7", 0⟩, ⟨"§ 14", "15", 0⟩, ⟨"§ 14", "18", 0⟩, ⟨"§ 16, stk. 3", "16", 4⟩, ⟨"§ 16, stk. 3", "16", 5⟩, ⟨"§ 16, stk. 3", "16", 6⟩, ⟨"§ 16, stk. 8", "16", 4⟩, ⟨"§ 16, stk. 8", "16", 5⟩, ⟨"§ 16, stk. 8", "16", 6⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 21, stk. 1", "20", 1⟩, ⟨"§ 21, stk. 2", "20", 1⟩, ⟨"§ 21, stk. 3", "20", 1⟩, ⟨"§ 21, stk. 4", "22", 0⟩, ⟨"§ 21, stk. 4", "23", 0⟩, ⟨"§ 22", "20", 1⟩, ⟨"§ 23, stk. 1", "22", 0⟩, ⟨"§ 23, stk. 2", "23", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 6, stk. 3", "§ 41", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250094705
