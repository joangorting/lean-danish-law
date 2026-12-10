import DkLaw.Basic

namespace DkLaw.D.B20160052905
open DkLaw

def law : Law :=
  ⟨"B20160052905", "/eli/lta/2016/529", "BEKH",
   "Bekendtgørelse om måling af spildevand m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 7, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "6", 1⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 5, stk. 3", "2", 2⟩, ⟨"§ 5, stk. 3", "2", 3⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 3", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160052905
