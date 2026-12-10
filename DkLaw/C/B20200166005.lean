import DkLaw.Basic
import DkLaw.D.A20250122829
import DkLaw.D.A20260084229

namespace DkLaw.C.B20200166005
open DkLaw

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 26, stk. 2", "A20250122829", "11", 0⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 21, stk. 2", "A20260084229", "53 b", 0⟩, ⟨"§ 29, stk. 4", "A20260084229", "110 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "44", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "53", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "53 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "56", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "56", 4⟩, ⟨"Indledning (hjemmel)", "A20260084229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20200166005
