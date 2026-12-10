import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20250069630

namespace DkLaw.C.B20250079005
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20250069630_0 : List ExtParaRef := [⟨"§ 2", "A20250069630", "5", 1⟩, ⟨"§ 2", "A20250069630", "1", 0⟩, ⟨"Indledning (hjemmel)", "A20250069630", "20", 1⟩, ⟨"Indledning (hjemmel)", "A20250069630", "20", 3⟩, ⟨"Indledning (hjemmel)", "A20250069630", "20", 4⟩]
def expectedExtFaults_A20250069630_0 : List ParaFault := []
theorem ext_verified_A20250069630_0 : checkExtParaRefsTo DkLaw.D.A20250069630.law extRefs_A20250069630_0 = expectedExtFaults_A20250069630_0 := by decide +kernel

end DkLaw.C.B20250079005
