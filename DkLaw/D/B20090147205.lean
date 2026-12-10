import DkLaw.Basic

namespace DkLaw.D.B20090147205
open DkLaw

def law : Law :=
  ⟨"B20090147205", "/eli/lta/2009/1472", "BEKH",
   "Bekendtgørelse om ophævelse af bestemmelser i lov om tilskud til elproduktion", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "1", 1⟩, ⟨"§ 1", "2", 5⟩, ⟨"§ 1", "2 a", 1⟩, ⟨"§ 1", "2 a", 6⟩, ⟨"§ 1", "2 a", 8⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 2, stk. 5", "stk_out_of_range"⟩, ⟨"§ 1", "§ 2 a", "missing_para"⟩, ⟨"§ 1", "§ 2 a", "missing_para"⟩, ⟨"§ 1", "§ 2 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20090147205
