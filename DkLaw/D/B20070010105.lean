import DkLaw.Basic

namespace DkLaw.D.B20070010105
open DkLaw

def law : Law :=
  ⟨"B20070010105", "/eli/lta/2007/101", "BEKH",
   "Bekendtgørelse om ansættelsesvilkår for tjenestemandslignende ansatte ved institutioner for erhvervsrettet uddannelse og kostafdelinger", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 7, []⟩ .leaf) "16" ⟨"active", 4, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 1, []⟩ .leaf)) "22" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 3, []⟩ (.node .leaf "26" ⟨"active", 11, []⟩ .leaf)))) "27" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 6, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "30" ⟨"active", 2, []⟩ .leaf)) "31" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 3, []⟩ .leaf) "33" ⟨"active", 3, []⟩ .leaf) "34" ⟨"active", 4, []⟩ (.node .leaf "35" ⟨"active", 1, []⟩ .leaf))) "36" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 3, []⟩ .leaf) "38" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 8, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 4, stk. 5", "4", 4⟩, ⟨"§ 5, stk. 2", "21", 0⟩, ⟨"§ 5, stk. 2", "22", 1⟩, ⟨"§ 12", "28", 0⟩, ⟨"§ 12", "29", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 16, stk. 4", "18", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18, stk. 1", "14", 0⟩, ⟨"§ 18, stk. 1", "16", 0⟩, ⟨"§ 22, stk. 3", "22", 2⟩, ⟨"§ 22, stk. 6", "22", 1⟩, ⟨"§ 22, stk. 6", "22", 2⟩, ⟨"§ 22, stk. 6", "22", 3⟩, ⟨"§ 24, stk. 1", "22", 5⟩, ⟨"§ 24, stk. 1", "14", 0⟩, ⟨"§ 24, stk. 1", "16", 0⟩, ⟨"§ 26, stk. 1", "28", 0⟩, ⟨"§ 26, stk. 2", "32", 2⟩, ⟨"§ 26, stk. 3", "32", 0⟩, ⟨"§ 26, stk. 3", "26", 1⟩, ⟨"§ 26, stk. 11", "15", 6⟩, ⟨"§ 27", "25", 0⟩, ⟨"§ 27", "26", 0⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 29, stk. 1", "8", 3⟩, ⟨"§ 30, stk. 2", "30", 1⟩, ⟨"§ 32, stk. 2", "26", 1⟩, ⟨"§ 32, stk. 2", "14", 1⟩, ⟨"§ 32, stk. 2", "14", 2⟩, ⟨"§ 32, stk. 2", "11", 2⟩, ⟨"§ 32, stk. 3", "26", 3⟩, ⟨"§ 33, stk. 2", "33", 1⟩, ⟨"§ 34, stk. 3", "34", 1⟩, ⟨"§ 34, stk. 4", "33", 1⟩, ⟨"§ 35", "33", 0⟩, ⟨"§ 35", "34", 0⟩, ⟨"§ 38, stk. 3", "4", 0⟩, ⟨"§ 38, stk. 3", "8", 0⟩, ⟨"§ 38, stk. 3", "28", 0⟩, ⟨"§ 38, stk. 3", "23", 0⟩, ⟨"§ 38, stk. 3", "24", 0⟩, ⟨"§ 38, stk. 3", "31", 0⟩, ⟨"§ 38, stk. 3", "36", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 32, stk. 2", "§ 11, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070010105
