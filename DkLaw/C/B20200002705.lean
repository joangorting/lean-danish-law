import DkLaw.Basic
import DkLaw.D.A20060066729
import DkLaw.D.A20190078729

namespace DkLaw.C.B20200002705
open DkLaw

def extRefs_A20060066729_0 : List ExtParaRef := [⟨"§ 17 a, stk. 3", "A20060066729", "13 b", 0⟩]
def expectedExtFaults_A20060066729_0 : List ParaFault := [⟨"§ 17 a, stk. 3", "A20060066729 § 13 b", "missing_para"⟩]
theorem ext_verified_A20060066729_0 : checkExtParaRefsTo DkLaw.D.A20060066729.law extRefs_A20060066729_0 = expectedExtFaults_A20060066729_0 := by decide +kernel

def extRefs_A20190078729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190078729", "10", 1⟩, ⟨"Indledning (hjemmel)", "A20190078729", "10", 2⟩, ⟨"Indledning (hjemmel)", "A20190078729", "10", 3⟩, ⟨"Indledning (hjemmel)", "A20190078729", "10", 5⟩, ⟨"Indledning (hjemmel)", "A20190078729", "13", 6⟩, ⟨"Indledning (hjemmel)", "A20190078729", "15", 0⟩]
def expectedExtFaults_A20190078729_0 : List ParaFault := []
theorem ext_verified_A20190078729_0 : checkExtParaRefsTo DkLaw.D.A20190078729.law extRefs_A20190078729_0 = expectedExtFaults_A20190078729_0 := by decide +kernel

end DkLaw.C.B20200002705
