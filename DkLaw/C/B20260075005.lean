import DkLaw.Basic
import DkLaw.D.A20240014729
import DkLaw.D.A20260084229

namespace DkLaw.C.B20260075005
open DkLaw

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240014729", "33", 1⟩, ⟨"Indledning (hjemmel)", "A20240014729", "48", 0⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := []
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260084229", "10", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "14", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79", 4⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79", 5⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20260075005
