import DkLaw.Basic

namespace DkLaw.D.B20080078005
open DkLaw

def law : Law :=
  ⟨"B20080078005", "/eli/lta/2008/780", "BEKH",
   "Bekendtgørelse for Grønland om nedsættelse af grundkapitalen i erhvervsdrivende fonde", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4", "1", 3⟩, ⟨"§ 4", "3", 2⟩, ⟨"§ 4", "3", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20080078005
