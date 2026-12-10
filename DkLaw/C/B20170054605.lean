import DkLaw.Basic
import DkLaw.D.A20240092729
import DkLaw.D.B20160085205

namespace DkLaw.C.B20170054605
open DkLaw

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240092729", "27", 3⟩, ⟨"Indledning (hjemmel)", "A20240092729", "27", 4⟩, ⟨"Indledning (hjemmel)", "A20240092729", "89", 3⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_B20160085205_0 : List ExtParaRef := [⟨"§ 3", "B20160085205", "25", 0⟩]
def expectedExtFaults_B20160085205_0 : List ParaFault := []
theorem ext_verified_B20160085205_0 : checkExtParaRefsTo DkLaw.D.B20160085205.law extRefs_B20160085205_0 = expectedExtFaults_B20160085205_0 := by decide +kernel

end DkLaw.C.B20170054605
