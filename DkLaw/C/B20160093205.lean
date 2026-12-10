import DkLaw.Basic
import DkLaw.D.A20150153229

namespace DkLaw.C.B20160093205
open DkLaw

def extRefs_A20150153229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20150153229", "13", 2⟩, ⟨"Indledning (hjemmel)", "A20150153229", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20150153229", "17", 0⟩, ⟨"Indledning (hjemmel)", "A20150153229", "18", 2⟩]
def expectedExtFaults_A20150153229_0 : List ParaFault := []
theorem ext_verified_A20150153229_0 : checkExtParaRefsTo DkLaw.D.A20150153229.law extRefs_A20150153229_0 = expectedExtFaults_A20150153229_0 := by decide +kernel

end DkLaw.C.B20160093205
