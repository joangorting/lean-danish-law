import DkLaw.Basic

namespace DkLaw.D.B20220075405
open DkLaw

def law : Law :=
  ⟨"B20220075405", "/eli/lta/2022/754", "BEKH",
   "Bekendtgørelse om udbetaling af statsrefusion af udgifter til kommunalt erhvervet anvisningsret i private udlejningsejendomme", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "2", 2⟩, ⟨"§ 3, stk. 2", "4", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 6, stk. 2", "7", 5⟩, ⟨"§ 7, stk. 3", "6", 1⟩, ⟨"§ 7, stk. 5", "6", 2⟩, ⟨"§ 7, stk. 5", "7", 3⟩, ⟨"§ 7, stk. 5", "7", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220075405
