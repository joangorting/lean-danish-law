import DkLaw.Basic

namespace DkLaw.D.B20180007205
open DkLaw

def law : Law :=
  ⟨"B20180007205", "/eli/lta/2018/72", "BEKH",
   "Bekendtgørelse om det særlige bidrag til hestevæddeløbssporten", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 5, []⟩ (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "2", 2⟩, ⟨"§ 5, stk. 2", "2", 2⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 8, stk. 2", "2", 0⟩, ⟨"§ 8, stk. 2", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180007205
