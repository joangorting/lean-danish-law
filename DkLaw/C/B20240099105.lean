import DkLaw.Basic
import DkLaw.D.A20150187130
import DkLaw.D.A20260084229

namespace DkLaw.C.B20240099105
open DkLaw

def extRefs_A20150187130_0 : List ExtParaRef := [⟨"§ 35", "A20150187130", "2", 0⟩, ⟨"§ 36, stk. 1", "A20150187130", "2", 0⟩, ⟨"§ 38, stk. 2", "A20150187130", "2", 0⟩, ⟨"§ 42, stk. 1", "A20150187130", "2", 0⟩, ⟨"§ 44", "A20150187130", "2", 0⟩, ⟨"§ 46, stk. 2", "A20150187130", "2", 0⟩, ⟨"§ 48, stk. 1", "A20150187130", "2", 0⟩, ⟨"§ 49, stk. 1", "A20150187130", "2", 0⟩]
def expectedExtFaults_A20150187130_0 : List ParaFault := []
theorem ext_verified_A20150187130_0 : checkExtParaRefsTo DkLaw.D.A20150187130.law extRefs_A20150187130_0 = expectedExtFaults_A20150187130_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20260084229", "2", 0⟩, ⟨"§ 3", "A20260084229", "17 a", 0⟩, ⟨"§ 4, stk. 1", "A20260084229", "17", 2⟩, ⟨"§ 6, stk. 1", "A20260084229", "17", 1⟩, ⟨"§ 51, stk. 1", "A20260084229", "17", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "17", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "18", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "73", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "88", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "92", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20240099105
