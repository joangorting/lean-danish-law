import DkLaw.Basic
import DkLaw.D.A20240057229
import DkLaw.D.A20260084229
import DkLaw.D.B20240102705

namespace DkLaw.C.B20170147705
open DkLaw

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 30, stk. 3", "A20240057229", "5 u", 1⟩, ⟨"§ 30, stk. 3", "A20240057229", "5 u", 2⟩, ⟨"§ 30, stk. 3", "A20240057229", "5 u", 3⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260084229", "33", 0⟩, ⟨"§ 41, stk. 1", "A20260084229", "42", 0⟩, ⟨"§ 44", "A20260084229", "19", 1⟩, ⟨"§ 44", "A20260084229", "28", 1⟩, ⟨"§ 44", "A20260084229", "28", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "78 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 c", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "89 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "92", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_B20240102705_0 : List ExtParaRef := [⟨"§ 2", "B20240102705", "3", 0⟩, ⟨"§ 4, stk. 1", "B20240102705", "67", 0⟩]
def expectedExtFaults_B20240102705_0 : List ParaFault := []
theorem ext_verified_B20240102705_0 : checkExtParaRefsTo DkLaw.D.B20240102705.law extRefs_B20240102705_0 = expectedExtFaults_B20240102705_0 := by decide +kernel

end DkLaw.C.B20170147705
