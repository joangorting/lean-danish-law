import DkLaw.Basic

namespace DkLaw.D.B20100144405
open DkLaw

def law : Law :=
  ⟨"B20100144405", "/eli/lta/2010/1444", "BEKH",
   "Bekendtgørelse om tekniske forskrifter for gasser", "",
   (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 16, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 1, stk. 5", "1", 2⟩, ⟨"§ 5, stk. 15", "5", 14⟩, ⟨"§ 5, stk. 16", "5", 14⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100144405
