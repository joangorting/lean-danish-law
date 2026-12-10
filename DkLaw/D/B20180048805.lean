import DkLaw.Basic

namespace DkLaw.D.B20180048805
open DkLaw

def law : Law :=
  ⟨"B20180048805", "/eli/lta/2018/488", "BEKH",
   "Bekendtgørelse om forsikringspligtens gennemførelse", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "1", 0⟩, ⟨"§ 2, stk. 4", "1", 0⟩, ⟨"§ 3, stk. 1", "2", 3⟩, ⟨"§ 3, stk. 1", "2", 4⟩, ⟨"§ 6, stk. 1", "6", 3⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 6, stk. 5", "3", 1⟩, ⟨"§ 6, stk. 5", "6", 1⟩, ⟨"§ 7, stk. 2", "6", 3⟩, ⟨"§ 8, stk. 3", "9", 3⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9, stk. 2", "9", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180048805
