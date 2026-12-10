import DkLaw.Basic

namespace DkLaw.D.B20210240205
open DkLaw

def law : Law :=
  ⟨"B20210240205", "/eli/lta/2021/2402", "BEKH",
   "Bekendtgørelse om undersøgelser, projekter m.v. i videnskabeligt, miljømæssigt eller fiskeplejemæssigt øjemed", "Forsøgsfiskeribekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 5, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 5, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 6, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 7, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 6, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "2", 0⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 1", "15", 0⟩, ⟨"§ 4, stk. 3", "8", 2⟩, ⟨"§ 4, stk. 4", "3", 0⟩, ⟨"§ 4, stk. 5", "8", 2⟩, ⟨"§ 4, stk. 6", "3", 0⟩, ⟨"§ 4, stk. 6", "4", 1⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 4", "3", 0⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 6, stk. 5", "6", 1⟩, ⟨"§ 6, stk. 6", "6", 1⟩, ⟨"§ 6, stk. 7", "6", 1⟩, ⟨"§ 8, stk. 1", "3", 0⟩, ⟨"§ 8, stk. 4", "7", 3⟩, ⟨"§ 8, stk. 6", "8", 2⟩, ⟨"§ 9, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 9, stk. 3", "9", 3⟩, ⟨"§ 11, stk. 1", "15", 0⟩, ⟨"§ 11, stk. 2", "12", 2⟩, ⟨"§ 11, stk. 2", "12", 3⟩, ⟨"§ 11, stk. 2", "12", 4⟩, ⟨"§ 12, stk. 1", "12", 2⟩, ⟨"§ 12, stk. 1", "12", 3⟩, ⟨"§ 12, stk. 1", "12", 4⟩, ⟨"§ 13", "10", 0⟩, ⟨"§ 14, stk. 1", "3", 0⟩, ⟨"§ 14, stk. 1", "10", 0⟩, ⟨"§ 14, stk. 2", "3", 0⟩, ⟨"§ 14, stk. 2", "10", 0⟩, ⟨"§ 14, stk. 3", "3", 0⟩, ⟨"§ 14, stk. 3", "10", 0⟩, ⟨"§ 14, stk. 4", "3", 0⟩, ⟨"§ 14, stk. 4", "10", 0⟩, ⟨"§ 14, stk. 5", "3", 0⟩, ⟨"§ 14, stk. 5", "10", 0⟩, ⟨"§ 16, stk. 1", "3", 0⟩, ⟨"§ 16, stk. 1", "5", 0⟩, ⟨"§ 16, stk. 1", "6", 4⟩, ⟨"§ 16, stk. 1", "6", 5⟩, ⟨"§ 16, stk. 1", "6", 6⟩, ⟨"§ 16, stk. 1", "6", 7⟩, ⟨"§ 16, stk. 1", "9", 0⟩, ⟨"§ 16, stk. 1", "10", 0⟩, ⟨"§ 16, stk. 1", "13", 0⟩, ⟨"§ 16, stk. 1", "14", 0⟩, ⟨"§ 16, stk. 1", "4", 5⟩, ⟨"§ 16, stk. 1", "8", 3⟩, ⟨"§ 16, stk. 1", "11", 2⟩, ⟨"§ 16, stk. 1", "11", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210240205
