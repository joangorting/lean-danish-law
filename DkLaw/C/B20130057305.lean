import DkLaw.Basic
import DkLaw.D.A20090099529
import DkLaw.D.A20250122829

namespace DkLaw.C.B20130057305
open DkLaw

def extRefs_A20090099529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20090099529", "5", 1⟩, ⟨"Indledning (hjemmel)", "A20090099529", "5", 2⟩, ⟨"Indledning (hjemmel)", "A20090099529", "5", 3⟩, ⟨"Indledning (hjemmel)", "A20090099529", "5", 4⟩, ⟨"Indledning (hjemmel)", "A20090099529", "5", 5⟩, ⟨"Indledning (hjemmel)", "A20090099529", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20090099529", "56", 2⟩, ⟨"Indledning (hjemmel)", "A20090099529", "72 b", 0⟩]
def expectedExtFaults_A20090099529_0 : List ParaFault := []
theorem ext_verified_A20090099529_0 : checkExtParaRefsTo DkLaw.D.A20090099529.law extRefs_A20090099529_0 = expectedExtFaults_A20090099529_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 27, stk. 1", "A20250122829", "40", 0⟩, ⟨"§ 27, stk. 1", "A20250122829", "46", 0⟩, ⟨"§ 27, stk. 1", "A20250122829", "13", 3⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := [⟨"§ 27, stk. 1", "A20250122829 § 46", "repealed_para"⟩]
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

end DkLaw.C.B20130057305
