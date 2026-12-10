import DkLaw.Basic
import DkLaw.D.A20240014729
import DkLaw.D.A20260084229

namespace DkLaw.C.B20250079205
open DkLaw

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"§ 26, stk. 1", "A20240014729", "48 a", 1⟩, ⟨"§ 26, stk. 3", "A20240014729", "48 a", 2⟩, ⟨"§ 26, stk. 3", "A20240014729", "48 a", 3⟩, ⟨"§ 26, stk. 3", "A20240014729", "48 a", 4⟩, ⟨"§ 26, stk. 3", "A20240014729", "48 a", 5⟩, ⟨"§ 28, stk. 2", "A20240014729", "42 b", 0⟩, ⟨"§ 28, stk. 2", "A20240014729", "42 c", 0⟩, ⟨"§ 28, stk. 2", "A20240014729", "45", 2⟩, ⟨"§ 28, stk. 2", "A20240014729", "63 d", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "33 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "42 b", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "42 c", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "48", 0⟩, ⟨"Indledning (hjemmel)", "A20240014729", "58 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240014729", "58 a", 3⟩, ⟨"Indledning (hjemmel)", "A20240014729", "61", 1⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := [⟨"§ 28, stk. 2", "A20240014729 § 42 b", "missing_para"⟩, ⟨"§ 28, stk. 2", "A20240014729 § 42 c", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20240014729 § 33 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20240014729 § 42 b", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20240014729 § 42 c", "missing_para"⟩]
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260084229", "39 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "89 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "89 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20250079205
