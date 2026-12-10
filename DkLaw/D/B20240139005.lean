import DkLaw.Basic

namespace DkLaw.D.B20240139005
open DkLaw

def law : Law :=
  ⟨"B20240139005", "/eli/lta/2024/1390", "BEKH",
   "Bekendtgørelse om tilskud til skolefrugt og -grønt i skoleåret 2025-2026", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 5, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 4, []⟩ .leaf)) "22" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 3, []⟩ (.node .leaf "26" ⟨"active", 2, []⟩ .leaf)))) "27" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "30" ⟨"active", 2, []⟩ .leaf)) "31" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 1, []⟩ .leaf) "34" ⟨"active", 1, []⟩ (.node .leaf "35" ⟨"active", 1, []⟩ .leaf))) "36" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 3, []⟩ .leaf) "38" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 6, stk. 1", "5", 1⟩, ⟨"§ 6, stk. 2", "3", 0⟩, ⟨"§ 6, stk. 2", "5", 2⟩, ⟨"§ 8, stk. 1", "5", 2⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 3", "3", 0⟩, ⟨"§ 15, stk. 1", "11", 0⟩, ⟨"§ 15, stk. 1", "12", 0⟩, ⟨"§ 15, stk. 1", "11", 1⟩, ⟨"§ 15, stk. 4", "3", 0⟩, ⟨"§ 15, stk. 5", "31", 3⟩, ⟨"§ 15, stk. 5", "15", 1⟩, ⟨"§ 16, stk. 1", "3", 0⟩, ⟨"§ 16, stk. 1", "31", 3⟩, ⟨"§ 16, stk. 2", "10", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 18", "3", 0⟩, ⟨"§ 18", "6", 1⟩, ⟨"§ 19", "17", 0⟩, ⟨"§ 19", "10", 0⟩, ⟨"§ 19", "11", 0⟩, ⟨"§ 19", "15", 0⟩, ⟨"§ 19", "12", 0⟩, ⟨"§ 19", "14", 0⟩, ⟨"§ 20", "3", 0⟩, ⟨"§ 20", "16", 0⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 21, stk. 3", "3", 0⟩, ⟨"§ 21, stk. 3", "6", 2⟩, ⟨"§ 22, stk. 2", "3", 0⟩, ⟨"§ 22, stk. 2", "6", 1⟩, ⟨"§ 22, stk. 3", "6", 1⟩, ⟨"§ 26, stk. 1", "2", 2⟩, ⟨"§ 28", "27", 0⟩, ⟨"§ 29", "27", 0⟩, ⟨"§ 29", "28", 0⟩, ⟨"§ 30, stk. 2", "2", 2⟩, ⟨"§ 31, stk. 3", "31", 1⟩, ⟨"§ 31, stk. 3", "31", 2⟩, ⟨"§ 32", "31", 3⟩, ⟨"§ 33", "31", 1⟩, ⟨"§ 33", "12", 0⟩, ⟨"§ 33", "15", 0⟩, ⟨"§ 33", "16", 0⟩, ⟨"§ 34", "31", 1⟩, ⟨"§ 37, stk. 1", "5", 0⟩, ⟨"§ 37, stk. 1", "21", 0⟩, ⟨"§ 37, stk. 1", "22", 0⟩, ⟨"§ 37, stk. 1", "31", 0⟩, ⟨"§ 37, stk. 2", "6", 2⟩, ⟨"§ 37, stk. 2", "16", 0⟩, ⟨"§ 37, stk. 2", "22", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240139005
