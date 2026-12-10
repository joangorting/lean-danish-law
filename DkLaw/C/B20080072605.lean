import DkLaw.Basic
import DkLaw.D.A20240043529
import DkLaw.D.A20240105029
import DkLaw.D.A20260011829

namespace DkLaw.C.B20080072605
open DkLaw

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240043529", "109", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240105029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240105029", "66 a", 0⟩]
def expectedExtFaults_A20240105029_0 : List ParaFault := []
theorem ext_verified_A20240105029_0 : checkExtParaRefsTo DkLaw.D.A20240105029.law extRefs_A20240105029_0 = expectedExtFaults_A20240105029_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260011829", "95", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "95", 3⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20080072605
