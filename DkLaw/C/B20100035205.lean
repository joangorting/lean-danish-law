import DkLaw.Basic
import DkLaw.D.A20000042730
import DkLaw.D.A20240102129

namespace DkLaw.C.B20100035205
open DkLaw

def extRefs_A20000042730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20000042730", "4", 1⟩]
def expectedExtFaults_A20000042730_0 : List ParaFault := []
theorem ext_verified_A20000042730_0 : checkExtParaRefsTo DkLaw.D.A20000042730.law extRefs_A20000042730_0 = expectedExtFaults_A20000042730_0 := by decide +kernel

def extRefs_A20240102129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240102129", "14", 0⟩]
def expectedExtFaults_A20240102129_0 : List ParaFault := []
theorem ext_verified_A20240102129_0 : checkExtParaRefsTo DkLaw.D.A20240102129.law extRefs_A20240102129_0 = expectedExtFaults_A20240102129_0 := by decide +kernel

end DkLaw.C.B20100035205
