import DkLaw.Basic

namespace DkLaw.D.B20240122505
open DkLaw

def law : Law :=
  ⟨"B20240122505", "/eli/lta/2024/1225", "BEKH",
   "Bekendtgørelse om fødevarekontrol og offentliggørelse af kontrolresultater", "Fødevarekontrolbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 13, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 4, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf)) "19" ⟨"active", 4, []⟩ (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "20" ⟨"active", 5, []⟩ .leaf))) "21" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 2, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 6, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 3", "17", 0⟩, ⟨"§ 1, stk. 3", "3", 0⟩, ⟨"§ 1, stk. 4", "11", 0⟩, ⟨"§ 1, stk. 5", "1", 1⟩, ⟨"§ 1, stk. 5", "1", 2⟩, ⟨"§ 1, stk. 5", "1", 3⟩, ⟨"§ 1, stk. 5", "1", 4⟩, ⟨"§ 1, stk. 9", "1", 6⟩, ⟨"§ 1, stk. 9", "1", 7⟩, ⟨"§ 1, stk. 9", "1", 8⟩, ⟨"§ 1, stk. 12", "1", 7⟩, ⟨"§ 1, stk. 13", "1", 12⟩, ⟨"§ 5, stk. 2", "4", 4⟩, ⟨"§ 5, stk. 4", "4", 2⟩, ⟨"§ 6", "4", 1⟩, ⟨"§ 6", "4", 2⟩, ⟨"§ 6", "5", 3⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 11, stk. 1", "7", 1⟩, ⟨"§ 11, stk. 1", "8", 1⟩, ⟨"§ 11, stk. 4", "9", 2⟩, ⟨"§ 12", "11", 3⟩, ⟨"§ 13, stk. 2", "9", 1⟩, ⟨"§ 13, stk. 3", "9", 2⟩, ⟨"§ 13, stk. 4", "10", 3⟩, ⟨"§ 14, stk. 1", "7", 0⟩, ⟨"§ 14, stk. 1", "8", 0⟩, ⟨"§ 15", "11", 1⟩, ⟨"§ 15", "7", 1⟩, ⟨"§ 15", "7", 2⟩, ⟨"§ 15", "8", 1⟩, ⟨"§ 15", "8", 2⟩, ⟨"§ 15", "14", 1⟩, ⟨"§ 16, stk. 2", "1", 6⟩, ⟨"§ 17", "2", 1⟩, ⟨"§ 19, stk. 1", "2", 1⟩, ⟨"§ 19, stk. 1", "2", 2⟩, ⟨"§ 19, stk. 1", "7", 0⟩, ⟨"§ 19, stk. 1", "8", 0⟩, ⟨"§ 19, stk. 2", "2", 2⟩, ⟨"§ 20, stk. 1", "17", 0⟩, ⟨"§ 20, stk. 1", "2", 1⟩, ⟨"§ 20, stk. 2", "21", 0⟩, ⟨"§ 21, stk. 1", "2", 1⟩, ⟨"§ 21, stk. 2", "20", 1⟩, ⟨"§ 21, stk. 2", "3", 0⟩, ⟨"§ 21, stk. 4", "20", 0⟩, ⟨"§ 22, stk. 1", "20", 1⟩, ⟨"§ 22, stk. 1", "21", 0⟩, ⟨"§ 22, stk. 2", "20", 0⟩, ⟨"§ 22, stk. 2", "21", 0⟩, ⟨"§ 24, stk. 1", "2", 1⟩, ⟨"§ 24, stk. 1", "2", 2⟩, ⟨"§ 24, stk. 1", "7", 0⟩, ⟨"§ 24, stk. 1", "8", 0⟩, ⟨"§ 26, stk. 1", "5", 4⟩, ⟨"§ 26, stk. 1", "20", 2⟩, ⟨"§ 26, stk. 1", "20", 3⟩, ⟨"§ 26, stk. 1", "21", 0⟩, ⟨"§ 26, stk. 1", "22", 0⟩, ⟨"§ 26, stk. 1", "20", 4⟩, ⟨"§ 26, stk. 1", "21", 1⟩, ⟨"§ 26, stk. 1", "21", 2⟩, ⟨"§ 26, stk. 1", "21", 4⟩, ⟨"§ 26, stk. 1", "22", 2⟩, ⟨"§ 26, stk. 1", "23", 0⟩, ⟨"§ 26, stk. 1", "25", 0⟩, ⟨"§ 26, stk. 1", "24", 1⟩, ⟨"§ 27, stk. 3", "1", 6⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240122505
