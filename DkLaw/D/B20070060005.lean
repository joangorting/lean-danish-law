import DkLaw.Basic

namespace DkLaw.D.B20070060005
open DkLaw

def law : Law :=
  ⟨"B20070060005", "/eli/lta/2007/600", "BEKH",
   "Bekendtgørelse om registrering af kommunevåben og -segl", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 3, stk. 1", "5", 0⟩, ⟨"§ 3, stk. 2", "2", 2⟩, ⟨"§ 4, stk. 1", "6", 0⟩, ⟨"§ 7", "3", 3⟩, ⟨"§ 7", "5", 4⟩, ⟨"§ 7", "6", 4⟩, ⟨"§ 8", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070060005
