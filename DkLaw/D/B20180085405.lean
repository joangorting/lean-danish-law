import DkLaw.Basic

namespace DkLaw.D.B20180085405
open DkLaw

def law : Law :=
  ⟨"B20180085405", "/eli/lta/2018/854", "BEKH",
   "Bekendtgørelse om livstestamenter", "Livstestamentebekendtgørelsen",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 6, stk. 3", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180085405
