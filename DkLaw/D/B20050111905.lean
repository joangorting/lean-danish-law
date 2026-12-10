import DkLaw.Basic

namespace DkLaw.D.B20050111905
open DkLaw

def law : Law :=
  ⟨"B20050111905", "/eli/lta/2005/1119", "BEKH",
   "Bekendtgørelse om kompensation ved ophævelse eller formildelse af udståede disciplinarmidler", "",
   (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 2, stk. 2", "1", 2⟩, ⟨"§ 2, stk. 2", "1", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20050111905
