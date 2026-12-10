import DkLaw.Basic

namespace DkLaw.D.B20230162205
open DkLaw

def law : Law :=
  ⟨"B20230162205", "/eli/lta/2023/1622", "BEKH",
   "Bekendtgørelse om Arbejdsmarkedets Tillægspensions fælles opkrævning af bidrag m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 2", "21 a", 0⟩, ⟨"§ 2", "21 b", 0⟩, ⟨"§ 2", "21", 0⟩, ⟨"§ 2", "21 j", 0⟩, ⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 2", "8", 4⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 8, stk. 1", "2", 0⟩, ⟨"§ 8, stk. 2", "3", 0⟩, ⟨"§ 8, stk. 2", "2", 0⟩, ⟨"§ 8, stk. 3", "3", 0⟩, ⟨"§ 8, stk. 4", "6", 0⟩, ⟨"§ 8, stk. 4", "4", 0⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 9, stk. 3", "2", 0⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 11, stk. 2", "2", 0⟩, ⟨"§ 11, stk. 3", "2", 0⟩, ⟨"§ 11, stk. 5", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 21 a", "missing_para"⟩, ⟨"§ 2", "§ 21 b", "missing_para"⟩, ⟨"§ 2", "§ 21", "missing_para"⟩, ⟨"§ 2", "§ 21 j", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230162205
