import DkLaw.Basic

namespace DkLaw.D.B20230166505
open DkLaw

def law : Law :=
  ⟨"B20230166505", "/eli/lta/2023/1665", "BEKH",
   "Bekendtgørelse om beregning af finansieringsbidrag", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 8, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "5", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "4", 0⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 1", "3", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "3", 0⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 5, stk. 2", "85 c", 5⟩, ⟨"§ 5, stk. 3", "13", 3⟩, ⟨"§ 5, stk. 3", "13", 4⟩, ⟨"§ 5, stk. 8", "5", 2⟩, ⟨"§ 5, stk. 8", "5", 3⟩, ⟨"§ 5, stk. 8", "5", 4⟩, ⟨"§ 5, stk. 8", "5", 5⟩, ⟨"§ 5, stk. 8", "5", 6⟩, ⟨"§ 5, stk. 8", "5", 7⟩, ⟨"§ 6, stk. 1", "5", 2⟩, ⟨"§ 6, stk. 1", "5", 3⟩, ⟨"§ 6, stk. 2", "5", 8⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7, stk. 1", "5", 4⟩, ⟨"§ 7, stk. 2", "5", 8⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 8, stk. 1", "5", 5⟩, ⟨"§ 8, stk. 2", "5", 8⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9, stk. 1", "5", 6⟩, ⟨"§ 9, stk. 2", "5", 8⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 10, stk. 1", "5", 7⟩, ⟨"§ 10, stk. 2", "5", 8⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 12, stk. 3", "12", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5, stk. 2", "§ 85 c", "missing_para"⟩, ⟨"§ 5, stk. 3", "§ 13, stk. 3", "stk_out_of_range"⟩, ⟨"§ 5, stk. 3", "§ 13, stk. 4", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230166505
