import DkLaw.Basic

namespace DkLaw.D.B20120144905
open DkLaw

def law : Law :=
  ⟨"B20120144905", "/eli/lta/2012/1449", "BEKH",
   "Bekendtgørelse om visse luftforurenende emissioner fra fyringsanlæg på platforme på havet", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "1", 1⟩, ⟨"§ 5", "1", 1⟩, ⟨"§ 6", "1", 2⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "9", 3⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 2", "1", 1⟩, ⟨"§ 9, stk. 3", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20120144905
