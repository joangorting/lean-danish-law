import DkLaw.Basic
import DkLaw.D.A20090038430
import DkLaw.D.A20250174129
import DkLaw.D.A20260084229

namespace DkLaw.C.B20190031905
open DkLaw

def extRefs_A20090038430_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20090038430", "16", 0⟩]
def expectedExtFaults_A20090038430_0 : List ParaFault := []
theorem ext_verified_A20090038430_0 : checkExtParaRefsTo DkLaw.D.A20090038430.law extRefs_A20090038430_0 = expectedExtFaults_A20090038430_0 := by decide +kernel

def extRefs_A20250174129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250174129", "33", 6⟩, ⟨"Indledning (hjemmel)", "A20250174129", "33 a", 2⟩, ⟨"Indledning (hjemmel)", "A20250174129", "70", 4⟩, ⟨"Indledning (hjemmel)", "A20250174129", "70", 6⟩]
def expectedExtFaults_A20250174129_0 : List ParaFault := []
theorem ext_verified_A20250174129_0 : checkExtParaRefsTo DkLaw.D.A20250174129.law extRefs_A20250174129_0 = expectedExtFaults_A20250174129_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260084229", "16", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "92", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 4⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20190031905
