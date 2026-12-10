import DkLaw.Basic
import DkLaw.D.A20250032129
import DkLaw.D.A20260063929

namespace DkLaw.C.B20070138205
open DkLaw

def extRefs_A20250032129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250032129", "15", 4⟩, ⟨"Indledning (hjemmel)", "A20250032129", "336", 2⟩]
def expectedExtFaults_A20250032129_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20250032129 § 15, stk. 4", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20250032129 § 336", "missing_para"⟩]
theorem ext_verified_A20250032129_0 : checkExtParaRefsTo DkLaw.D.A20250032129.law extRefs_A20250032129_0 = expectedExtFaults_A20250032129_0 := by decide +kernel

def extRefs_A20260063929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260063929", "60", 3⟩, ⟨"Indledning (hjemmel)", "A20260063929", "61", 3⟩, ⟨"Indledning (hjemmel)", "A20260063929", "63", 6⟩]
def expectedExtFaults_A20260063929_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260063929 § 60", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20260063929 § 61", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20260063929 § 63", "missing_para"⟩]
theorem ext_verified_A20260063929_0 : checkExtParaRefsTo DkLaw.D.A20260063929.law extRefs_A20260063929_0 = expectedExtFaults_A20260063929_0 := by decide +kernel

end DkLaw.C.B20070138205
