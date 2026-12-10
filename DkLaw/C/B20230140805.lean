import DkLaw.Basic
import DkLaw.D.A20240057229
import DkLaw.D.A20260084229
import DkLaw.D.B20240102705

namespace DkLaw.C.B20230140805
open DkLaw

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 36, stk. 5", "A20240057229", "5 u", 1⟩, ⟨"§ 36, stk. 5", "A20240057229", "5 u", 2⟩, ⟨"§ 36, stk. 5", "A20240057229", "5 u", 3⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 4", "A20260084229", "33", 0⟩, ⟨"§ 52", "A20260084229", "42", 0⟩, ⟨"§ 54, stk. 1", "A20260084229", "33", 0⟩, ⟨"§ 68", "A20260084229", "19", 1⟩, ⟨"§ 68", "A20260084229", "28", 1⟩, ⟨"§ 68", "A20260084229", "28", 3⟩, ⟨"§ 74, stk. 4", "A20260084229", "42", 0⟩, ⟨"§ 79", "A20260084229", "33", 0⟩, ⟨"§ 82, stk. 3", "A20260084229", "41", 0⟩, ⟨"§ 83, stk. 3", "A20260084229", "41", 0⟩, ⟨"§ 85, stk. 1", "A20260084229", "33", 0⟩, ⟨"§ 95, stk. 1", "A20260084229", "65", 0⟩, ⟨"§ 105", "A20260084229", "42", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "35", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "35 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "45", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "73", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "73", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 c", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 d", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "89 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "92", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_B20240102705_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "B20240102705", "3", 1⟩, ⟨"§ 81", "B20240102705", "19", 0⟩, ⟨"§ 81", "B20240102705", "25", 0⟩, ⟨"§ 82, stk. 2", "B20240102705", "25", 0⟩, ⟨"§ 82, stk. 2", "B20240102705", "50", 0⟩, ⟨"§ 82, stk. 2", "B20240102705", "35", 0⟩, ⟨"§ 83, stk. 2", "B20240102705", "25", 0⟩, ⟨"§ 83, stk. 2", "B20240102705", "50", 0⟩, ⟨"§ 83, stk. 2", "B20240102705", "35", 0⟩, ⟨"§ 86", "B20240102705", "19", 0⟩, ⟨"§ 86", "B20240102705", "25", 0⟩]
def expectedExtFaults_B20240102705_0 : List ParaFault := []
theorem ext_verified_B20240102705_0 : checkExtParaRefsTo DkLaw.D.B20240102705.law extRefs_B20240102705_0 = expectedExtFaults_B20240102705_0 := by decide +kernel

end DkLaw.C.B20230140805
