import DkLaw.Basic

namespace DkLaw.D.A20240061230
open DkLaw

def law : Law :=
  ⟨"A20240061230", "/eli/lta/2024/612", "LOVH",
   "Lov om rørført transport af CO2", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 5, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 5, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 1, []⟩ .leaf)) "22" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 6, []⟩ .leaf) "25" ⟨"active", 3, []⟩ (.node .leaf "26" ⟨"active", 7, []⟩ .leaf)))) "27" ⟨"active", 5, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "30" ⟨"active", 5, []⟩ .leaf)) "31" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 3, []⟩ .leaf) "33" ⟨"active", 1, []⟩ .leaf) "34" ⟨"active", 1, []⟩ (.node .leaf "35" ⟨"active", 1, []⟩ .leaf))) "36" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 1, []⟩ .leaf) "38" ⟨"active", 1, []⟩ .leaf) "39" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "20", 0⟩, ⟨"§ 4, stk. 2", "21", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 1", "4", 1⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 6, stk. 5", "6", 4⟩, ⟨"§ 10, stk. 1", "9", 2⟩, ⟨"§ 10, stk. 3", "9", 2⟩, ⟨"§ 10, stk. 3", "9", 3⟩, ⟨"§ 10, stk. 3", "9", 4⟩, ⟨"§ 12, stk. 5", "12", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 24, stk. 4", "24", 3⟩, ⟨"§ 24, stk. 5", "24", 3⟩, ⟨"§ 25, stk. 2", "5", 0⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 26, stk. 1", "25", 0⟩, ⟨"§ 26, stk. 1", "27", 0⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 26, stk. 3", "26", 1⟩, ⟨"§ 26, stk. 3", "26", 2⟩, ⟨"§ 26, stk. 5", "25", 0⟩, ⟨"§ 26, stk. 5", "26", 1⟩, ⟨"§ 26, stk. 5", "26", 2⟩, ⟨"§ 26, stk. 5", "26", 3⟩, ⟨"§ 26, stk. 5", "26", 4⟩, ⟨"§ 26, stk. 6", "26", 5⟩, ⟨"§ 26, stk. 7", "25", 1⟩, ⟨"§ 29, stk. 1", "28", 0⟩, ⟨"§ 29, stk. 2", "29", 1⟩, ⟨"§ 29, stk. 3", "29", 2⟩, ⟨"§ 31, stk. 1", "30", 1⟩, ⟨"§ 31, stk. 2", "30", 0⟩, ⟨"§ 32, stk. 1", "4", 1⟩, ⟨"§ 32, stk. 1", "14", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240061230
