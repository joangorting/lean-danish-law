import DkLaw.Basic
import DkLaw.D.A20250011829
import DkLaw.D.A20260036429
import DkLaw.D.A20260038329

namespace DkLaw.C.B20090055105
open DkLaw

def extRefs_A20250011829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250011829", "7 b", 0⟩]
def expectedExtFaults_A20250011829_0 : List ParaFault := []
theorem ext_verified_A20250011829_0 : checkExtParaRefsTo DkLaw.D.A20250011829.law extRefs_A20250011829_0 = expectedExtFaults_A20250011829_0 := by decide +kernel

def extRefs_A20260036429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260036429", "28", 1⟩]
def expectedExtFaults_A20260036429_0 : List ParaFault := []
theorem ext_verified_A20260036429_0 : checkExtParaRefsTo DkLaw.D.A20260036429.law extRefs_A20260036429_0 = expectedExtFaults_A20260036429_0 := by decide +kernel

def extRefs_A20260038329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260038329", "3", 8⟩]
def expectedExtFaults_A20260038329_0 : List ParaFault := []
theorem ext_verified_A20260038329_0 : checkExtParaRefsTo DkLaw.D.A20260038329.law extRefs_A20260038329_0 = expectedExtFaults_A20260038329_0 := by decide +kernel

end DkLaw.C.B20090055105
