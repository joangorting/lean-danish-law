import DkLaw.Basic
import DkLaw.D.A20260011829
import DkLaw.D.A20260043229

namespace DkLaw.C.B20230162405
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 2", "A20260011829", "2", 0⟩, ⟨"§ 2", "A20260011829", "105", 1⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260043229", "56 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260043229 § 56 a", "missing_para"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20230162405
