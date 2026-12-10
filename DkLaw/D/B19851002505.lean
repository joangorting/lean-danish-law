import DkLaw.Basic

namespace DkLaw.D.B19851002505
open DkLaw

def law : Law :=
  ⟨"B19851002505", "/eli/retsinfo/1985/10025", "BEKH",
   "Bekendtgørelse om mærkning med nettomængde af færdigpakninger i rulleform af køkkenruller, toiletpapir, husholdningsfolie af plast og aluminium, bagepapir og madpapir", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 6", "1", 0⟩, ⟨"§ 6", "4", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19851002505
