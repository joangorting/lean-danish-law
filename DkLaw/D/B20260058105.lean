import DkLaw.Basic

namespace DkLaw.D.B20260058105
open DkLaw

def law : Law :=
  ⟨"B20260058105", "/eli/lta/2026/581", "BEKH",
   "Bekendtgørelse om arbejde med stoffer og materialer (kemiske agenser)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 3, []⟩ .leaf)) "2" ⟨"active", 4, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 6, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 1", "10", 0⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 2", "6", 0⟩, ⟨"§ 9, stk. 2", "5", 0⟩, ⟨"§ 9, stk. 2", "12", 0⟩, ⟨"§ 10", "6", 0⟩, ⟨"§ 12", "6", 0⟩, ⟨"§ 12", "13", 0⟩, ⟨"§ 12", "15", 0⟩, ⟨"§ 12", "17", 1⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 16", "9", 2⟩, ⟨"§ 16", "14", 0⟩, ⟨"§ 16", "15", 0⟩, ⟨"§ 17, stk. 1", "6", 0⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 22", "20", 0⟩, ⟨"§ 23, stk. 1", "2", 2⟩, ⟨"§ 23, stk. 1", "6", 0⟩, ⟨"§ 24, stk. 1", "4", 2⟩, ⟨"§ 25", "6", 0⟩, ⟨"§ 29, stk. 1", "5", 1⟩, ⟨"§ 29, stk. 1", "5", 2⟩, ⟨"§ 29, stk. 1", "5", 3⟩, ⟨"§ 29, stk. 1", "5", 4⟩, ⟨"§ 29, stk. 1", "6", 0⟩, ⟨"§ 29, stk. 1", "8", 0⟩, ⟨"§ 29, stk. 1", "9", 1⟩, ⟨"§ 29, stk. 1", "12", 0⟩, ⟨"§ 29, stk. 1", "25", 0⟩, ⟨"§ 29, stk. 2", "5", 1⟩, ⟨"§ 29, stk. 2", "5", 2⟩, ⟨"§ 29, stk. 2", "5", 3⟩, ⟨"§ 29, stk. 2", "5", 4⟩, ⟨"§ 29, stk. 2", "6", 0⟩, ⟨"§ 29, stk. 2", "8", 0⟩, ⟨"§ 29, stk. 2", "9", 1⟩, ⟨"§ 29, stk. 2", "12", 0⟩, ⟨"§ 29, stk. 2", "25", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 24, stk. 1", "§ 4, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260058105
