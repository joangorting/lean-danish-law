import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20240043529
import DkLaw.D.A20240105029

namespace DkLaw.C.B20240141405
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 24", "A20140043329", "24", 0⟩, ⟨"§ 24", "A20140043329", "25", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240043529", "130", 1⟩, ⟨"Indledning (hjemmel)", "A20240043529", "131", 0⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240105029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240105029", "87", 3⟩, ⟨"Indledning (hjemmel)", "A20240105029", "97", 0⟩]
def expectedExtFaults_A20240105029_0 : List ParaFault := []
theorem ext_verified_A20240105029_0 : checkExtParaRefsTo DkLaw.D.A20240105029.law extRefs_A20240105029_0 = expectedExtFaults_A20240105029_0 := by decide +kernel

end DkLaw.C.B20240141405
