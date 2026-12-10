import DkLaw.Basic
import DkLaw.D.A20240014729
import DkLaw.D.A20240057229
import DkLaw.D.A20260084229

namespace DkLaw.C.B20240099505
open DkLaw

def extRefs_A20240014729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240014729", "33", 1⟩, ⟨"Indledning (hjemmel)", "A20240014729", "33", 4⟩, ⟨"Indledning (hjemmel)", "A20240014729", "48", 1⟩, ⟨"Indledning (hjemmel)", "A20240014729", "48", 2⟩, ⟨"Indledning (hjemmel)", "A20240014729", "61", 1⟩]
def expectedExtFaults_A20240014729_0 : List ParaFault := []
theorem ext_verified_A20240014729_0 : checkExtParaRefsTo DkLaw.D.A20240014729.law extRefs_A20240014729_0 = expectedExtFaults_A20240014729_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20240057229", "5 u", 1⟩, ⟨"§ 4, stk. 3", "A20240057229", "5 u", 2⟩, ⟨"§ 4, stk. 3", "A20240057229", "5 u", 3⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260084229", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "92", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20240099505
