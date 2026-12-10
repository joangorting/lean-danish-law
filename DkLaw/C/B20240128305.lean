import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20200011529
import DkLaw.D.A20260094029

namespace DkLaw.C.B20240128305
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 14", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20200011529_0 : List ExtParaRef := [⟨"§ 14", "A20200011529", "20", 1⟩, ⟨"Indledning (hjemmel)", "A20200011529", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20200011529", "6", 4⟩, ⟨"Indledning (hjemmel)", "A20200011529", "9", 2⟩, ⟨"Indledning (hjemmel)", "A20200011529", "10", 2⟩, ⟨"Indledning (hjemmel)", "A20200011529", "10", 3⟩, ⟨"Indledning (hjemmel)", "A20200011529", "24", 0⟩]
def expectedExtFaults_A20200011529_0 : List ParaFault := []
theorem ext_verified_A20200011529_0 : checkExtParaRefsTo DkLaw.D.A20200011529.law extRefs_A20200011529_0 = expectedExtFaults_A20200011529_0 := by decide +kernel

def extRefs_A20260094029_0 : List ExtParaRef := [⟨"§ 15", "A20260094029", "11", 0⟩]
def expectedExtFaults_A20260094029_0 : List ParaFault := []
theorem ext_verified_A20260094029_0 : checkExtParaRefsTo DkLaw.D.A20260094029.law extRefs_A20260094029_0 = expectedExtFaults_A20260094029_0 := by decide +kernel

end DkLaw.C.B20240128305
