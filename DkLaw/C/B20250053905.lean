import DkLaw.Basic
import DkLaw.D.A19990020030
import DkLaw.D.A20240014729

namespace DkLaw.C.B20250053905
open DkLaw

def extRefs_A19990020030_0 : List ExtParaRef := [⟨"§ 2", "A19990020030", "1", 0⟩, ⟨"§ 2", "A19990020030", "2", 0⟩, ⟨"§ 2", "A19990020030", "3", 0⟩]
def expectedExtFaults_A19990020030_0 : List ParaFault := []
theorem ext_verified_A19990020030_0 : checkExtParaRefsTo DkLaw.D.A19990020030.law extRefs_A19990020030_0 = expectedExtFaults_A19990020030_0 := by decide +kernel

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240014729", "2", 1⟩, ⟨"§ 2", "A20240014729", "5", 1⟩, ⟨"Indledning (hjemmel)", "A20240014729", "29 b", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "48", 1⟩, ⟨"Indledning (hjemmel)", "A20240014729", "48", 2⟩, ⟨"Indledning (hjemmel)", "A20240014729", "61", 1⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240014729 § 29 b", "missing_para"⟩]
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

end DkLaw.C.B20250053905
