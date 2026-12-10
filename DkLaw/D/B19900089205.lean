import DkLaw.Basic

namespace DkLaw.D.B19900089205
open DkLaw

def law : Law :=
  ⟨"B19900089205", "/eli/lta/1990/892", "BEKH",
   "Bekendtgørelse om opkrævning af vederlag i henhold til ophavsretslovens § 22 a m.v. for programspredning over radio- og kabelanlæg (* 1)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 3, stk. 1", "2", 3⟩, ⟨"§ 3, stk. 1", "2", 2⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19900089205
