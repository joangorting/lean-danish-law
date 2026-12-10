import DkLaw.Basic

namespace DkLaw.D.B20230087105
open DkLaw

def law : Law :=
  ⟨"B20230087105", "/eli/lta/2023/871", "BEKH",
   "Bekendtgørelse om mærkningsordning for fisk fanget kystnært med skånsomme redskaber", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 10, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "5", 0⟩, ⟨"§ 1", "2", 0⟩, ⟨"§ 2, stk. 1", "5", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 2, stk. 5", "2", 1⟩, ⟨"§ 2, stk. 6", "2", 5⟩, ⟨"§ 2, stk. 6", "2", 1⟩, ⟨"§ 2, stk. 7", "2", 4⟩, ⟨"§ 2, stk. 8", "2", 7⟩, ⟨"§ 2, stk. 10", "2", 9⟩, ⟨"§ 3, stk. 1", "4", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "5", 1⟩, ⟨"§ 4, stk. 2", "2", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "2", 1⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 2", "2", 3⟩, ⟨"§ 5, stk. 2", "2", 4⟩, ⟨"§ 5, stk. 2", "2", 5⟩, ⟨"§ 5, stk. 2", "2", 6⟩, ⟨"§ 5, stk. 2", "6", 0⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 4", "5", 2⟩, ⟨"§ 6, stk. 1", "5", 2⟩, ⟨"§ 8, stk. 1", "5", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230087105
