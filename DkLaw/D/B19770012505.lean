import DkLaw.Basic

namespace DkLaw.D.B19770012505
open DkLaw

def law : Law :=
  ⟨"B19770012505", "/eli/lta/1977/125", "BEKH",
   "Bekendtgørelse om afmnærkning af langt eller bredt gods. (* 1)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "1", 2⟩, ⟨"§ 4, stk. 2", "1", 2⟩, ⟨"§ 6", "1", 0⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 7, stk. 2", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19770012505
