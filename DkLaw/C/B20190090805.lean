import DkLaw.Basic
import DkLaw.D.A20090038430
import DkLaw.D.A20240057229
import DkLaw.D.A20260084229

namespace DkLaw.C.B20190090805
open DkLaw

def extRefs_A20090038430_0 : List ExtParaRef := [⟨"§ 18", "A20090038430", "16", 0⟩]
def expectedExtFaults_A20090038430_0 : List ParaFault := []
theorem ext_verified_A20090038430_0 : checkExtParaRefsTo DkLaw.D.A20090038430.law extRefs_A20090038430_0 = expectedExtFaults_A20090038430_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 9, stk. 4", "A20240057229", "5 u", 1⟩, ⟨"§ 9, stk. 4", "A20240057229", "5 u", 2⟩, ⟨"§ 9, stk. 4", "A20240057229", "5 u", 3⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260084229", "35", 0⟩, ⟨"§ 4, stk. 2", "A20260084229", "35", 0⟩, ⟨"§ 15, stk. 1", "A20260084229", "93", 0⟩, ⟨"§ 15, stk. 1", "A20260084229", "101", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "16", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "35", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "89 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "92", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20190090805
