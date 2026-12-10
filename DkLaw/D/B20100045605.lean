import DkLaw.Basic

namespace DkLaw.D.B20100045605
open DkLaw

def law : Law :=
  ⟨"B20100045605", "/eli/lta/2010/456", "BEKH",
   "Bekendtgørelse for Grønland om adoption", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 1, []⟩ .leaf)) "22" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 4, []⟩ .leaf) "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 2, []⟩ (.node .leaf "26" ⟨"active", 2, []⟩ .leaf)))) "27" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "30" ⟨"active", 1, []⟩ .leaf)) "31" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 2, []⟩ .leaf) "34" ⟨"active", 1, []⟩ (.node .leaf "35" ⟨"active", 2, []⟩ .leaf))) "36" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 1, []⟩ .leaf) "38" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "7", 0⟩, ⟨"§ 2", "5", 2⟩, ⟨"§ 2", "5", 1⟩, ⟨"§ 3, stk. 2", "33", 0⟩, ⟨"§ 9", "32", 2⟩, ⟨"§ 9", "11", 0⟩, ⟨"§ 9", "12", 0⟩, ⟨"§ 9", "37", 1⟩, ⟨"§ 11", "2", 1⟩, ⟨"§ 13, stk. 4", "36", 0⟩, ⟨"§ 13, stk. 4", "13", 2⟩, ⟨"§ 13, stk. 4", "13", 3⟩, ⟨"§ 17, stk. 1", "9", 0⟩, ⟨"§ 18, stk. 1", "9", 0⟩, ⟨"§ 20", "9", 0⟩, ⟨"§ 21", "36", 0⟩, ⟨"§ 22, stk. 1", "15", 0⟩, ⟨"§ 22, stk. 1", "16", 0⟩, ⟨"§ 23, stk. 1", "8", 1⟩, ⟨"§ 23, stk. 4", "21", 0⟩, ⟨"§ 25, stk. 1", "8", 3⟩, ⟨"§ 25, stk. 2", "23", 3⟩, ⟨"§ 27", "32", 2⟩, ⟨"§ 28", "27", 0⟩, ⟨"§ 29, stk. 2", "8", 0⟩, ⟨"§ 29, stk. 2", "9", 0⟩, ⟨"§ 29, stk. 2", "15", 0⟩, ⟨"§ 29, stk. 2", "16", 0⟩, ⟨"§ 29, stk. 3", "29", 1⟩, ⟨"§ 31", "32", 2⟩, ⟨"§ 32", "43", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 5, stk. 2", "stk_out_of_range"⟩, ⟨"§ 9", "§ 32, stk. 2", "stk_out_of_range"⟩, ⟨"§ 25, stk. 1", "§ 8, stk. 3", "stk_out_of_range"⟩, ⟨"§ 27", "§ 32, stk. 2", "stk_out_of_range"⟩, ⟨"§ 31", "§ 32, stk. 2", "stk_out_of_range"⟩, ⟨"§ 32", "§ 43", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100045605
