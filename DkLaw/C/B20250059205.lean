import DkLaw.Basic
import DkLaw.D.A20250077430
import DkLaw.D.A20260011829

namespace DkLaw.C.B20250059205
open DkLaw

def extRefs_A20250077430_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250077430", "1 e", 2⟩]
def expectedExtFaults_A20250077430_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20250077430 § 1 e", "missing_para"⟩]
theorem ext_verified_A20250077430_0 : checkExtParaRefsTo DkLaw.D.A20250077430.law extRefs_A20250077430_0 = expectedExtFaults_A20250077430_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260011829", "68", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "134 e", 0⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20250059205
