import DkLaw.Basic

namespace DkLaw.D.B20240109605
open DkLaw

def law : Law :=
  ⟨"B20240109605", "/eli/lta/2024/1096", "BEKH",
   "Bekendtgørelse om tilskud til energiforbedringer og digitale løsninger i kommunale og regionale bygninger", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 6, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "20" ⟨"active", 1, []⟩ .leaf)) "21" ⟨"active", 6, []⟩ (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)))) "25" ⟨"active", 4, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 2, []⟩ (.node .leaf "32" ⟨"active", 1, []⟩ .leaf))) "33" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "34" ⟨"active", 2, []⟩ .leaf) "35" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 5", "6", 1⟩, ⟨"§ 5", "15", 2⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 10, stk. 2", "19", 0⟩, ⟨"§ 10, stk. 2", "21", 0⟩, ⟨"§ 10, stk. 2", "6", 1⟩, ⟨"§ 10, stk. 3", "12", 2⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 11", "25", 0⟩, ⟨"§ 11", "26", 0⟩, ⟨"§ 12, stk. 3", "20", 0⟩, ⟨"§ 12, stk. 3", "21", 0⟩, ⟨"§ 12, stk. 4", "20", 0⟩, ⟨"§ 12, stk. 4", "21", 0⟩, ⟨"§ 12, stk. 5", "10", 2⟩, ⟨"§ 15, stk. 1", "6", 1⟩, ⟨"§ 15, stk. 2", "6", 1⟩, ⟨"§ 16", "6", 1⟩, ⟨"§ 16", "5", 1⟩, ⟨"§ 16", "5", 5⟩, ⟨"§ 17, stk. 1", "6", 1⟩, ⟨"§ 17, stk. 2", "6", 1⟩, ⟨"§ 18, stk. 1", "7", 1⟩, ⟨"§ 19", "6", 1⟩, ⟨"§ 21, stk. 2", "25", 2⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 24", "11", 0⟩, ⟨"§ 25, stk. 2", "11", 0⟩, ⟨"§ 32", "10", 0⟩, ⟨"§ 32", "11", 0⟩, ⟨"§ 32", "13", 0⟩, ⟨"§ 32", "18", 0⟩, ⟨"§ 32", "24", 0⟩, ⟨"§ 32", "26", 0⟩, ⟨"§ 32", "31", 0⟩, ⟨"§ 33, stk. 1", "32", 0⟩, ⟨"§ 34, stk. 2", "34", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 16", "§ 5, stk. 5", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240109605
