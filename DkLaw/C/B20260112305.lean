import DkLaw.Basic
import DkLaw.D.A20240043529
import DkLaw.D.A20240105029
import DkLaw.D.A20260011829

namespace DkLaw.C.B20260112305
open DkLaw

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240043529", "129", 1⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240105029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240105029", "27", 3⟩]
def expectedExtFaults_A20240105029_0 : List ParaFault := []
theorem ext_verified_A20240105029_0 : checkExtParaRefsTo DkLaw.D.A20240105029.law extRefs_A20240105029_0 = expectedExtFaults_A20240105029_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 82, stk. 3", "A20260011829", "47", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "47", 3⟩, ⟨"Indledning (hjemmel)", "A20260011829", "90", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "95", 3⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 15⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20260112305
