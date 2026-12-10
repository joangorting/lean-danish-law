import DkLaw.Basic
import DkLaw.D.A20250118229
import DkLaw.D.A20260043329

namespace DkLaw.C.B20190129005
open DkLaw

def extRefs_A20250118229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250118229", "17", 0⟩, ⟨"Indledning (hjemmel)", "A20250118229", "41", 1⟩, ⟨"Indledning (hjemmel)", "A20250118229", "60", 0⟩]
def expectedExtFaults_A20250118229_0 : List ParaFault := []
theorem ext_verified_A20250118229_0 : checkExtParaRefsTo DkLaw.D.A20250118229.law extRefs_A20250118229_0 = expectedExtFaults_A20250118229_0 := by decide +kernel

def extRefs_A20260043329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260043329", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260043329", "78", 6⟩]
def expectedExtFaults_A20260043329_0 : List ParaFault := []
theorem ext_verified_A20260043329_0 : checkExtParaRefsTo DkLaw.D.A20260043329.law extRefs_A20260043329_0 = expectedExtFaults_A20260043329_0 := by decide +kernel

end DkLaw.C.B20190129005
