import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20230020529

namespace DkLaw.C.B20240136405
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 12", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20230020529_0 : List ExtParaRef := [⟨"§ 1", "A20230020529", "86", 1⟩, ⟨"§ 12", "A20230020529", "115", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "102", 2⟩, ⟨"Indledning (hjemmel)", "A20230020529", "102", 3⟩, ⟨"Indledning (hjemmel)", "A20230020529", "110", 3⟩, ⟨"Indledning (hjemmel)", "A20230020529", "130", 2⟩]
def expectedExtFaults_A20230020529_0 : List ParaFault := []
theorem ext_verified_A20230020529_0 : checkExtParaRefsTo DkLaw.D.A20230020529.law extRefs_A20230020529_0 = expectedExtFaults_A20230020529_0 := by decide +kernel

end DkLaw.C.B20240136405
