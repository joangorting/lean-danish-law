import DkLaw.Basic

namespace DkLaw.D.B20120144405
open DkLaw

def law : Law :=
  ⟨"B20120144405", "/eli/lta/2012/1444", "BEKH",
   "Bekendtgørelse om anlæg, hvor der fremstilles titandioxid", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 3, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 1", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20120144405
