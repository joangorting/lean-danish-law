import DkLaw.Basic

namespace DkLaw.D.B20130127905
open DkLaw

def law : Law :=
  ⟨"B20130127905", "/eli/lta/2013/1279", "BEKH",
   "Bekendtgørelse om uddannelse i maritim sikring af skibe", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 6, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "3", 3⟩, ⟨"§ 4, stk. 1", "3", 4⟩, ⟨"§ 4, stk. 1", "3", 5⟩, ⟨"§ 4, stk. 2", "3", 0⟩, ⟨"§ 5", "3", 2⟩, ⟨"§ 8, stk. 1", "3", 3⟩, ⟨"§ 8, stk. 2", "3", 4⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 3", "3", 3⟩, ⟨"§ 8, stk. 3", "3", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130127905
