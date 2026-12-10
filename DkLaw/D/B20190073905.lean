import DkLaw.Basic

namespace DkLaw.D.B20190073905
open DkLaw

def law : Law :=
  ⟨"B20190073905", "/eli/lta/2019/739", "BEKH",
   "Bekendtgørelse om nationalt tilskud til kvælstofreducerende virkemidler", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 4, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 6, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 2", "7", 2⟩, ⟨"§ 2", "12", 0⟩, ⟨"§ 2", "2", 0⟩, ⟨"§ 2", "10", 3⟩, ⟨"§ 2", "10", 4⟩, ⟨"§ 2", "3", 0⟩, ⟨"§ 3", "21", 2⟩, ⟨"§ 5, stk. 1", "6", 1⟩, ⟨"§ 5, stk. 1", "6", 3⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 1", "6", 1⟩, ⟨"§ 7, stk. 1", "8", 0⟩, ⟨"§ 7, stk. 2", "7", 3⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 4", "3", 0⟩, ⟨"§ 7, stk. 5", "10", 4⟩, ⟨"§ 7, stk. 6", "2", 0⟩, ⟨"§ 7, stk. 6", "3", 0⟩, ⟨"§ 8, stk. 4", "3", 0⟩, ⟨"§ 9", "6", 3⟩, ⟨"§ 9", "12", 0⟩, ⟨"§ 9", "18", 1⟩, ⟨"§ 9", "2", 0⟩, ⟨"§ 10, stk. 2", "2", 0⟩, ⟨"§ 10, stk. 2", "11", 1⟩, ⟨"§ 10, stk. 2", "11", 2⟩, ⟨"§ 10, stk. 2", "12", 1⟩, ⟨"§ 10, stk. 2", "12", 2⟩, ⟨"§ 10, stk. 2", "12", 3⟩, ⟨"§ 10, stk. 2", "13", 1⟩, ⟨"§ 10, stk. 2", "13", 2⟩, ⟨"§ 10, stk. 2", "13", 3⟩, ⟨"§ 10, stk. 2", "13", 4⟩, ⟨"§ 10, stk. 2", "16", 1⟩, ⟨"§ 10, stk. 3", "2", 0⟩, ⟨"§ 10, stk. 3", "7", 4⟩, ⟨"§ 10, stk. 4", "2", 0⟩, ⟨"§ 10, stk. 4", "3", 0⟩, ⟨"§ 12, stk. 1", "2", 0⟩, ⟨"§ 12, stk. 1", "9", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 1", "10", 1⟩, ⟨"§ 12, stk. 1", "10", 2⟩, ⟨"§ 12, stk. 2", "2", 0⟩, ⟨"§ 12, stk. 2", "6", 3⟩, ⟨"§ 12, stk. 2", "9", 0⟩, ⟨"§ 12, stk. 2", "11", 0⟩, ⟨"§ 12, stk. 2", "10", 1⟩, ⟨"§ 12, stk. 2", "10", 2⟩, ⟨"§ 13", "3", 0⟩, ⟨"§ 14, stk. 3", "7", 6⟩, ⟨"§ 14, stk. 3", "18", 1⟩, ⟨"§ 14, stk. 3", "2", 0⟩, ⟨"§ 14, stk. 4", "3", 0⟩, ⟨"§ 14, stk. 4", "14", 1⟩, ⟨"§ 14, stk. 4", "14", 2⟩, ⟨"§ 14, stk. 4", "14", 3⟩, ⟨"§ 15, stk. 2", "3", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 18, stk. 1", "2", 0⟩, ⟨"§ 18, stk. 1", "12", 0⟩, ⟨"§ 18, stk. 1", "3", 0⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 21, stk. 1", "21", 3⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 21, stk. 3", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 10, stk. 2", "§ 11, stk. 2", "stk_out_of_range"⟩, ⟨"§ 10, stk. 2", "§ 13, stk. 2", "stk_out_of_range"⟩, ⟨"§ 10, stk. 2", "§ 13, stk. 3", "stk_out_of_range"⟩, ⟨"§ 10, stk. 2", "§ 13, stk. 4", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190073905
