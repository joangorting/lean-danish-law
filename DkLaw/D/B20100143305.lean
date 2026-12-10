import DkLaw.Basic

namespace DkLaw.D.B20100143305
open DkLaw

def law : Law :=
  ⟨"B20100143305", "/eli/lta/2010/1433", "BEKH",
   "Bekendtgørelse for Færøerne om værdipapirhandleres udførelse af ordrer", "",
   (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 8, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 1⟩, ⟨"§ 3, stk. 2", "4", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 3", "3", 3⟩, ⟨"§ 4, stk. 3", "3", 1⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 5, stk. 2", "3", 0⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 6, stk. 1", "5", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100143305
