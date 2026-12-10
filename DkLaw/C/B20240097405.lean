import DkLaw.Basic
import DkLaw.D.A20250129829
import DkLaw.D.A20260098229

namespace DkLaw.C.B20240097405
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1", "A20250129829", "776 a", 1⟩, ⟨"Indledning (hjemmel)", "A20250129829", "776 a", 2⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1", "A20260098229", "61", 1⟩, ⟨"Indledning (hjemmel)", "A20260098229", "61", 2⟩, ⟨"Indledning (hjemmel)", "A20260098229", "67", 1⟩, ⟨"Indledning (hjemmel)", "A20260098229", "105", 2⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20240097405
