import DkLaw.Basic

namespace DkLaw.D.B20140059105
open DkLaw

def law : Law :=
  ⟨"B20140059105", "/eli/lta/2014/591", "BEKH",
   "Bekendtgørelse for Færøerne om lægers anmeldelse af tilfælde af Methicillinresistent Staphylococcus aureus (MRSA) påvist hos personer", "",
   (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140059105
