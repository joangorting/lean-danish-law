import DkLaw.Basic
import DkLaw.D.A20190078729
import DkLaw.D.A20210168929

namespace DkLaw.C.B20260025105
open DkLaw

def extRefs_A20190078729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190078729", "10", 1⟩, ⟨"Indledning (hjemmel)", "A20190078729", "10 a", 0⟩, ⟨"Indledning (hjemmel)", "A20190078729", "15", 2⟩]
def expectedExtFaults_A20190078729_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20190078729 § 10 a", "missing_para"⟩]
theorem ext_verified_A20190078729_0 : checkExtParaRefsTo DkLaw.D.A20190078729.law extRefs_A20190078729_0 = expectedExtFaults_A20190078729_0 := by decide +kernel

def extRefs_A20210168929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210168929", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20210168929", "1", 3⟩, ⟨"Indledning (hjemmel)", "A20210168929", "1", 4⟩, ⟨"Indledning (hjemmel)", "A20210168929", "1", 5⟩]
def expectedExtFaults_A20210168929_0 : List ParaFault := []
theorem ext_verified_A20210168929_0 : checkExtParaRefsTo DkLaw.D.A20210168929.law extRefs_A20210168929_0 = expectedExtFaults_A20210168929_0 := by decide +kernel

end DkLaw.C.B20260025105
