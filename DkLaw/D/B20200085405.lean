import DkLaw.Basic

namespace DkLaw.D.B20200085405
open DkLaw

def law : Law :=
  ⟨"B20200085405", "/eli/lta/2020/854", "BEKH",
   "Bekendtgørelse om lastelinier og fribordsforhold", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 8, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "4", 0⟩, ⟨"§ 1, stk. 3", "6", 0⟩, ⟨"§ 1, stk. 5", "6", 7⟩, ⟨"§ 1, stk. 5", "6", 8⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 2", "7", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200085405
