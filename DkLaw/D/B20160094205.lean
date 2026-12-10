import DkLaw.Basic

namespace DkLaw.D.B20160094205
open DkLaw

def law : Law :=
  ⟨"B20160094205", "/eli/lta/2016/942", "BEKH",
   "Bekendtgørelse om Nørskov Vig Vildtreservat", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "3", 0⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 1", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160094205
