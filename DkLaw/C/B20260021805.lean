import DkLaw.Basic
import DkLaw.D.A20230107829
import DkLaw.D.A20260066229

namespace DkLaw.C.B20260021805
open DkLaw

def extRefs_A20230107829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230107829", "20", 1⟩]
def expectedExtFaults_A20230107829_0 : List ParaFault := []
theorem ext_verified_A20230107829_0 : checkExtParaRefsTo DkLaw.D.A20230107829.law extRefs_A20230107829_0 = expectedExtFaults_A20230107829_0 := by decide +kernel

def extRefs_A20260066229_0 : List ExtParaRef := [⟨"§ 2", "A20260066229", "27", 0⟩, ⟨"Indledning (hjemmel)", "A20260066229", "27", 1⟩]
def expectedExtFaults_A20260066229_0 : List ParaFault := []
theorem ext_verified_A20260066229_0 : checkExtParaRefsTo DkLaw.D.A20260066229.law extRefs_A20260066229_0 = expectedExtFaults_A20260066229_0 := by decide +kernel

end DkLaw.C.B20260021805
