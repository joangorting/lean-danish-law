import DkLaw.Basic

namespace DkLaw.D.A19290014330
open DkLaw

def law : Law :=
  ⟨"A19290014330", "/eli/lta/1929/143", "LOVH",
   "Lov om Ordning af Afløbsforholdene ved Nissum Fjord m.m. (* 1)", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 8", "1", 0⟩, ⟨"§ 9", "2", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 9", "§ 2, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19290014330
