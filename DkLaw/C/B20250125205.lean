import DkLaw.Basic
import DkLaw.D.A20150116829

namespace DkLaw.C.B20250125205
open DkLaw

def extRefs_A20150116829_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20150116829", "9", 0⟩, ⟨"§ 3, stk. 1", "A20150116829", "11", 0⟩, ⟨"Indledning (hjemmel)", "A20150116829", "1", 0⟩, ⟨"Indledning (hjemmel)", "A20150116829", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20150116829", "9", 3⟩, ⟨"Indledning (hjemmel)", "A20150116829", "9 b", 4⟩, ⟨"Indledning (hjemmel)", "A20150116829", "10 a", 0⟩]
def expectedExtFaults_A20150116829_0 : List ParaFault := []
theorem ext_verified_A20150116829_0 : checkExtParaRefsTo DkLaw.D.A20150116829.law extRefs_A20150116829_0 = expectedExtFaults_A20150116829_0 := by decide +kernel

end DkLaw.C.B20250125205
