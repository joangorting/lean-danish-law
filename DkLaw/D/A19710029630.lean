import DkLaw.Basic

namespace DkLaw.D.A19710029630
open DkLaw

def law : Law :=
  ⟨"A19710029630", "/eli/lta/1971/296", "LOVH",
   "Lov om ophævelse af revisionsbestemmelser vedrørende lov om euforiserende stoffer og borgerlig straffelovs § 191.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "4", 4⟩, ⟨"§ 2", "2", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 4", "missing_para"⟩, ⟨"§ 2", "§ 2, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19710029630
