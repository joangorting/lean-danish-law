import DkLaw.Basic
import DkLaw.D.A20200079830

namespace DkLaw.C.B20200179005
open DkLaw

def extRefs_A20200079830_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200079830", "11", 0⟩, ⟨"Indledning (hjemmel)", "A20200079830", "17", 0⟩, ⟨"Indledning (hjemmel)", "A20200079830", "18", 1⟩, ⟨"Indledning (hjemmel)", "A20200079830", "19", 3⟩, ⟨"Indledning (hjemmel)", "A20200079830", "20", 1⟩]
def expectedExtFaults_A20200079830_0 : List ParaFault := []
theorem ext_verified_A20200079830_0 : checkExtParaRefsTo DkLaw.D.A20200079830.law extRefs_A20200079830_0 = expectedExtFaults_A20200079830_0 := by decide +kernel

end DkLaw.C.B20200179005
