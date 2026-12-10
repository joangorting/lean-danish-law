import DkLaw.Basic

namespace DkLaw.D.A20060049830
open DkLaw

def law : Law :=
  ⟨"A20060049830", "/eli/lta/2006/498", "LOVH",
   "Lov om fordeling af skattenedslaget mellem staten og kommunerne som følge af personskattelovens skatteloft", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "2", 2⟩, ⟨"§ 2", "2", 1⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 3", "2", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 2, stk. 2", "stk_out_of_range"⟩, ⟨"§ 3", "§ 2, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20060049830
