import DkLaw.Basic

namespace DkLaw.D.B20100009605
open DkLaw

def law : Law :=
  ⟨"B20100009605", "/eli/lta/2010/96", "BEKH",
   "Bekendtgørelse om tilskud til braklagte randzoner langs vandløb og søer", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 6, []⟩ .leaf) "16" ⟨"active", 3, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 4, []⟩ (.node .leaf "21" ⟨"active", 3, []⟩ .leaf)) "22" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 2, []⟩ .leaf)))) "27" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "30" ⟨"active", 3, []⟩ .leaf)) "31" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 1, []⟩ .leaf) "34" ⟨"active", 1, []⟩ (.node .leaf "35" ⟨"active", 1, []⟩ .leaf))) "36" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 1, []⟩ .leaf) "38" ⟨"active", 3, []⟩ .leaf) "39" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 2", "28", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 12, stk. 1", "13", 0⟩, ⟨"§ 12, stk. 1", "12", 2⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13", "15", 2⟩, ⟨"§ 13", "15", 3⟩, ⟨"§ 13", "15", 4⟩, ⟨"§ 13", "69", 0⟩, ⟨"§ 14, stk. 1", "27", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 15, stk. 4", "15", 2⟩, ⟨"§ 15, stk. 5", "15", 2⟩, ⟨"§ 15, stk. 5", "15", 3⟩, ⟨"§ 15, stk. 6", "15", 2⟩, ⟨"§ 15, stk. 6", "15", 3⟩, ⟨"§ 15, stk. 6", "15", 4⟩, ⟨"§ 16, stk. 1", "15", 0⟩, ⟨"§ 20, stk. 2", "8", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 20, stk. 4", "20", 2⟩, ⟨"§ 22, stk. 1", "27", 3⟩, ⟨"§ 22, stk. 3", "22", 2⟩, ⟨"§ 22, stk. 4", "22", 2⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 24, stk. 3", "27", 3⟩, ⟨"§ 25", "22", 0⟩, ⟨"§ 26, stk. 2", "27", 3⟩, ⟨"§ 27, stk. 3", "22", 0⟩, ⟨"§ 27, stk. 3", "27", 2⟩, ⟨"§ 29, stk. 2", "22", 2⟩, ⟨"§ 30, stk. 1", "29", 0⟩, ⟨"§ 30, stk. 1", "12", 0⟩, ⟨"§ 30, stk. 1", "13", 0⟩, ⟨"§ 30, stk. 1", "14", 0⟩, ⟨"§ 30, stk. 1", "17", 1⟩, ⟨"§ 30, stk. 2", "15", 0⟩, ⟨"§ 30, stk. 2", "16", 0⟩, ⟨"§ 30, stk. 2", "17", 2⟩, ⟨"§ 30, stk. 2", "18", 0⟩, ⟨"§ 30, stk. 2", "19", 0⟩, ⟨"§ 30, stk. 3", "30", 1⟩, ⟨"§ 30, stk. 3", "30", 2⟩, ⟨"§ 31, stk. 2", "35", 0⟩, ⟨"§ 31, stk. 2", "31", 1⟩, ⟨"§ 31, stk. 3", "31", 1⟩, ⟨"§ 33", "22", 0⟩, ⟨"§ 34", "20", 0⟩, ⟨"§ 36, stk. 3", "36", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 13", "§ 69", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100009605
